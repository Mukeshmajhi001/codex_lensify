<?php
require_once __DIR__ . '/app/bootstrap.php';
require_login(); header('Content-Type: application/json; charset=utf-8');
if ($_SERVER['REQUEST_METHOD'] !== 'POST' || !verify_csrf()) { http_response_code(419); echo json_encode(['ok'=>false]); exit; }
$token = trim((string)($_POST['token'] ?? ''));
if (!preg_match('/^[A-Za-z0-9:_-]{20,4096}$/', $token)) { http_response_code(422); echo json_encode(['ok'=>false]); exit; }
try {
    if (($_POST['action'] ?? 'subscribe') === 'unsubscribe') db()->prepare('DELETE FROM firebase_device_tokens WHERE user_id = ? AND token = ?')->execute([current_user()['id'],$token]);
    else db()->prepare('INSERT INTO firebase_device_tokens (user_id, token, user_agent, updated_at) VALUES (?, ?, ?, NOW()) ON DUPLICATE KEY UPDATE user_id = VALUES(user_id), user_agent = VALUES(user_agent), updated_at = NOW()')->execute([current_user()['id'],$token,substr((string)($_SERVER['HTTP_USER_AGENT'] ?? ''),0,500)]);
    echo json_encode(['ok'=>true]);
} catch (Throwable $error) {
    error_log('Firebase push subscription failed: ' . $error->getMessage());
    http_response_code(500);
    echo json_encode(['ok' => false, 'error' => 'The notification subscription could not be saved.']);
}
