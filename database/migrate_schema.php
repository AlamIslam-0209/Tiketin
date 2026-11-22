<?php
// Skrip migrasi skema database Tiketin (hanya dapat dijalankan melalui CLI)
if (php_sapi_name() !== 'cli') {
    http_response_code(403);
    exit('Forbidden: CLI only.');
}

require_once __DIR__ . '/../config/database.php';

$pdo = get_db();

foreach (['events', 'applications'] as $table) {
    $colStmt = $pdo->query("SHOW COLUMNS FROM `{$table}` LIKE 'image_path'");
    if (!$colStmt || !$colStmt->fetch()) {
        $pdo->exec("ALTER TABLE `{$table}` ADD COLUMN `image_path` VARCHAR(255) DEFAULT NULL");
        echo "Added column image_path to {$table}.\n";
    } else {
        echo "Column image_path already exists on {$table}.\n";
    }
}

$statusStmt = $pdo->query("SHOW COLUMNS FROM `tickets` LIKE 'status'");
$statusCol = $statusStmt ? $statusStmt->fetch() : false;
$expectedType = "enum('pending','valid','used','cancelled')";
if (
    !$statusCol
    || strtolower((string)($statusCol['Type'] ?? '')) !== $expectedType
    || strtolower((string)($statusCol['Default'] ?? '')) !== 'pending'
) {
    $pdo->exec("ALTER TABLE `tickets` MODIFY COLUMN `status` ENUM('pending','valid','used','cancelled') NOT NULL DEFAULT 'pending'");
    echo "Updated tickets.status ENUM to ('pending','valid','used','cancelled') DEFAULT 'pending'.\n";
} else {
    echo "tickets.status ENUM already up to date.\n";
}

$syncStmt = $pdo->exec("
    UPDATE tickets t
    INNER JOIN orders o ON t.order_id = o.id
    SET t.status = 'pending'
    WHERE o.status = 'menunggu' AND t.status = 'valid'
");
echo "Synced {$syncStmt} ticket(s) for pending orders from 'valid' to 'pending'.\n";
