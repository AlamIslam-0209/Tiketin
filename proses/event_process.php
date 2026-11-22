<?php
// Proses CRUD event dan update status pesanan oleh organizer atau admin
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/auth_check.php';
require_once __DIR__ . '/../includes/functions.php';

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
    http_response_code(405);
    header('Allow: POST');
    die('Metode tidak diizinkan.');
}

function cleanup_unused_event_image(PDO $pdo, ?string $filename): void
{
    if ($filename === null) {
        return;
    }
    $clean = basename(trim($filename));
    if ($clean === '' || $clean === '.' || $clean === '..') {
        return;
    }

    $stmtEvt = $pdo->prepare("SELECT COUNT(*) FROM events WHERE image_path = ?");
    $stmtEvt->execute([$clean]);
    if ((int)$stmtEvt->fetchColumn() > 0) {
        return;
    }

    $stmtApp = $pdo->prepare("SELECT COUNT(*) FROM applications WHERE image_path = ?");
    $stmtApp->execute([$clean]);
    if ((int)$stmtApp->fetchColumn() > 0) {
        return;
    }

    $path = __DIR__ . '/../uploads/events/' . $clean;
    if (is_file($path)) {
        @unlink($path);
    }
}

$pdo = get_db();
$currentUser = require_login('../login.php');

$action = $_POST['action'] ?? '';
$redirectTarget = $currentUser['role'] === 'admin' ? '../admin.php' : '../organizer.php';

