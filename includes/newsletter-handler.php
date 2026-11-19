<?php

function process_newsletter_submission(array $post): array
{
    if (empty($_SESSION['csrf'])) {
        $_SESSION['csrf'] = bin2hex(random_bytes(16));
    }

    $email = trim((string) ($post['newsletter_email'] ?? ''));
    $errors = [];

    if (!hash_equals($_SESSION['csrf'], (string) ($post['csrf'] ?? ''))) {
        $errors[] = 'Invalid request. Please try again.';
    }
    if (!empty($post['website'])) {
        $errors[] = 'Spam detected.';
    }
    if ($email === '') {
        $errors[] = 'Email address is required.';
    } elseif (!is_gmail_address($email)) {
        $errors[] = 'Please enter a valid Gmail address ending in @gmail.com.';
    }

    if (!$errors) {
        $config = require __DIR__ . '/emailconfig.php';
        require_once __DIR__ . '/smtp_mailer.php';
        $safeEmail = htmlspecialchars($email, ENT_QUOTES, 'UTF-8');
        $html = '<div style="font-family: Arial, sans-serif; line-height: 1.6;">'
            . '<h2>New Lensify Newsletter Subscriber</h2>'
            . '<p>A new visitor has joined the Lensify mailing list.</p>'
            . '<p><strong>Email:</strong> ' . $safeEmail . '</p>'
            . '<hr><p style="color:#666;">This message was sent from the Lensify website.</p>'
            . '</div>';

        try {
            (new NativeSmtpMailer($config))->send(
                $config['mail_to'],
                'New Lensify Newsletter Subscriber',
                $html,
                $config['smtp_username']
            );
            $_SESSION['csrf'] = bin2hex(random_bytes(16));
            return [
                'success' => true,
                'email' => '',
                'errors' => [],
                'message' => 'Thanks! You have successfully joined Lensify.',
                'csrf' => $_SESSION['csrf'],
            ];
        } catch (Throwable $e) {
            error_log($e->getMessage());
            $errors[] = 'Email could not be sent. Please check the SMTP settings.';
        }
    }

    return [
        'success' => false,
        'email' => $email,
        'errors' => $errors,
        'message' => implode(' ', $errors),
        'csrf' => $_SESSION['csrf'],
    ];
}
