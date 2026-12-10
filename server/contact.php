<?php
declare(strict_types=1);

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/**
 * Contact form endpoint for takeodev.com.
 *
 * POST /api/contact.php  (JSON: name, email, message, consent, lang)  ->  {"ok":true} | {"ok":false,"error":"<code>"}
 *
 * Nothing is stored: the message is e-mailed to the owner over SMTP and discarded. The only thing kept is a short-lived,
 * salted hash of the visitor's IP (rate limit); files older than one day are deleted when the next message arrives.
 * Secrets live outside the web root, in /etc/takeodev/contact.env (see contact.env.example); never in this file.
 */

const MAX_BODY = 8192;
const RATE_PER_IP = 3;      // messages per hour per visitor
const RATE_PER_DAY = 40;    // messages per day, all visitors
const CONFIG_PATH = '/etc/takeodev/contact.env';

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
header('X-Content-Type-Options: nosniff');

function respond(int $http, bool $ok, string $error = ''): never
{
    http_response_code($http);
    echo json_encode($ok ? ['ok' => true] : ['ok' => false, 'error' => $error]);
    exit;
}

/** Reads KEY=VALUE lines (no quotes, no export). */
function loadConfig(string $path): array
{
    $cfg = [];
    if (!is_readable($path)) {
        return $cfg;
    }
    foreach (file($path, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES) ?: [] as $line) {
        if ($line[0] === '#' || !str_contains($line, '=')) {
            continue;
        }
        [$k, $v] = explode('=', $line, 2);
        $cfg[trim($k)] = trim($v);
    }
    return $cfg;
}

/** Removes control characters (CR/LF included): used for anything that ends up in a header. */
function oneLine(string $s): string
{
    return trim((string) preg_replace('/[\x00-\x1F\x7F]+/u', ' ', $s));
}

function mimeHeader(string $s): string
{
    return '=?UTF-8?B?' . base64_encode($s) . '?=';
}

/** Sliding-window counter kept in a private temp dir; returns false when the limit is already reached. */
function allow(string $bucket, int $limit, int $window, string $dir): bool
{
    $file = $dir . '/' . $bucket . '.json';
    $fh = fopen($file, 'c+');
    if ($fh === false || !flock($fh, LOCK_EX)) {
        return true; // never block the owner's inbox because of a storage problem
    }
    $now = time();
    $times = json_decode((string) stream_get_contents($fh), true);
    $times = array_values(array_filter(is_array($times) ? $times : [], fn ($t) => is_int($t) && $t > $now - $window));
    $allowed = count($times) < $limit;
    if ($allowed) {
        $times[] = $now;
    }
    ftruncate($fh, 0);
    rewind($fh);
    fwrite($fh, json_encode($times));
    flock($fh, LOCK_UN);
    fclose($fh);
    return $allowed;
}

function smtpExpect($fp, array $okCodes): string
{
    $reply = '';
    while (($line = fgets($fp, 1024)) !== false) {
        $reply .= $line;
        if (strlen($line) < 4 || $line[3] === ' ') {
            break;
        }
    }
    if (!in_array((int) substr($reply, 0, 3), $okCodes, true)) {
        throw new RuntimeException('SMTP unexpected reply: ' . substr($reply, 0, 3));
    }
    return $reply;
}