if ($action === 'create') {
    require_role('organizer', '../login.php');

    $name = trim($_POST['name'] ?? '');
    $date = trim($_POST['date'] ?? '');
    $time = trim($_POST['time'] ?? '19:00 WIB');
    $location = trim($_POST['location'] ?? 'Jakarta');
    $price = (int)($_POST['price'] ?? 0);
    $slots = (int)($_POST['slots'] ?? 0);
    $category = trim($_POST['category'] ?? 'Konser');
    $description = trim($_POST['description'] ?? '');

    if (empty($name) || empty($date) || $price < 0 || $slots < 0) {
        set_flash('error', 'Lengkapi seluruh data event dengan harga dan slot yang valid.');
        header('Location: ../organizer.php');
        exit;
    }

    $imgResult = handle_event_image_upload('event_image', 'event', true, null);
    if (!$imgResult['ok']) {
        set_flash('error', $imgResult['error']);
        header('Location: ../organizer.php');
        exit;
    }

    try {
        $stmt = $pdo->prepare("
            INSERT INTO events (owner_id, name, date, time, location, price, slots, category, description, image_path)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ");
        $stmt->execute([
            $currentUser['id'],
            $name,
            $date,
            $time ?: '19:00 WIB',
            $location ?: 'Jakarta',
            $price,
            $slots,
            $category ?: 'Konser',
            $description,
            $imgResult['filename']
        ]);

        set_flash('success', 'Event "' . $name . '" berhasil diterbitkan!');
        header('Location: ../organizer.php');
        exit;
    } catch (Exception $e) {
        if (!empty($imgResult['uploaded_new']) && !empty($imgResult['filename'])) {
            @unlink(__DIR__ . '/../uploads/events/' . basename($imgResult['filename']));
        }
        set_flash('error', handle_server_error($e, 'Gagal menambahkan event. Silakan coba lagi.'));
        header('Location: ../organizer.php');
        exit;
    }

} elseif ($action === 'update') {
    $eventId = filter_var($_POST['event_id'] ?? '', FILTER_VALIDATE_INT) ?: 0;
    $name = trim($_POST['name'] ?? '');
    $date = trim($_POST['date'] ?? '');
    $time = trim($_POST['time'] ?? '19:00 WIB');
    $location = trim($_POST['location'] ?? 'Jakarta');
    $price = (int)($_POST['price'] ?? 0);
    $slots = (int)($_POST['slots'] ?? 0);
    $category = trim($_POST['category'] ?? 'Konser');
    $description = trim($_POST['description'] ?? '');

    if ($eventId <= 0 || empty($name) || empty($date) || $price < 0 || $slots < 0) {
        set_flash('error', 'Data perubahan event tidak lengkap atau tidak valid.');
        header("Location: {$redirectTarget}");
        exit;
    }

    $imgResult = ['uploaded_new' => false, 'filename' => null];
    try {
        $stmt = $pdo->prepare("SELECT * FROM events WHERE id = ?");
        $stmt->execute([$eventId]);
        $event = $stmt->fetch();

        if (!$event) {
            set_flash('error', 'Event tidak ditemukan.');
            header("Location: {$redirectTarget}");
            exit;
        }

        if ($currentUser['role'] !== 'admin' && (int)$event['owner_id'] !== (int)$currentUser['id']) {
            set_flash('error', 'Anda tidak memiliki wewenang untuk mengubah event ini.');
            header("Location: {$redirectTarget}");
            exit;
        }

        $existingImg = $event['image_path'] ?? null;
        $imgResult = handle_event_image_upload('event_image', 'event', empty($existingImg), $existingImg);
        if (!$imgResult['ok']) {
            set_flash('error', $imgResult['error']);
            header("Location: {$redirectTarget}");
            exit;
        }

        $update = $pdo->prepare("
            UPDATE events 
            SET name = ?, date = ?, time = ?, location = ?, price = ?, slots = ?, category = ?, description = ?, image_path = ?
            WHERE id = ?
        ");
        $update->execute([
            $name, 
            $date, 
            $time ?: '19:00 WIB', 
            $location ?: 'Jakarta', 
            $price, 
            $slots, 
            $category, 
            $description, 
            $imgResult['filename'],
            $eventId
        ]);

        if (!empty($imgResult['uploaded_new']) && !empty($existingImg) && basename(trim((string)$existingImg)) !== basename(trim((string)$imgResult['filename']))) {
            cleanup_unused_event_image($pdo, $existingImg);
        }

        set_flash('success', 'Perubahan event "' . $name . '" berhasil disimpan!');
        header("Location: {$redirectTarget}");
        exit;
    } catch (Exception $e) {
        if (!empty($imgResult['uploaded_new']) && !empty($imgResult['filename'])) {
            @unlink(__DIR__ . '/../uploads/events/' . basename($imgResult['filename']));
        }
        set_flash('error', handle_server_error($e, 'Gagal menyimpan perubahan event. Silakan coba lagi.'));
        header("Location: {$redirectTarget}");
        exit;
    }

} elseif ($action === 'delete') {
    require_role(['organizer', 'admin'], '../login.php');

    $rawEventId = $_POST['event_id'] ?? '';
    $eventId = filter_var($rawEventId, FILTER_VALIDATE_INT) ?: 0;

    if ($eventId <= 0) {
        set_flash('error', 'ID event tidak valid.');
        header("Location: {$redirectTarget}");
        exit;
    }

    try {
        if ($currentUser['role'] === 'admin') {
            $stmt = $pdo->prepare("SELECT * FROM events WHERE id = ?");
            $stmt->execute([$eventId]);
        } else {
            $stmt = $pdo->prepare("SELECT * FROM events WHERE id = ? AND owner_id = ?");
            $stmt->execute([$eventId, $currentUser['id']]);
        }
        $event = $stmt->fetch();

        if (!$event) {
            $msg = $currentUser['role'] === 'admin'
                ? 'Event tidak ditemukan.'
                : 'Hanya organizer pemilik yang dapat menghapus event ini.';
            set_flash('error', $msg);
            header("Location: {$redirectTarget}");
            exit;
        }

        $del = $pdo->prepare("DELETE FROM events WHERE id = ?");
        $del->execute([$eventId]);

        if (!empty($event['image_path'])) {
            cleanup_unused_event_image($pdo, $event['image_path']);
        }

        set_flash('success', 'Event "' . $event['name'] . '" telah berhasil dihapus.');
        header("Location: {$redirectTarget}");
        exit;
    } catch (Exception $e) {
        set_flash('error', handle_server_error($e, 'Gagal menghapus event. Silakan coba lagi.'));
        header("Location: {$redirectTarget}");
        exit;
    }

} elseif ($action === 'update_order_status') {
    require_role('organizer', '../login.php');

    $orderId = filter_var($_POST['order_id'] ?? '', FILTER_VALIDATE_INT) ?: 0;
    $newStatus = trim($_POST['status'] ?? '');

    if ($orderId <= 0 || !in_array($newStatus, ['berhasil', 'dibatalkan'], true)) {
        set_flash('error', 'Status atau ID pesanan tidak valid.');
        header('Location: ../organizer.php');
        exit;
    }

    try {
        $pdo->beginTransaction();

        // Kunci baris order biar kuota tiket nggak balapan kalau dibatalkan bersamaan
        $stmt = $pdo->prepare("
            SELECT o.*, e.owner_id, e.id AS evt_id 
            FROM orders o 
            JOIN events e ON o.event_id = e.id 
            WHERE o.id = ? 
            FOR UPDATE
        ");
        $stmt->execute([$orderId]);
        $order = $stmt->fetch();

        if (!$order || (int)$order['owner_id'] !== (int)$currentUser['id']) {
            throw new DomainException('Anda tidak memiliki wewenang mengelola order ini.');
        }

        if ($order['status'] !== 'menunggu') {
            throw new DomainException('Hanya pesanan berstatus menunggu yang dapat diproses.');
        }

        // Balikin kuota tiket hanya kalau order dibatalkan
        if ($newStatus === 'dibatalkan') {
            $restore = $pdo->prepare("UPDATE events SET slots = slots + ? WHERE id = ?");
            $restore->execute([$order['quantity'], $order['evt_id']]);
        }

        $update = $pdo->prepare("UPDATE orders SET status = ? WHERE id = ?");
        $update->execute([$newStatus, $orderId]);

        $ticketStatus = ($newStatus === 'dibatalkan') ? 'cancelled' : 'valid';
        $updateTickets = $pdo->prepare("UPDATE tickets SET status = ? WHERE order_id = ?");
        $updateTickets->execute([$ticketStatus, $orderId]);

        $pdo->commit();

        $statusLabel = $newStatus === 'berhasil' ? 'diterima' : 'ditolak/dibatalkan';
        set_flash('success', 'Pesanan #' . $order['order_code'] . ' telah ' . $statusLabel . '.');
        header('Location: ../organizer.php');
        exit;
    } catch (Exception $e) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        set_flash('error', handle_server_error($e, 'Gagal memperbarui status order. Silakan coba lagi.'));
        header('Location: ../organizer.php');
        exit;
    }

} else {
    header("Location: {$redirectTarget}");
    exit;
}
