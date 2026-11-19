<?php

declare(strict_types=1);

/**
 * Google OAuth helpers. Credentials are intentionally read from the ignored
 * .env file (or real environment variables), never from versioned source.
 */
function google_env(string $key): string
{
    $value = getenv($key);
    if (is_string($value) && $value !== '') {
        return $value;
    }

    static $env = null;
    if ($env === null) {
        $envFile = APP_ROOT . '/.env';
        $env = is_file($envFile) ? (parse_ini_file($envFile, false, INI_SCANNER_RAW) ?: []) : [];
    }

    return trim((string) ($env[$key] ?? ''));
}

/** @return array{client_id: string, client_secret: string, redirect_uri: string}|null */
function google_oauth_config(): ?array
{
    $clientId = google_env('GOOGLE_OAUTH_CLIENT_ID');
    $clientSecret = google_env('GOOGLE_OAUTH_CLIENT_SECRET');
    if ($clientId === '' || $clientSecret === '') {
        return null;
    }

    $redirectUri = google_env('GOOGLE_OAUTH_REDIRECT_URI');
    $host = (string) ($_SERVER['HTTP_HOST'] ?? 'localhost');
    $requestHost = strtolower((string) preg_replace('/:\\d+$/', '', $host));
    $isLocalRequest = in_array($requestHost, ['localhost', '127.0.0.1', '::1'], true);
    $configuredHost = strtolower((string) (parse_url($redirectUri, PHP_URL_HOST) ?? ''));

    // A local .env is often uploaded together with the site. Never send a
    // visitor on the live domain back to that developer machine. A deliberate
    // non-local configured callback (for example a canonical www host) remains
    // untouched.
    if ($redirectUri === '' || (!$isLocalRequest && in_array($configuredHost, ['localhost', '127.0.0.1', '::1'], true))) {
        $scheme = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? 'https' : 'http';
        // OAuth callbacks must address the PHP entry point directly.  Unlike
        // visitor-facing links, this must not depend on Apache's clean-URL
        // rewrite rule being enabled on the receiving server.
        $redirectUri = $scheme . '://' . $host . APP_BASE_URL . '/login.php';
    }

    return ['client_id' => $clientId, 'client_secret' => $clientSecret, 'redirect_uri' => $redirectUri];
}

function google_oauth_available(): bool
{
    return google_oauth_config() !== null;
}

function google_oauth_begin(): never
{
    $config = google_oauth_config();
    if (!$config) {
        flash('error', 'Google sign-in is not configured yet.');
        redirect('register.php');
    }

    $state = bin2hex(random_bytes(32));
    $_SESSION['google_oauth_state'] = $state;
    $_SESSION['google_oauth_started_at'] = time();
    $query = http_build_query([
        'client_id' => $config['client_id'],
        'redirect_uri' => $config['redirect_uri'],
        'response_type' => 'code',
        'scope' => 'openid email profile',
        'state' => $state,
        'prompt' => 'select_account',
    ], '', '&', PHP_QUERY_RFC3986);
    header('Location: https://accounts.google.com/o/oauth2/v2/auth?' . $query);
    exit;
}

/** @return array<string, mixed>|null */
function google_oauth_post(string $endpoint, array $fields): ?array
{
    $body = http_build_query($fields, '', '&', PHP_QUERY_RFC3986);
    if (function_exists('curl_init')) {
        $curl = curl_init($endpoint);
        curl_setopt_array($curl, [
            CURLOPT_POST => true,
            CURLOPT_POSTFIELDS => $body,
            CURLOPT_HTTPHEADER => ['Content-Type: application/x-www-form-urlencoded', 'Accept: application/json'],
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT => 15,
        ]);
        $response = curl_exec($curl);
        curl_close($curl);
        $decoded = is_string($response) ? json_decode($response, true) : null;
        return is_array($decoded) ? $decoded : null;
    }

    $context = stream_context_create(['http' => [
        'method' => 'POST',
        'header' => "Content-Type: application/x-www-form-urlencoded\r\nAccept: application/json\r\n",
        'content' => $body,
        'timeout' => 15,
        'ignore_errors' => true,
    ]]);
    $response = @file_get_contents($endpoint, false, $context);
    $decoded = is_string($response) ? json_decode($response, true) : null;
    return is_array($decoded) ? $decoded : null;
}

/** @return array<string, mixed>|null */
function google_oauth_get(string $endpoint, string $accessToken): ?array
{
    if (function_exists('curl_init')) {
        $curl = curl_init($endpoint);
        curl_setopt_array($curl, [
            CURLOPT_HTTPHEADER => ["Authorization: Bearer {$accessToken}", 'Accept: application/json'],
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT => 15,
        ]);
        $response = curl_exec($curl);
        curl_close($curl);
        $decoded = is_string($response) ? json_decode($response, true) : null;
        return is_array($decoded) ? $decoded : null;
    }

    $context = stream_context_create(['http' => [
        'header' => "Authorization: Bearer {$accessToken}\r\nAccept: application/json\r\n",
        'timeout' => 15,
        'ignore_errors' => true,
    ]]);
    $response = @file_get_contents($endpoint, false, $context);
    $decoded = is_string($response) ? json_decode($response, true) : null;
    return is_array($decoded) ? $decoded : null;
}

function is_google_profile_image(string $imageUrl): bool
{
    $host = strtolower((string) (parse_url($imageUrl, PHP_URL_HOST) ?? ''));
    return $host === 'googleusercontent.com' || str_ends_with($host, '.googleusercontent.com');
}

