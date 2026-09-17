<?php
// ============================================================
//  AUTH/GOOGLE-CB.PHP — Callback OAuth do Google
//  Caminho: public_html/login/auth/google-cb.php
//
//  Fluxo:
//  1. Valida o state anti-CSRF
//  2. Troca o code por um access_token
//  3. Busca perfil do usuário no Google
//  4. Verifica se o e-mail existe em auth_usuarios e está ativo
//  5. Cria sessão segura e redireciona ao dashboard
// ============================================================

require_once __DIR__ . '/../config.php';
iniciar_sessao();

// Se já está logado, vai ao dashboard
if (!empty($_SESSION['usuario_id'])) {
    redir(BASE_URL . '/dashboard.php');
}

// ── 1. Verifica erros retornados pelo Google ───────────────
if (!empty($_GET['error'])) {
    redir(BASE_URL . '/index.php?motivo=google_cancelado');
}

$code  = trim($_GET['code']  ?? '');
$state = trim($_GET['state'] ?? '');

if (empty($code)) {
    redir(BASE_URL . '/index.php?motivo=google_erro');
}

// ── 2. Valida state anti-CSRF ──────────────────────────────
$state_esperado = $_SESSION['oauth_state'] ?? '';
unset($_SESSION['oauth_state']);

if (empty($state_esperado) || !hash_equals($state_esperado, $state)) {
    redir(BASE_URL . '/index.php?motivo=google_erro');
}

// ── 3. Troca code por access_token ────────────────────────
$token_response = _google_post('https://oauth2.googleapis.com/token', [
    'code'          => $code,
    'client_id'     => GOOGLE_CLIENT_ID,
    'client_secret' => GOOGLE_CLIENT_SECRET,
    'redirect_uri'  => GOOGLE_REDIRECT_URI,
    'grant_type'    => 'authorization_code',
]);

if (empty($token_response['access_token'])) {
    redir(BASE_URL . '/index.php?motivo=google_erro');
}

$access_token = $token_response['access_token'];

// ── 4. Busca dados do usuário no Google ────────────────────
$perfil = _google_get(
    'https://www.googleapis.com/oauth2/v3/userinfo',
    $access_token
);

if (empty($perfil['email'])) {
    redir(BASE_URL . '/index.php?motivo=google_erro');
}

$google_id    = $perfil['sub']   ?? '';
$google_email = $perfil['email'] ?? '';
$google_nome  = $perfil['name']  ?? '';

// ── 5. Busca usuário no banco pelo e-mail ──────────────────
try {
    $stmt = db()->prepare("
        SELECT id, nome, email, ativo, is_master, google_id, primeiro_acesso
        FROM   auth_usuarios
        WHERE  email = :email
        LIMIT  1
    ");
    $stmt->execute([':email' => $google_email]);
    $usuario = $stmt->fetch();
} catch (PDOException $e) {
    redir(BASE_URL . '/index.php?motivo=erro_db');
}

// E-mail não cadastrado no sistema — bloqueia
if (!$usuario) {
    redir(BASE_URL . '/index.php?motivo=google_nao_cadastrado');
}

// Conta desativada
if (!$usuario['ativo']) {
    redir(BASE_URL . '/index.php?motivo=desativado');
}

// ── 6. Vincula google_id se ainda não estava vinculado ─────
if (empty($usuario['google_id']) && !empty($google_id)) {
    try {
        db()->prepare("
            UPDATE auth_usuarios SET google_id = :gid WHERE id = :id
        ")->execute([':gid' => $google_id, ':id' => $usuario['id']]);
    } catch (PDOException $e) {
        // Não bloqueia o login por isso
    }
}

// ── 7. Marca primeiro acesso como concluído (via Google) ───
if ($usuario['primeiro_acesso']) {
    try {
        db()->prepare("
            UPDATE auth_usuarios SET primeiro_acesso = 0 WHERE id = :id
        ")->execute([':id' => $usuario['id']]);
    } catch (PDOException $e) { /* Silencia */ }
}

// ── 8. Cria sessão segura ──────────────────────────────────
session_regenerate_id(true);

$agora       = new DateTime();
$expira      = (clone $agora)->modify('+8 hours');
$php_sess_id = session_id();
$ip          = $_SERVER['REMOTE_ADDR']     ?? null;
$user_agent  = $_SERVER['HTTP_USER_AGENT'] ?? null;

// Remove sessões antigas do usuário
try {
    db()->prepare("DELETE FROM auth_sessoes WHERE usuario_id = :uid")
       ->execute([':uid' => $usuario['id']]);
} catch (PDOException $e) { /* Silencia */ }

// Insere nova sessão
try {
    $ins = db()->prepare("
        INSERT INTO auth_sessoes (usuario_id, session_id, ip, user_agent, expira_em)
        VALUES (:uid, :sid, :ip, :ua, :exp)
    ");
    $ins->execute([
        ':uid' => $usuario['id'],
        ':sid' => $php_sess_id,
        ':ip'  => $ip,
        ':ua'  => $user_agent ? substr($user_agent, 0, 512) : null,
        ':exp' => $expira->format('Y-m-d H:i:s'),
    ]);
    $session_db_id = (int) db()->lastInsertId();
} catch (PDOException $e) {
    redir(BASE_URL . '/index.php?motivo=erro_db');
}

// Grava na sessão PHP
$_SESSION['usuario_id']    = (int) $usuario['id'];
$_SESSION['session_db_id'] = $session_db_id;
$_SESSION['ultimo_ativo']  = time();

// ── 9. Redireciona ao dashboard ────────────────────────────
redir(BASE_URL . '/dashboard.php');


// ══════════════════════════════════════════════════════════
//  Funções auxiliares de HTTP (sem dependência de library)
// ══════════════════════════════════════════════════════════

/**
 * POST via cURL, retorna array decodificado do JSON.
 */
function _google_post(string $url, array $fields): array {
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST           => true,
        CURLOPT_POSTFIELDS     => http_build_query($fields),
        CURLOPT_HTTPHEADER     => ['Content-Type: application/x-www-form-urlencoded'],
        CURLOPT_TIMEOUT        => 15,
        CURLOPT_SSL_VERIFYPEER => true,
    ]);
    $resp = curl_exec($ch);
    $err  = curl_error($ch);
    curl_close($ch);

    if ($err || !$resp) return [];
    return json_decode($resp, true) ?? [];
}

/**
 * GET autenticado via cURL, retorna array decodificado do JSON.
 */
function _google_get(string $url, string $token): array {
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_HTTPHEADER     => ['Authorization: Bearer ' . $token],
        CURLOPT_TIMEOUT        => 15,
        CURLOPT_SSL_VERIFYPEER => true,
    ]);
    $resp = curl_exec($ch);
    $err  = curl_error($ch);
    curl_close($ch);

    if ($err || !$resp) return [];
    return json_decode($resp, true) ?? [];
}