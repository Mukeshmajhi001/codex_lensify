<?php
require_once __DIR__ . '/app/bootstrap.php';
require_once APP_ROOT . '/app/google-oauth.php';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'register') {
    if (!verify_csrf()) {
        http_response_code(419);
        exit('This form has expired.');
    }
    $first = trim((string) ($_POST['first_name'] ?? ''));
    $last = trim((string) ($_POST['last_name'] ?? ''));
    $email = trim((string) ($_POST['email'] ?? ''));
    $password = (string) ($_POST['password'] ?? '');
    if (!$first || !$last || !is_gmail_address($email) || strlen($password) < 8 || strlen($password) > 12) {
        flash('error', 'Enter your name, a valid Gmail address and a password between 8 and 12 characters.');
    } elseif (!db_available()) {
        flash('error', 'Database is not ready. Import database/final.sql first.');
    } else {
        try {
            $statement = db()->prepare('INSERT INTO users (first_name, last_name, email, password_hash) VALUES (?, ?, ?, ?)');
             $statement->execute([$first, $last, $email, password_hash($password, PASSWORD_DEFAULT)]);
            $userId = (int) db()->lastInsertId();
            $upload = upload_image('profile_image');
            if ($upload['error']) {
                flash('error', $upload['error']);
            } elseif ($upload['path']) {
                db()->prepare('UPDATE users SET profile_image = ? WHERE id = ?')->execute([$upload['path'], $userId]);
            }
            session_regenerate_id(true);
            $_SESSION['user_id'] = $userId;
            merge_guest_data($userId);
            flash('success', 'Your Lensify account is ready. Your bag and saved frames have been kept.');
            redirect('index.php');
        } catch (PDOException) {
            flash('error', 'An account with this email already exists.');
        }
    }
}
if (current_user()) {
    redirect('account.php');
}
$pageTitle = 'Create account';
require APP_ROOT . '/includes/header.php';
?>
<section class="mx-auto max-w-md px-5 py-16">
    <p class="label">Lensify members</p>
    <h1 class="text-4xl font-bold tracking-[-.05em]">Create an account</h1>
    <p class="mt-3 text-sm text-zinc-600">Already have one? <a class="font-bold underline"
            href="<?= h(url('login.php')) ?>">Sign in</a></p>
    <form class="mt-8 space-y-5" method="post" enctype="multipart/form-data"><?= csrf_field() ?><input type="hidden"
            name="action" value="register">
        <div class="flex items-center gap-4 rounded-xl bg-mist p-4"><span
                class="grid h-12 w-12 place-items-center rounded-full bg-black text-white"><span
                    class="material-symbols-outlined">add_a_photo</span></span>
            <div class="min-w-0 flex-1"><label class="label mb-1">Profile photo <span
                        class="normal-case font-normal tracking-normal text-zinc-400">optional</span></label><input
                    class="block w-full text-xs file:mr-3 file:rounded-md file:border-0 file:bg-black file:px-3 file:py-2 file:text-xs file:font-bold file:text-white"
                    accept="image/jpeg,image/png,image/webp,image/gif" name="profile_image" type="file">
                <p class="mt-1 text-[10px] text-zinc-500">JPG, PNG, WebP or GIF · Max 4 MB</p>
            </div>
        </div>
        <div class="grid gap-4 sm:grid-cols-2">
            <div><label class="label">First name</label><input class="input" name="first_name" required
                    autocomplete="given-name"></div>
            <div><label class="label">Last name</label><input class="input" name="last_name" required
                    autocomplete="family-name"></div>
        </div>
        <div><label class="label">Gmail address</label><input class="input" name="email" type="email"
                pattern="[^@\s]+@gmail\.com" title="Please use a Gmail address ending in @gmail.com" required
                autocomplete="email"></div>
        <div><label class="label" for="register-password">Password</label>
            <div class="relative"><input class="input pr-12" id="register-password" name="password" type="password"
                    minlength="8" maxlength="12" required autocomplete="new-password"><button
                    class="absolute inset-y-0 right-0 grid w-12 place-items-center text-zinc-500 hover:text-black"
                    type="button" data-password-toggle="register-password" aria-label="Show password"><span
                        class="material-symbols-outlined text-lg">visibility</span></button></div>

        </div><button class="button button-primary w-full" type="submit">Create account</button>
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
</section>
<?php require APP_ROOT . '/includes/footer.php'; ?>
