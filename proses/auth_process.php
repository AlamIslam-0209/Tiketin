<?php
// Proses login dan pendaftaran akun baru
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/auth_check.php';
require_once __DIR__ . '/../includes/functions.php';
require_once __DIR__ . '/../includes/rate_limit.php';

$pdo = get_db();
$action = $_GET['action'] ?? ($_POST['action'] ?? '');

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ../login.php');
    exit;
}

if ($action === 'login') {
    $username = trim($_POST['username'] ?? '');
    $password = $_POST['password'] ?? '';

    $clientIp = get_client_ip();
    $ipBucket = 'login_ip:' . $clientIp;
    $ipLimit = rate_limit_check($ipBucket, 15, 600);
    if (!$ipLimit['allowed']) {
        render_rate_limit_response(
            $ipLimit['retry_after'],
            '../login.php',
            'Terlalu banyak percobaan login dari alamat IP Anda. Silakan coba lagi nanti.'
        );
    }

    $acctBucket = 'login_acct:' . $clientIp . ':' . strtolower($username);
    if ($username !== '') {
        $acctLimit = rate_limit_check($acctBucket, 5, 600);
        if (!$acctLimit['allowed']) {
            render_rate_limit_response(
                $acctLimit['retry_after'],
                '../login.php',
                'Terlalu banyak percobaan login untuk akun ini. Silakan coba lagi nanti.'
            );
        }
    }

    if (empty($username) || empty($password)) {
        set_flash('error', 'Silakan isi username dan password.');
        header('Location: ../login.php');
        exit;
    }

    try {
        $stmt = $pdo->prepare("SELECT * FROM users WHERE LOWER(username) = LOWER(?) LIMIT 1");
        $stmt->execute([$username]);
        $user = $stmt->fetch();

        $dummyHash = '$2y$10$usesomesillystringfore7hnbRJHxXVLeakoG8K30oukPsA.ztMG';
        $storedHash = $user ? (string)$user['password'] : $dummyHash;
        $passwordValid = password_verify($password, $storedHash) && (bool)$user;

        if ($passwordValid) {
            if (password_needs_rehash($storedHash, PASSWORD_DEFAULT)) {
                $newHash = password_hash($password, PASSWORD_DEFAULT);
                $rehashStmt = $pdo->prepare("UPDATE users SET password = ? WHERE id = ?");
                $rehashStmt->execute([$newHash, $user['id']]);
            }

            rate_limit_clear($acctBucket);

            session_regenerate_id(true);
            unset($_SESSION['csrf_token']);
            $_SESSION['user'] = [
                'id'           => $user['id'],
                'username'     => $user['username'],
                'role'         => $user['role'],
                'full_name'    => $user['full_name'],
                'organization' => $user['organization']
            ];

            set_flash('success', 'Selamat datang kembali, ' . $user['full_name'] . '!');

            // Pastikan redirect cuma boleh ke path internal yang aman
            $target = trim($_POST['redirect'] ?? '');
            $isSafeRedirect = $target !== ''
                && !str_contains($target, ':')
                && !str_contains($target, '//')
                && !str_starts_with($target, '/')
                && !str_starts_with($target, '\\')
                && !str_contains($target, '..')
                && preg_match('/^[a-zA-Z0-9_\-\.\/#?=&]+$/', $target) === 1;
            if ($isSafeRedirect) {
                header("Location: ../{$target}");
            } else {
                header("Location: ../" . home_for($user['role']));
            }
            exit;
        } else {
            rate_limit_hit($ipBucket, 600);
            if ($username !== '') {
                rate_limit_hit($acctBucket, 600);
            }
            usleep(250000);

            set_flash('error', 'Username atau password salah.');
            header('Location: ../login.php');
            exit;
        }
    } catch (Exception $e) {
        set_flash('error', handle_server_error($e, 'Terjadi kesalahan sistem saat login. Silakan coba lagi.'));
        header('Location: ../login.php');
        exit;
    }

} elseif ($action === 'register') {
    $fullName = trim($_POST['fullName'] ?? '');
    $username = trim($_POST['username'] ?? '');
    $password = $_POST['password'] ?? '';

    $clientIp = get_client_ip();
    $regBucket = 'register_ip:' . $clientIp;
    $regLimit = rate_limit_check($regBucket, 5, 900);
    if (!$regLimit['allowed']) {
        render_rate_limit_response(
            $regLimit['retry_after'],
            '../register.php',
            'Terlalu banyak percobaan pendaftaran dari alamat IP Anda. Silakan coba lagi nanti.'
        );
    }

    if (empty($fullName) || strlen($username) < 3 || strlen($password) < 6) {
        set_flash('error', 'Isi nama lengkap, username minimal 3 karakter, dan password minimal 6 karakter.');
        header('Location: ../register.php');
        exit;
    }

    rate_limit_hit($regBucket, 900);

    try {
        $checkStmt = $pdo->prepare("SELECT id FROM users WHERE LOWER(username) = LOWER(?) LIMIT 1");
        $checkStmt->execute([$username]);
        if ($checkStmt->fetch()) {
            set_flash('error', 'Username sudah dipakai oleh pengguna lain.');
            header('Location: ../register.php');
            exit;
        }

        $hashedPassword = password_hash($password, PASSWORD_DEFAULT);
        $insertStmt = $pdo->prepare("INSERT INTO users (username, password, role, full_name) VALUES (?, ?, 'user', ?)");
        $insertStmt->execute([$username, $hashedPassword, $fullName]);
        $newUserId = (int)$pdo->lastInsertId();

        // Pakai session ID baru biar aman dari session fixation
        session_regenerate_id(true);
        unset($_SESSION['csrf_token']);
        $_SESSION['user'] = [
            'id'           => $newUserId,
            'username'     => $username,
            'role'         => 'user',
            'full_name'    => $fullName,
            'organization' => null
        ];

        set_flash('success', 'Pendaftaran berhasil! Selamat datang di Tiketin.');
        header('Location: ../index.php#home');
        exit;
    } catch (Exception $e) {
        set_flash('error', handle_server_error($e, 'Gagal mendaftar. Silakan coba lagi.'));
        header('Location: ../register.php');
        exit;
    }

} else {
    header('Location: ../login.php');
    exit;
}
