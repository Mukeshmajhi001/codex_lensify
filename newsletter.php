<?php

require_once __DIR__ . '/app/bootstrap.php';
require_once __DIR__ . '/includes/newsletter-handler.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    header('Allow: POST');
    exit;
}

$result = process_newsletter_submission($_POST);
header('Content-Type: application/json; charset=UTF-8');
echo json_encode([
    'success' => $result['success'],
    'message' => $result['message'],
    'csrf' => $result['csrf'],
]);
