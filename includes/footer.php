<?php
// ---------------------------------------------------------
// Newsletter / Join Form Email Handling
// ---------------------------------------------------------

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Load email configuration and SMTP mailer
$config = require __DIR__ . '/emailconfig.php';
require_once __DIR__ . '/smtp_mailer.php';

// Create CSRF token
if (empty($_SESSION['csrf'])) {
    $_SESSION['csrf'] = bin2hex(random_bytes(16));
}

$newsletter_errors = [];
$newsletter_success = false;
$newsletter_email = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['newsletter_submit'])) {

    $newsletter_email = trim((string) ($_POST['newsletter_email'] ?? ''));

    // -----------------------------------------------------
    // CSRF Validation
    // -----------------------------------------------------
    if (
        empty($_SESSION['csrf']) ||
        !hash_equals(
            $_SESSION['csrf'],
            (string) ($_POST['csrf'] ?? '')
        )
    ) {
        $newsletter_errors[] = 'Invalid request. Please try again.';
    }

    // -----------------------------------------------------
    // Honeypot Spam Protection
    // -----------------------------------------------------
    if (!empty($_POST['website'])) {
        $newsletter_errors[] = 'Spam detected.';
    }

    // -----------------------------------------------------
    // Email Validation
    // -----------------------------------------------------
    if ($newsletter_email === '') {
        $newsletter_errors[] = 'Email address is required.';
    } elseif (!is_gmail_address($newsletter_email)) {
        $newsletter_errors[] = 'Please enter a valid Gmail address ending in @gmail.com.';
    }

    // -----------------------------------------------------
    // Send Email
    // -----------------------------------------------------
    if (!$newsletter_errors) {

        $safe_email = htmlspecialchars(
            $newsletter_email,
            ENT_QUOTES,
            'UTF-8'
        );

        $html = '
            <div style="font-family: Arial, sans-serif; line-height: 1.6;">
                <h2>New Lensify Newsletter Subscriber</h2>

                <p>
                    A new visitor has joined the Lensify mailing list.
                </p>

                <p>
                    <strong>Email:</strong> ' . $safe_email . '
                </p>

                <hr>

                <p style="color:#666;">
                    This message was sent from the Lensify website.
                </p>
            </div>
        ';

        try {

            (new NativeSmtpMailer($config))->send(
                $config['mail_to'],
                'New Lensify Newsletter Subscriber',
                $html,
                $config['smtp_username']
            );

            $newsletter_success = true;
            $newsletter_email = '';

            // Regenerate CSRF token after successful submission
            $_SESSION['csrf'] = bin2hex(random_bytes(16));

        } catch (Throwable $e) {

            // Log actual SMTP error for debugging
            error_log($e->getMessage());

            $newsletter_errors[] =
                'Email could not be sent. Please check the SMTP settings.';
        }
    }
}

?>

</main>