function smtpSend(array $cfg, string $to, string $replyName, string $replyEmail, string $subject, string $contentType, string $body): void
{
    $host = $cfg['SMTP_HOST'];
    $port = (int) ($cfg['SMTP_PORT'] ?? 465);
    $secure = $cfg['SMTP_SECURE'] ?? 'ssl';
    if ($secure === 'none' && !in_array($host, ['127.0.0.1', 'localhost'], true)) {
        throw new RuntimeException('Plain SMTP is only allowed on localhost');
    }
    $fp = @stream_socket_client(($secure === 'ssl' ? 'ssl://' : 'tcp://') . $host . ':' . $port, $errno, $errstr, 10);
    if ($fp === false) {
        throw new RuntimeException('SMTP connect failed');
    }
    stream_set_timeout($fp, 15);
    try {
        smtpExpect($fp, [220]);
        fwrite($fp, "EHLO takeodev.com\r\n");
        smtpExpect($fp, [250]);
        if (!empty($cfg['SMTP_USER'])) {
            fwrite($fp, "AUTH LOGIN\r\n");
            smtpExpect($fp, [334]);
            fwrite($fp, base64_encode($cfg['SMTP_USER']) . "\r\n");
            smtpExpect($fp, [334]);
            fwrite($fp, base64_encode($cfg['SMTP_PASS'] ?? '') . "\r\n");
            smtpExpect($fp, [235]);
        }
        $from = $cfg['MAIL_FROM'] ?? $cfg['SMTP_USER'];
        fwrite($fp, "MAIL FROM:<$from>\r\n");
        smtpExpect($fp, [250]);
        fwrite($fp, "RCPT TO:<$to>\r\n");
        smtpExpect($fp, [250, 251]);
        fwrite($fp, "DATA\r\n");
        smtpExpect($fp, [354]);

        $headers = [
            'Date: ' . date('r'),
            'From: ' . mimeHeader('Portfólio Takeo') . " <$from>",
            "To: <$to>",
            'Reply-To: ' . mimeHeader($replyName) . " <$replyEmail>",
            'Subject: ' . mimeHeader($subject),
            'Message-ID: <' . bin2hex(random_bytes(12)) . '@takeodev.com>',
            'MIME-Version: 1.0',
            'Content-Type: ' . $contentType,
        ];
        // The body is base64 parts only: no line can start with "." so no dot-stuffing is needed.
        fwrite($fp, implode("\r\n", $headers) . "\r\n\r\n" . $body . ".\r\n");
        smtpExpect($fp, [250]);
        fwrite($fp, "QUIT\r\n");
    } finally {
        fclose($fp);
    }
}


