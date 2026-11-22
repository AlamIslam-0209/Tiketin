<?php
// Endpoint aman untuk menampilkan bukti pembayaran hanya bagi pihak yang berhak
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/includes/functions.php';

$user = require_login('login.php');

$orderId = filter_var($_GET['order_id'] ?? null, FILTER_VALIDATE_INT);
if ($orderId === false || $orderId <= 0) {
    http_response_code(400);
    die('Parameter order_id tidak valid.');
}

$pdo = get_db();
$stmt = $pdo->prepare("
    SELECT o.id, o.user_id, o.payment_proof, e.owner_id
    FROM orders o
    JOIN events e ON o.event_id = e.id
    WHERE o.id = ?
    LIMIT 1
");
$stmt->execute([$orderId]);
$order = $stmt->fetch();

if (!$order || empty($order['payment_proof'])) {
    http_response_code(404);
    die('Bukti pembayaran tidak ditemukan.');
}

$isAuthorized = ($user['role'] === 'admin')
    || ((int)$order['user_id'] === (int)$user['id'])
    || ((int)$order['owner_id'] === (int)$user['id']);

if (!$isAuthorized) {
    http_response_code(403);
    die('Anda tidak memiliki izin untuk melihat bukti pembayaran ini.');
}

$baseDir = realpath(__DIR__ . '/uploads/proofs');
$safeFile = basename((string)$order['payment_proof']);
$fullPath = ($baseDir !== false && $safeFile !== '' && $safeFile !== '.' && $safeFile !== '..')
    ? realpath($baseDir . '/' . $safeFile)
    : false;

if ($baseDir === false || $fullPath === false || !str_starts_with($fullPath, $baseDir . DIRECTORY_SEPARATOR) || !is_file($fullPath)) {
    http_response_code(404);
    die('File bukti pembayaran tidak ditemukan.');
}

$finfo = finfo_open(FILEINFO_MIME_TYPE);
$mimeType = $finfo ? finfo_file($finfo, $fullPath) : false;
if ($finfo) {
    finfo_close($finfo);
}

$allowedMimes = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];
if (!is_string($mimeType) || !in_array($mimeType, $allowedMimes, true)) {
    http_response_code(403);
    die('Tipe file bukti pembayaran tidak diizinkan.');
}

$fileSize = filesize($fullPath);
$downloadName = preg_replace('/[^a-zA-Z0-9_\-\.]/', '_', $safeFile);

header('Content-Type: ' . $mimeType);
if ($fileSize !== false) {
    header('Content-Length: ' . $fileSize);
}
header('X-Content-Type-Options: nosniff');
header('Cache-Control: private, no-store, max-age=0');
header('Content-Disposition: inline; filename="' . $downloadName . '"');

readfile($fullPath);
exit;