<footer class="mt-16 border-t border-ink/10 bg-gradient-to-b from-mist to-[#e7ecf8] lg:mt-24">

    <div
        class="mx-auto grid max-w-shell gap-x-8 gap-y-11 px-4 py-14 sm:grid-cols-2 sm:px-6 lg:grid-cols-4 lg:gap-x-10 lg:px-8 lg:py-16 xl:px-10">

        <!-- Brand -->
        <div class="sm:col-span-2 lg:col-span-1">

            <a class="inline-block text-2xl font-extrabold tracking-[-.06em] transition duration-300 ease-soft hover:opacity-60 lg:text-3xl"
                href="<?= h(url()) ?>">
                Lensify
            </a>

            <p class="mt-4 max-w-sm text-sm leading-7 text-zinc-600">
                Premium eyewear designed for the modern individual.
                Quality, style and clarity above all else.
            </p>

        </div>


        <!-- Shop -->
        <div>

            <h2 class="footer-heading">
                Shop
            </h2>

            <div class="footer-links">

                <a href="<?= h(url('shop.php?category=Eyeglasses')) ?>">
                    Eyeglasses
                </a>

                <a href="<?= h(url('shop.php?category=Sunglasses')) ?>">
                    Sunglasses
                </a>

                <a href="<?= h(url('shop.php?category=Computer+Glasses')) ?>">
                    Computer Glasses
                </a>

                <a href="<?= h(url('wishlist.php')) ?>">
                    Saved frames
                </a>

            </div>

        </div>


        <!-- Support -->
        <div>

            <h2 class="footer-heading">
                Support
            </h2>

            <div class="footer-links">

                <a href="<?= h(url('contact.php')) ?>">
                    Contact us
                </a>

                <a href="<?= h(url('orders.php')) ?>">
                    Orders & returns
                </a>

                <a href="<?= h(url('privacy.php')) ?>">
                    Privacy policy
                </a>

                <a href="<?= h(url('terms.php')) ?>">
                    Terms & conditions
                </a>

            </div>

        </div>


        <!-- Newsletter -->
        <div class="lg:col-span-1">

            <h2 class="footer-heading">
                Stay in the frame
            </h2>

            <p class="mb-4 max-w-xs text-sm leading-relaxed text-zinc-600">
                New collections and member-only offers.
            </p>


            <?php if ($newsletter_success): ?>

            <div class="mb-4 rounded-xl border border-green-200 bg-green-50 px-4 py-3 text-sm text-green-700">
                Thanks! You have successfully joined Lensify.
            </div>

            <?php endif; ?>


            <?php if ($newsletter_errors): ?>

            <div class="mb-4 rounded-xl border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700">

                <?= implode(
                        '<br>',
                        array_map(
                            fn($error) => htmlspecialchars(
                                $error,
                                ENT_QUOTES,
                                'UTF-8'
                            ),
                            $newsletter_errors
                        )
                    ) ?>

            </div>

            <?php endif; ?>


            <form class="flex flex-col gap-2.5 xl:flex-row" data-newsletter-form method="POST"
                action="<?= h($_SERVER['REQUEST_URI']) ?>" data-newsletter-endpoint="<?= h(url('newsletter.php')) ?>">

                <!-- CSRF -->
                <input type="hidden" name="csrf" value="<?= htmlspecialchars(
                        $_SESSION['csrf'],
                        ENT_QUOTES,
                        'UTF-8'
                    ) ?>">

                <!-- Identifies this form -->
                <input type="hidden" name="newsletter_submit" value="1">

                <!-- Honeypot spam field -->
                <input type="text" name="website" tabindex="-1" autocomplete="off" style="display:none;">

                <!-- Email -->
                <input class="input min-w-0 flex-1" aria-label="Gmail address" name="newsletter_email"
                    placeholder="Your Gmail address" type="email" pattern="[^@\s]+@gmail\.com"
                    title="Please use a Gmail address ending in @gmail.com" value="<?= htmlspecialchars(
                        $newsletter_email,
                        ENT_QUOTES,
                        'UTF-8'
                    ) ?>" autocomplete="email" required>

                <!-- Submit -->
                <button class="button button-primary w-full shrink-0 px-5 xl:w-auto" type="submit">

                    Join

                </button>

            </form>

        </div>

    </div>


    <!-- Copyright -->
    <div
        class="mx-auto flex max-w-shell flex-col gap-2 border-t border-ink/10 px-4 py-6 font-mono text-[13px] leading-loose text-zinc-500 sm:flex-row sm:items-center sm:justify-between sm:gap-6 sm:px-6 sm:text-[13px] lg:px-8 xl:px-10">

        <span>
            @<?= date('Y') ?> Lensify. All rights reserved.
        </span>

        <span>
            Designed with precision in Nepal.
        </span>

    </div>

</footer>


<script src="<?= h(
    url('assets/js/app.js?v=' . filemtime(APP_ROOT . '/assets/js/app.js'))
) ?>"></script>
<?php if (current_user() && !is_admin()): ?>
<script src="https://www.gstatic.com/firebasejs/10.13.2/firebase-app-compat.js"></script>
<script src="https://www.gstatic.com/firebasejs/10.13.2/firebase-messaging-compat.js"></script>
<script data-firebase-push
    data-api-key="AIzaSyBP41H04jOLw_bkh6j6-uMJriJw2tWXXJ8"
    data-auth-domain="lensify-mukeshmajhi-com-np.firebaseapp.com"
    data-project-id="lensify-mukeshmajhi-com-np"
    data-sender-id="1074814384422"
    data-app-id="1:1074814384422:web:baab05e47c31de146c69e7"
    data-vapid-key="<?= h(firebase_env('FIREBASE_VAPID_KEY')) ?>"
    data-service-worker="<?= h(url('firebase-messaging-sw.js')) ?>"
    data-endpoint="<?= h(url('firebase-push-subscription.php')) ?>"
    data-icon="<?= h(url('assets/favicon.svg')) ?>"
    data-csrf="<?= h(csrf_token()) ?>"></script>
<script src="<?= h(url('assets/js/firebase-notifications.js?v=' . filemtime(APP_ROOT . '/assets/js/firebase-notifications.js'))) ?>"></script>
<?php endif; ?>

</body>

</html>