function h(string $s): string
{
    return htmlspecialchars($s, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

/** Texts of the e-mail Takeo receives (always Portuguese). Same layout as the Bridge Fiscal e-mails, portfolio palette. */
function mailTexts(string $lang, string $firstName): array
{
    return [
        'subject' => '[Portfólio] Mensagem de ', 'eyebrow' => 'Nova mensagem', 'heading' => "$firstName escreveu para você",
        'name' => 'Nome', 'email' => 'E-mail', 'lang' => 'Idioma', 'when' => 'Recebida', 'message' => 'Mensagem',
        'langName' => $lang === 'en' ? 'Inglês' : 'Português', 'button' => 'Responder por e-mail',
        'note' => 'Atenção: o e-mail acima foi digitado pelo visitante e não foi confirmado. Antes de enviar qualquer dado seu ou '
            . 'combinar algo, confirme quem é a pessoa (pelo LinkedIn ou WhatsApp, por exemplo).',
    ];
}

/** Plain-text alternative. */
function mailText(string $name, string $email, string $lang, string $when, string $message): string
{
    $t = mailTexts($lang, strtok($name, ' ') ?: $name);
    return $t['heading'] . "

" . $t['name'] . ": $name
" . $t['email'] . ": $email (não confirmado)
" . $t['lang'] . ': ' . $t['langName'] . "
"
        . $t['when'] . ": $when

" . $t['message'] . ":
$message

" . $t['note'] . "

--
Fernando Takeo Miyaji - takeodev.com";
}

/** HTML body (tables and inline styles only, as e-mail clients ignore stylesheets). */
function mailHtml(string $name, string $email, string $lang, string $when, string $message): string
{
    $first = strtok($name, ' ') ?: $name;
    $t = mailTexts($lang, $first);
    $font = "-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif";
    $logo = 'https://www.takeodev.com/icons/Icon-192.png';
    $body = nl2br(h($message), false);
    $emailH = h($email);
    $pre = h(mb_substr(str_replace("\n", ' ', $message), 0, 90));
    $year = date('Y');
    $buttonHref = 'mailto:' . $emailH . '?subject=' . rawurlencode('Re: sua mensagem no portfólio do Takeo');
    $row = fn (string $k, string $v) => '<tr><td style="padding:7px 0;width:120px;font-size:12px;font-weight:700;letter-spacing:.8px;'
        . 'text-transform:uppercase;color:#71717a;vertical-align:top;">' . h($k) . '</td><td style="padding:7px 0;font-size:15px;color:#18181b;'
        . 'vertical-align:top;word-break:break-word;">' . $v . '</td></tr>';
    $rows = $row($t['name'], h($name))
        . $row($t['email'], '<a href="' . $buttonHref . '" style="color:#4316db;text-decoration:none;">' . $emailH . '</a> <span style="color:#a1a1aa;font-size:12px;">(não confirmado)</span>')
        . $row($t['lang'], h($t['langName']))
        . $row($t['when'], h($when));
    $eyebrow = h($t['eyebrow']);
    $heading = h($t['heading']);
    $messageLabel = h($t['message']);
    $button = h($t['button']);
    $note = h($t['note']);
    return <<<HTML
<!doctype html>
<html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="color-scheme" content="light"><meta name="supported-color-schemes" content="light"><title>$heading</title></head>
<body style="margin:0;padding:0;background:#eef0f3;font-family:$font;color:#18181b;-webkit-text-size-adjust:100%;">
<div style="display:none;max-height:0;overflow:hidden;opacity:0;color:#eef0f3;">$pre&#8199;&#847;&#8199;&#847;&#8199;&#847;</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#eef0f3;"><tr><td align="center" style="padding:32px 12px;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="max-width:600px;">
<tr><td style="background:#050816;border-radius:14px 14px 0 0;padding:22px 32px;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr>
<td style="vertical-align:middle;"><table role="presentation" cellpadding="0" cellspacing="0"><tr>
<td style="vertical-align:middle;padding-right:12px;"><img src="$logo" width="40" height="40" alt="FTM" style="display:block;border:1px solid #2a3150;border-radius:10px;color:#00c9ff;font-family:$font;font-size:14px;font-weight:700;line-height:38px;text-align:center;"></td>
<td style="vertical-align:middle;font-family:$font;font-size:19px;line-height:1;color:#ffffff;letter-spacing:-.2px;"><span style="font-weight:400;">Portfólio</span> <strong style="font-weight:700;color:#00c9ff;">Takeo</strong></td>
</tr></table></td>
<td align="right" style="vertical-align:middle;font-family:$font;font-size:11px;font-weight:600;letter-spacing:1.2px;color:#a1a1aa;text-transform:uppercase;white-space:nowrap;">takeodev.com</td>
</tr></table></td></tr>
<tr><td style="line-height:0;font-size:0;"><table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr>
<td width="82%" height="4" style="background:#6a53f5;line-height:4px;font-size:0;">&nbsp;</td>
<td width="18%" height="4" style="background:#00c9ff;line-height:4px;font-size:0;">&nbsp;</td></tr></table></td></tr>
<tr><td style="background:#ffffff;padding:36px 32px 12px;">
<p style="margin:0 0 10px;font-family:$font;font-size:11px;font-weight:700;letter-spacing:1.6px;text-transform:uppercase;color:#6a53f5;">$eyebrow</p>
<h1 style="margin:0 0 18px;font-family:$font;font-size:24px;line-height:1.25;font-weight:700;letter-spacing:-.3px;color:#18181b;">$heading</h1>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="font-family:$font;border-top:1px solid #e4e4e7;border-bottom:1px solid #e4e4e7;margin:0 0 20px;">
$rows
</table>
<p style="margin:0 0 8px;font-family:$font;font-size:11px;font-weight:700;letter-spacing:1.6px;text-transform:uppercase;color:#71717a;">$messageLabel</p>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr>
<td style="border-left:3px solid #00c9ff;background:#fafafa;border-radius:0 8px 8px 0;padding:14px 18px;font-family:$font;font-size:15px;line-height:1.65;color:#27272a;word-break:break-word;">$body</td></tr></table>
</td></tr>
<tr><td style="background:#ffffff;padding:20px 32px 8px;"><table role="presentation" cellpadding="0" cellspacing="0"><tr>
<td style="border-radius:10px;background:#5b3df5;background-image:linear-gradient(90deg,#5b3df5,#1aa7f5);"><a href="$buttonHref" style="display:inline-block;padding:14px 26px;font-family:$font;font-size:15px;font-weight:700;color:#ffffff;text-decoration:none;border-radius:10px;">$button</a></td>
</tr></table></td></tr>
<tr><td style="background:#ffffff;border-radius:0 0 14px 14px;padding:16px 32px 32px;font-family:$font;font-size:13px;line-height:1.55;color:#52525b;">$note</td></tr>
<tr><td style="padding:24px 32px 0;font-family:$font;font-size:12px;line-height:1.7;color:#71717a;" align="center">
<strong style="color:#3f3f46;">Fernando Takeo Miyaji</strong> &middot; Desenvolvedor Full-stack / Flutter<br>
<span style="color:#a1a1aa;">takeodev.com &copy; $year</span></td></tr>
</table></td></tr></table></body></html>
HTML;
}

/** multipart/alternative body (text + HTML, base64). Returns [Content-Type header value, body]. */
function mailMime(string $text, string $html): array
{
    $b = 'a' . bin2hex(random_bytes(12));
    $part = fn (string $type, string $content) => "--$b\r\n"
        . "Content-Type: $type; charset=UTF-8\r\n"
        . "Content-Transfer-Encoding: base64\r\n\r\n"
        . chunk_split(base64_encode($content), 76, "\r\n");
    return ["multipart/alternative; boundary=\"$b\"", $part('text/plain', $text) . $part('text/html', $html) . "--$b--\r\n"];
}

// ---- request checks -------------------------------------------------------------------------------------------

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
    header('Allow: POST');
    respond(405, false, 'method');
}

$cfg = loadConfig(getenv('CONTACT_ENV') ?: CONFIG_PATH);
$allowedOrigins = array_map('trim', explode(',', $cfg['ALLOWED_ORIGINS'] ?? 'https://www.takeodev.com,https://takeodev.com'));
if (!in_array($_SERVER['HTTP_ORIGIN'] ?? '', $allowedOrigins, true)) {
    respond(403, false, 'origin');
}
if (stripos($_SERVER['CONTENT_TYPE'] ?? '', 'application/json') !== 0) {
    respond(415, false, 'type');
}
$raw = file_get_contents('php://input', false, null, 0, MAX_BODY + 1);
if ($raw === false || strlen($raw) > MAX_BODY) {
    respond(413, false, 'size');
}
$in = json_decode($raw, true);
if (!is_array($in)) {
    respond(400, false, 'invalid');
}

$name = oneLine((string) ($in['name'] ?? ''));
$email = oneLine((string) ($in['email'] ?? ''));
$message = str_replace(["\r\n", "\r"], "\n", (string) ($in['message'] ?? ''));
$message = trim((string) preg_replace('/[^\P{C}\n\t]+/u', '', $message)); // drop control characters except newline/tab
$consent = ($in['consent'] ?? false) === true;
$lang = in_array($in['lang'] ?? '', ['pt', 'en'], true) ? $in['lang'] : 'pt';

if (!$consent) {
    respond(422, false, 'consent');
}
if (mb_strlen($name) < 2 || mb_strlen($name) > 100) {
    respond(422, false, 'name');
}
if (mb_strlen($email) > 254 || filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
    respond(422, false, 'email');
}
if (mb_strlen($message) < 10 || mb_strlen($message) > 3000) {
    respond(422, false, 'message');
}

foreach (['SMTP_HOST', 'MAIL_TO'] as $required) {
    if (empty($cfg[$required])) {
        error_log('contact: missing config ' . $required);
        respond(503, false, 'unavailable');
    }
}

// ---- rate limit (salted hash of the IP, never the IP itself) ------------------------------------------------------

$dir = sys_get_temp_dir() . '/takeodev-contact';
if (!is_dir($dir)) {
    @mkdir($dir, 0700, true);
}
foreach (glob($dir . '/*.json') ?: [] as $old) {
    if (filemtime($old) < time() - 86400) {
        @unlink($old);
    }
}
$salt = $cfg['RATE_SALT'] ?? ($cfg['SMTP_USER'] ?? 'takeodev');
$visitor = hash_hmac('sha256', (string) ($_SERVER['REMOTE_ADDR'] ?? ''), $salt);
if (!allow('ip-' . $visitor, RATE_PER_IP, 3600, $dir) || !allow('all', RATE_PER_DAY, 86400, $dir)) {
    respond(429, false, 'rate');
}

// ---- send ----------------------------------------------------------------------------------------------------------

date_default_timezone_set('America/Sao_Paulo');
$when = date('d/m/Y \à\s H:i') . ' (Brasília)';
$first = strtok($name, ' ') ?: $name;
[$type, $mime] = mailMime(mailText($name, $email, $lang, $when, $message), mailHtml($name, $email, $lang, $when, $message));
// Gmail sometimes drops a connection at random: one automatic retry hides it from the visitor.
for ($attempt = 1; ; $attempt++) {
    try {
        smtpSend($cfg, $cfg['MAIL_TO'], $name, $email, mailTexts($lang, $first)['subject'] . mb_substr($name, 0, 60), $type, $mime);
        break;
    } catch (Throwable $e) {
        error_log("contact: send failed (attempt $attempt): " . $e->getMessage()); // no personal data and no secrets in the log
        if ($attempt >= 2) {
            respond(502, false, 'send');
        }
        sleep(1);
    }
}
respond(200, true);

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
