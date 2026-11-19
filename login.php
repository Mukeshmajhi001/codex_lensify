<?php
require_once __DIR__ . '/app/bootstrap.php';
require_once APP_ROOT . '/app/google-oauth.php';

if (isset($_GET['google']) && $_GET['google'] === 'start') {
    google_oauth_begin();
}
if (isset($_GET['code']) || isset($_GET['error'])) {
    google_oauth_complete();
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'login') {
    if (!verify_csrf()) {
        http_response_code(419);
        exit('This form has expired.');
    }
    $email = trim((string) ($_POST['email'] ?? ''));
    $password = (string) ($_POST['password'] ?? '');
    if (!is_gmail_address($email) || !$password || !db_available()) {
        flash('error', db_available() ? 'Enter a valid Gmail address and password.' : 'Database is not ready. Import database/final.sql first.');
    } else {
        $statement = db()->prepare('SELECT * FROM users WHERE email = ? AND is_active = 1 LIMIT 1');
        $statement->execute([$email]);
        $user = $statement->fetch();
        if ($user && password_verify($password, $user['password_hash'])) {
            session_regenerate_id(true);
            $_SESSION['user_id'] = $user['id'];
            merge_guest_data((int) $user['id']);
            db()->prepare('INSERT INTO user_login_logs (user_id, ip_address, user_agent) VALUES (?, ?, ?)')->execute([$user['id'], $_SERVER['REMOTE_ADDR'] ?? null, substr((string) ($_SERVER['HTTP_USER_AGENT'] ?? ''), 0, 255)]);
            flash('success', 'Welcome back, ' . $user['first_name'] . '. Your bag and saved frames are ready.');
            redirect($user['role'] === 'admin' ? 'admin/index.php' : 'index.php');
        }
        flash('error', 'Incorrect email or password.');
    }
}
if (current_user()) {
    redirect('index.php');
}
$pageTitle = 'Sign in';
require APP_ROOT . '/includes/header.php';
?>
<section class="mx-auto grid min-h-[70vh] max-w-[1100px] items-center gap-10 px-5 py-12 lg:grid-cols-2 lg:px-10">
    <div class="hidden rounded-2xl bg-black p-10 text-white lg:block">
        <p class="text-[11px] font-bold uppercase tracking-[.16em] text-white/60">Lensify members</p>
        <h1 class="mt-5 text-5xl font-bold leading-tight tracking-[-.06em]">Every frame,<br>all in one place.</h1>
        <p class="mt-6 max-w-sm text-sm leading-7 text-white/65">Save favourites, track orders and keep your vision
            profile ready for your next pair.</p>
    </div>
    <div class="mx-auto w-full max-w-md">
        <p class="label">Welcome back</p>
        <h1 class="text-4xl font-bold tracking-[-.05em]">Sign in</h1>
        <p class="mt-3 text-sm text-zinc-600">New to Lensify? <a class="font-bold underline"
                href="<?= h(url('register.php')) ?>">Create an account</a></p>
        <form class="mt-8 space-y-5" method="post"><?= csrf_field() ?><input type="hidden" name="action" value="login">
            <div><label class="label">Gmail address</label><input class="input" type="email" name="email"
                    pattern="[^@\s]+@gmail\.com" title="Please use a Gmail address ending in @gmail.com" required
                    autocomplete="email"></div>
            <div><label class="label" for="login-password">Password</label>
                <div class="relative"><input class="input pr-12" id="login-password" type="password" name="password"
                        required autocomplete="current-password"><button
                        class="absolute inset-y-0 right-0 grid w-12 place-items-center text-zinc-500 hover:text-black"
                        type="button" data-password-toggle="login-password" aria-label="Show password"><span
                            class="material-symbols-outlined text-lg">visibility</span></button></div>
            </div><button class="button button-primary w-full" type="submit">Sign in</button>
        </form>
        <?php if (google_oauth_available()): ?>
        <div class="my-6 flex items-center gap-3 text-[10px] font-bold uppercase tracking-[.16em] text-zinc-400">
            <span class="h-px flex-1 bg-zinc-200"></span><span>or</span><span class="h-px flex-1 bg-zinc-200"></span>
        </div>
        <a class="flex w-full items-center justify-center gap-3 rounded-xl border border-zinc-300 bg-white px-4 py-3 text-sm font-bold text-ink shadow-sm transition hover:border-zinc-500 hover:bg-zinc-50"
            href="<?= h(url('login.php?google=start')) ?>">
            <svg aria-hidden="true" class="h-5 w-5" viewBox="0 0 24 24"><path fill="#4285F4" d="M21.35 12.23c0-.71-.06-1.4-.18-2.05H12v3.88h5.24a4.48 4.48 0 0 1-1.94 2.94v2.51h3.14c1.84-1.7 2.91-4.2 2.91-7.28Z"/><path fill="#34A853" d="M12 21.75c2.63 0 4.84-.87 6.45-2.35l-3.14-2.51c-.87.58-1.99.92-3.31.92-2.54 0-4.7-1.72-5.47-4.03H3.3v2.59A9.75 9.75 0 0 0 12 21.75Z"/><path fill="#FBBC05" d="M6.53 13.78A5.87 5.87 0 0 1 6.22 12c0-.62.11-1.22.31-1.78V7.63H3.3A9.75 9.75 0 0 0 2.25 12c0 1.57.38 3.05 1.05 4.37l3.23-2.59Z"/><path fill="#EA4335" d="M12 6.19c1.43 0 2.71.49 3.72 1.45l2.79-2.79C16.83 3.28 14.63 2.25 12 2.25a9.75 9.75 0 0 0-8.7 5.38l3.23 2.59C7.3 7.91 9.46 6.19 12 6.19Z"/></svg>
            Continue with Google
        </a>
        <?php endif; ?>

    </div>
</section>
<?php require APP_ROOT . '/includes/footer.php'; ?>
