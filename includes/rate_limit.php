<?php
// Helper rate limiting berbasis file dengan flock untuk proteksi brute-force auth

function get_client_ip(): string
{
    $remoteAddr = trim((string)($_SERVER['REMOTE_ADDR'] ?? ''));

    // Hanya percaya header proxy jika koneksi datang dari jaringan private/reserved/loopback
    // (misalnya bridge Docker atau Cloudflare Tunnel), bukan langsung dari IP publik.
    $isPublicRemote = $remoteAddr !== ''
        && filter_var($remoteAddr, FILTER_VALIDATE_IP, FILTER_FLAG_NO_PRIV_RANGE | FILTER_FLAG_NO_RES_RANGE) !== false;

    if ($isPublicRemote) {
        return $remoteAddr;
    }

    $cfIp = trim((string)($_SERVER['HTTP_CF_CONNECTING_IP'] ?? ''));
    if ($cfIp !== '' && filter_var($cfIp, FILTER_VALIDATE_IP) !== false) {
        return $cfIp;
    }

    $xff = trim((string)($_SERVER['HTTP_X_FORWARDED_FOR'] ?? ''));
    if ($xff !== '') {
        foreach (explode(',', $xff) as $part) {
            $candidate = trim($part);
            if ($candidate !== '' && filter_var($candidate, FILTER_VALIDATE_IP) !== false) {
                return $candidate;
            }
        }
    }

    if ($remoteAddr !== '' && filter_var($remoteAddr, FILTER_VALIDATE_IP) !== false) {
        return $remoteAddr;
    }

    return '0.0.0.0';
}

function rate_limit_dir(): string
{
    $dir = rtrim(sys_get_temp_dir(), '/') . '/tiketin_ratelimit';
    if (!is_dir($dir)) {
        @mkdir($dir, 0700, true);
    }
    @chmod($dir, 0700);
    return $dir;
}

function rate_limit_file(string $bucket): string
{
    return rate_limit_dir() . '/' . hash('sha256', $bucket) . '.json';
}

function rate_limit_check(string $bucket, int $maxAttempts, int $windowSeconds): array
{
    $file = rate_limit_file($bucket);
    if (!is_file($file)) {
        return [
            'allowed' => true,
            'remaining' => $maxAttempts,
            'retry_after' => 0,
        ];
    }

    $fp = @fopen($file, 'rb');
    if ($fp === false) {
        return [
            'allowed' => true,
            'remaining' => $maxAttempts,
            'retry_after' => 0,
        ];
    }

    $raw = '';
    if (flock($fp, LOCK_SH)) {
        $raw = stream_get_contents($fp);
        flock($fp, LOCK_UN);
    }
    fclose($fp);

    $decoded = is_string($raw) && $raw !== '' ? json_decode($raw, true) : [];
    if (!is_array($decoded)) {
        $decoded = [];
    }

    $now = time();
    $cutoff = $now - $windowSeconds;
    $valid = [];
    foreach ($decoded as $ts) {
        if (is_int($ts) || is_numeric($ts)) {
            $val = (int)$ts;
            if ($val >= $cutoff) {
                $valid[] = $val;
            }
        }
    }

    $count = count($valid);
    $allowed = $count < $maxAttempts;
    $remaining = max(0, $maxAttempts - $count);
    $retryAfter = 0;

    if (!$allowed && $count > 0) {
        $oldest = min($valid);
        $retryAfter = max(1, ($oldest + $windowSeconds) - $now);
    }

    return [
        'allowed' => $allowed,
        'remaining' => $remaining,
        'retry_after' => $retryAfter,
    ];
}

function rate_limit_hit(string $bucket, int $windowSeconds): void
{
    $file = rate_limit_file($bucket);
    $fp = @fopen($file, 'c+b');
    if ($fp === false) {
        return;
    }

    if (flock($fp, LOCK_EX)) {
        @chmod($file, 0600);
        rewind($fp);
        $raw = stream_get_contents($fp);
        $decoded = is_string($raw) && $raw !== '' ? json_decode($raw, true) : [];
        if (!is_array($decoded)) {
            $decoded = [];
        }

        $now = time();
        $cutoff = $now - $windowSeconds;
        $valid = [];
        foreach ($decoded as $ts) {
            if (is_int($ts) || is_numeric($ts)) {
                $val = (int)$ts;
                if ($val >= $cutoff) {
                    $valid[] = $val;
                }
            }
        }

        $valid[] = $now;

        ftruncate($fp, 0);
        rewind($fp);
        fwrite($fp, json_encode(array_values($valid)));
        fflush($fp);
        flock($fp, LOCK_UN);
    }

    fclose($fp);
}

function rate_limit_clear(string $bucket): void
{
    $file = rate_limit_file($bucket);
    if (is_file($file)) {
        @unlink($file);
    }
}

function render_rate_limit_response(int $retryAfter, string $backUrl, string $message): void
{
    $safeRetryAfter = max(1, $retryAfter);
    http_response_code(429);
    header('Retry-After: ' . $safeRetryAfter);
    header('X-RateLimit-Blocked: 1');
    header('Content-Type: text/html; charset=UTF-8');

    $escapedMessage = htmlspecialchars($message, ENT_QUOTES, 'UTF-8');
    $escapedBackUrl = htmlspecialchars($backUrl, ENT_QUOTES, 'UTF-8');
    $escapedRetry = htmlspecialchars((string)$safeRetryAfter, ENT_QUOTES, 'UTF-8');

    echo <<<HTML
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Terlalu Banyak Permintaan — Tiketin</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            background: #f8fafc;
            color: #0f172a;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            padding: 1.5rem;
        }
        .card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            max-width: 440px;
            width: 100%;
            padding: 2rem;
            box-shadow: 0 10px 25px rgba(15, 23, 42, 0.06);
        }
        h1 {
            margin: 0 0 0.75rem;
            font-size: 1.25rem;
            color: #b91c1c;
        }
        p {
            margin: 0 0 1rem;
            line-height: 1.6;
            color: #334155;
        }
        .retry {
            font-size: 0.9rem;
            color: #64748b;
        }
        a.button {
            display: inline-block;
            margin-top: 0.5rem;
            padding: 0.6rem 1.1rem;
            background: #0f172a;
            color: #ffffff;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
        }
    </style>
</head>
<body>
    <main class="card" role="alert">
        <h1>Terlalu Banyak Percobaan (429)</h1>
        <p>{$escapedMessage}</p>
        <p class="retry">Silakan coba lagi dalam {$escapedRetry} detik.</p>
        <a class="button" href="{$escapedBackUrl}">Kembali</a>
    </main>
</body>
</html>
HTML;
    exit;
}