/**
 * Copies Google's temporary profile-photo URL into the app's avatar storage.
 * This keeps the photo visible even when Google's image URL later expires.
 */
function save_google_profile_image(string $imageUrl): ?string
{
    if (!is_google_profile_image($imageUrl) || !function_exists('curl_init')) {
        return null;
    }

    $curl = curl_init($imageUrl);
    curl_setopt_array($curl, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_TIMEOUT => 15,
        CURLOPT_FOLLOWLOCATION => false,
        CURLOPT_USERAGENT => 'Lensify profile image importer',
    ]);
    $body = curl_exec($curl);
    $status = (int) curl_getinfo($curl, CURLINFO_RESPONSE_CODE);
    curl_close($curl);
    if (!is_string($body) || $status !== 200 || $body === '' || strlen($body) > 4194304) {
        return null;
    }

    $mime = (new finfo(FILEINFO_MIME_TYPE))->buffer($body);
    $extensions = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp', 'image/gif' => 'gif'];
    if (!isset($extensions[$mime]) || @getimagesizefromstring($body) === false) {
        return null;
    }

    $directory = APP_ROOT . '/uploads/avatars';
    if (!is_dir($directory) && !mkdir($directory, 0755, true) && !is_dir($directory)) {
        return null;
    }
    $filename = hash('sha256', $body) . '.' . $extensions[$mime];
    $destination = $directory . '/' . $filename;
    if (!is_file($destination) && file_put_contents($destination, $body, LOCK_EX) === false) {
        return null;
    }

    return 'uploads/avatars/' . $filename;
}

function google_oauth_complete(): void
{
    $state = (string) ($_GET['state'] ?? '');
    $expectedState = (string) ($_SESSION['google_oauth_state'] ?? '');
    $startedAt = (int) ($_SESSION['google_oauth_started_at'] ?? 0);
    unset($_SESSION['google_oauth_state'], $_SESSION['google_oauth_started_at']);

    if ($state === '' || $expectedState === '' || !hash_equals($expectedState, $state) || $startedAt < time() - 600) {
        flash('error', 'Your Google sign-in request expired. Please try again.');
        redirect('register.php');
    }

    if (!empty($_GET['error'])) {
        flash('error', 'Google sign-in was cancelled.');
        redirect('register.php');
    }

    $code = (string) ($_GET['code'] ?? '');
    $config = google_oauth_config();
    if ($code === '' || !$config) {
        flash('error', 'Google sign-in is unavailable. Please try again later.');
        redirect('register.php');
    }

    $token = google_oauth_post('https://oauth2.googleapis.com/token', [
        'code' => $code,
        'client_id' => $config['client_id'],
        'client_secret' => $config['client_secret'],
        'redirect_uri' => $config['redirect_uri'],
        'grant_type' => 'authorization_code',
    ]);
    $accessToken = trim((string) ($token['access_token'] ?? ''));
    $profile = $accessToken !== '' ? google_oauth_get('https://openidconnect.googleapis.com/v1/userinfo', $accessToken) : null;
    $email = strtolower(trim((string) ($profile['email'] ?? '')));
    if (!$profile || empty($profile['email_verified']) || filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
        flash('error', 'Google could not verify your email address.');
        redirect('register.php');
    }
    if (!db_available()) {
        flash('error', 'Database is not ready. Import database/final.sql first.');
        redirect('register.php');
    }

    $fullName = trim((string) ($profile['name'] ?? ''));
    $givenName = trim((string) ($profile['given_name'] ?? ''));
    $familyName = trim((string) ($profile['family_name'] ?? ''));
    if ($givenName === '') {
        $nameParts = preg_split('/\s+/', $fullName, 2) ?: [];
        $givenName = trim((string) ($nameParts[0] ?? 'Google user'));
        $familyName = trim((string) ($nameParts[1] ?? ''));
    }
    if ($familyName === '') {
        $familyName = 'Google';
    }
    $picture = substr(trim((string) ($profile['picture'] ?? '')), 0, 255);
    $localPicture = $picture !== '' ? save_google_profile_image($picture) : null;

    try {
        $statement = db()->prepare('SELECT id, first_name, is_active, profile_image FROM users WHERE email = ? LIMIT 1');
        $statement->execute([$email]);
        $user = $statement->fetch();
        if ($user && !(int) $user['is_active']) {
            flash('error', 'This account is inactive. Please contact support.');
            redirect('register.php');
        }

        if ($user) {
            $userId = (int) $user['id'];
            if ($localPicture && (empty($user['profile_image']) || is_google_profile_image((string) $user['profile_image']))) {
                db()->prepare('UPDATE users SET profile_image = ? WHERE id = ?')->execute([$localPicture, $userId]);
            }
            $message = 'Welcome back, ' . $user['first_name'] . '.';
        } else {
            $statement = db()->prepare('INSERT INTO users (first_name, last_name, email, password_hash, profile_image) VALUES (?, ?, ?, ?, ?)');
            $statement->execute([$givenName, $familyName, $email, password_hash(bin2hex(random_bytes(32)), PASSWORD_DEFAULT), $localPicture ?: ($picture ?: null)]);
            $userId = (int) db()->lastInsertId();
            $message = 'Your Lensify account is ready. Your Google name and profile photo have been added.';
        }

        session_regenerate_id(true);
        $_SESSION['user_id'] = $userId;
        merge_guest_data($userId);
        flash('success', $message);
        redirect('index.php');
    } catch (Throwable) {
        flash('error', 'We could not complete Google sign-in. Please try again.');
        redirect('register.php');
    }
}
