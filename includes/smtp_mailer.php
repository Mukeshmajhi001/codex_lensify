<?php

final class NativeSmtpMailer
{
    private $socket;
    private $config;

    public function __construct(array $config)
    {
        $this->config = $config;
    }

    public function send(string $to, string $subject, string $html, string $replyTo, ?array $attachment = null): void
    {
        $host = 'tcp://' . $this->config['smtp_host'] . ':' . (int) $this->config['smtp_port'];
        $context = stream_context_create();
        $this->socket = @stream_socket_client($host, $errno, $error, 20, STREAM_CLIENT_CONNECT, $context);
        if (!$this->socket) {
            throw new RuntimeException('SMTP connection failed: ' . ($error ?: 'unknown error'));
        }

        stream_set_timeout($this->socket, 20);
        $this->expect(220);
        $this->command('EHLO localhost', 250);

        if (($this->config['smtp_encryption'] ?? '') === 'tls') {
            $this->command('STARTTLS', 220);
            if (!stream_socket_enable_crypto($this->socket, true, STREAM_CRYPTO_METHOD_TLS_CLIENT)) {
                throw new RuntimeException('Could not enable SMTP TLS.');
            }
            $this->command('EHLO localhost', 250);
        }

        $this->command('AUTH LOGIN', 334);
        $this->command(base64_encode($this->config['smtp_username']), 334);
        $this->command(base64_encode($this->config['smtp_password']), 235);
        $this->command('MAIL FROM:<' . $this->config['smtp_username'] . '>', 250);
        $this->command('RCPT TO:<' . $to . '>', 250);
        $this->command('DATA', 354);

        $boundary = '=_email_php_only_' . bin2hex(random_bytes(12));
        $headers = [
            'Date: ' . date('r'),
            'From: ' . $this->config['app_name'] . ' <' . $this->config['smtp_username'] . '>',
            'To: <' . $to . '>',
            'Reply-To: <' . $replyTo . '>',
            'Subject: ' . $this->encodeHeader($subject),
            'MIME-Version: 1.0',
            'Content-Type: multipart/mixed; boundary="' . $boundary . '"',
        ];

        $body = '--' . $boundary . "\r\n"
            . "Content-Type: text/html; charset=UTF-8\r\n"
            . "Content-Transfer-Encoding: 8bit\r\n\r\n"
            . $html . "\r\n";

        if ($attachment !== null) {
            $body .= '--' . $boundary . "\r\n"
                . 'Content-Type: ' . $attachment['type'] . '; name="' . $attachment['name'] . "\"\r\n"
                . 'Content-Disposition: attachment; filename="' . $attachment['name'] . "\"\r\n"
                . "Content-Transfer-Encoding: base64\r\n\r\n"
                . chunk_split(base64_encode(file_get_contents($attachment['tmp_name']))) . "\r\n";
        }

        $message = implode("\r\n", $headers) . "\r\n\r\n" . $body . '--' . $boundary . "--\r\n.\r\n";
        fwrite($this->socket, $message);
        $this->expect(250);
        $this->command('QUIT', 221);
        fclose($this->socket);
    }

    private function command(string $command, int $expected): void
    {
        fwrite($this->socket, $command . "\r\n");
        $this->expect($expected);
    }

    private function expect(int $expected): string
    {
        $response = '';
        while (($line = fgets($this->socket, 515)) !== false) {
            $response .= $line;
            if (isset($line[3]) && $line[3] === ' ') break;
        }
        $code = (int) substr($response, 0, 3);
        if ($code !== $expected) {
            throw new RuntimeException('SMTP error (' . $code . '): ' . trim($response));
        }
        return $response;
    }

    private function encodeHeader(string $value): string
    {
        return '=?UTF-8?B?' . base64_encode($value) . '?=';
    }
}
