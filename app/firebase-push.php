<?php
declare(strict_types=1);

function firebase_env(string $key): string {
    $value = getenv($key);
    if (is_string($value) && $value !== '') return trim($value);
    static $env = null;
    if ($env === null) { $file = APP_ROOT . '/.env'; $env = is_file($file) ? (parse_ini_file($file, false, INI_SCANNER_RAW) ?: []) : []; }
    return trim((string) ($env[$key] ?? ''));
}
function firebase_project_id(): string { return firebase_env('FIREBASE_PROJECT_ID'); }
function firebase_service_account(): ?array {
    static $account = false;
    if ($account !== false) return is_array($account) ? $account : null;
    $json = firebase_env('FIREBASE_SERVICE_ACCOUNT_JSON'); $file = firebase_env('FIREBASE_SERVICE_ACCOUNT_FILE');
    if ($json === '' && $file !== '' && is_file($file)) $json = (string) file_get_contents($file);
    $decoded = json_decode($json, true);
    $account = is_array($decoded) && !empty($decoded['client_email']) && !empty($decoded['private_key']) ? $decoded : null;
    return $account;
}
function firebase_push_enabled(): bool { return firebase_project_id() !== '' && firebase_service_account() !== null && extension_loaded('openssl') && function_exists('curl_init'); }
function firebase_base64url(string $value): string { return rtrim(strtr(base64_encode($value), '+/', '-_'), '='); }
function firebase_access_token(): ?string {
    static $token = null, $expiresAt = 0;
    if ($token && $expiresAt > time() + 60) return $token;
    $account = firebase_service_account(); if (!$account || !function_exists('openssl_sign')) return null;
    $now = time();
    $header = firebase_base64url(json_encode(['alg'=>'RS256','typ'=>'JWT']));
    $claims = firebase_base64url(json_encode(['iss'=>$account['client_email'],'scope'=>'https://www.googleapis.com/auth/firebase.messaging','aud'=>'https://oauth2.googleapis.com/token','iat'=>$now,'exp'=>$now+3600]));
    $unsigned = $header . '.' . $claims;
    if (!openssl_sign($unsigned, $signature, $account['private_key'], OPENSSL_ALGO_SHA256)) return null;
    $curl = curl_init('https://oauth2.googleapis.com/token');
    curl_setopt_array($curl, [CURLOPT_POST=>true,CURLOPT_RETURNTRANSFER=>true,CURLOPT_TIMEOUT=>12,CURLOPT_HTTPHEADER=>['Content-Type: application/x-www-form-urlencoded'],CURLOPT_POSTFIELDS=>http_build_query(['grant_type'=>'urn:ietf:params:oauth:grant-type:jwt-bearer','assertion'=>$unsigned.'.'.firebase_base64url($signature)])]);
    $response = curl_exec($curl); $status = (int) curl_getinfo($curl, CURLINFO_RESPONSE_CODE); curl_close($curl); $payload = json_decode((string)$response, true);
    if ($status !== 200 || empty($payload['access_token'])) { error_log('Firebase authentication failed.'); return null; }
    $token = (string)$payload['access_token']; $expiresAt = $now + max(60, (int)($payload['expires_in'] ?? 3600)); return $token;
}
function firebase_send_to_user(int $userId, string $title, string $body, ?string $link = null): void {
    if ($userId <= 0 || !firebase_push_enabled()) return;
    try {
        $tokens = db()->prepare('SELECT token FROM firebase_device_tokens WHERE user_id = ?'); $tokens->execute([$userId]); $accessToken = firebase_access_token(); if (!$accessToken) return;
        foreach ($tokens->fetchAll() as $device) {
            $message = ['message'=>['token'=>$device['token'],'data'=>['title'=>$title,'body'=>$body,'link'=>$link ? url($link) : url('notifications.php')],'webpush'=>['fcm_options'=>['link'=>$link ? url($link) : url('notifications.php')]]]];
            $curl = curl_init('https://fcm.googleapis.com/v1/projects/' . rawurlencode(firebase_project_id()) . '/messages:send');
            curl_setopt_array($curl, [CURLOPT_POST=>true,CURLOPT_RETURNTRANSFER=>true,CURLOPT_TIMEOUT=>12,CURLOPT_HTTPHEADER=>['Authorization: Bearer '.$accessToken,'Content-Type: application/json'],CURLOPT_POSTFIELDS=>json_encode($message)]);
            $response = curl_exec($curl); $status = (int)curl_getinfo($curl,CURLINFO_RESPONSE_CODE); curl_close($curl);
            if (in_array($status,[404,410],true) || str_contains((string)$response,'UNREGISTERED')) db()->prepare('DELETE FROM firebase_device_tokens WHERE token = ?')->execute([$device['token']]);
            elseif ($status >= 400) error_log('Firebase push delivery failed.');
        }
    } catch (Throwable) { /* Push must never block an order update. */ }
}
