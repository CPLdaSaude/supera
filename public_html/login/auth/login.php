<?php
// ============================================================
//  AUTH/LOGIN.PHP — Processa o POST de autenticação
//  Retorna JSON: { ok: bool, msg: string, redirect: string }
// ============================================================

require_once __DIR__ . '/../config.php';
iniciar_sessao();

header('Content-Type: application/json; charset=utf-8');

// Só aceita POST
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    json_out(false, 'Método não permitido.');
}

// Se já logado, redireciona
if (!empty($_SESSION['usuario_id'])) {
    json_out(true, 'Já autenticado.', ['redirect' => BASE_URL . '/dashboard.php']);
}

// ── 1. Validação básica dos campos ─────────────────────────
$email = trim($_POST['email'] ?? '');
$senha = $_POST['senha']        ?? '';
$recaptcha_token = $_POST['recaptcha_token'] ?? '';

if (empty($email) || empty($senha)) {
    json_out(false, 'Preencha e-mail e senha.');
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    json_out(false, 'E-mail inválido.');
}

// ── 2. Verifica reCAPTCHA ──────────────────────────────────
if (!verificar_recaptcha($recaptcha_token)) {
    json_out(false, 'Verificação de segurança falhou. Tente novamente.');
}

// ── 3. Busca o usuário no banco ────────────────────────────
try {
    $stmt = db()->prepare("
        SELECT id, nome, email, senha_hash, is_master, ativo
        FROM   auth_usuarios
        WHERE  email = :email
        LIMIT  1
    ");
    $stmt->execute([':email' => $email]);
    $usuario = $stmt->fetch();
} catch (PDOException $e) {
    json_out(false, 'Erro interno. Tente novamente.');
}

// ── 4. Verifica existência e senha ─────────────────────────
// Mesmo que o usuário não exista, roda o verify para evitar
// timing attack (não deixar inferir se e-mail está cadastrado)
$hash_dummy = '$2y$12$invalidhashusedtopreventimaginarytimingattackXXXXXXXXX';
$hash_check  = $usuario ? $usuario['senha_hash'] : $hash_dummy;

if (!$usuario || !password_verify($senha, $hash_check)) {
    json_out(false, 'E-mail ou senha incorretos.');
    // Registra tentativa falhada
Auditoria::login_falha($email, 'Senha incorreta');
}

// ── 5. Verifica se está ativo ──────────────────────────────
if (!$usuario['ativo']) {
    json_out(false, 'Sua conta foi desativada. Entre em contato com o suporte.');
}

// ── 6. Cria sessão segura ──────────────────────────────────
// Regenera o ID de sessão para prevenir session fixation
session_regenerate_id(true);

$agora       = new DateTime();
$expira      = (clone $agora)->modify('+8 hours');
$php_sess_id = session_id();
$ip          = $_SERVER['REMOTE_ADDR']     ?? null;
$user_agent  = $_SERVER['HTTP_USER_AGENT'] ?? null;

// Apaga sessões antigas deste usuário (garante uma sessão ativa por vez)
try {
    db()->prepare("DELETE FROM auth_sessoes WHERE usuario_id = :uid")
       ->execute([':uid' => $usuario['id']]);
} catch (PDOException $e) {
    // Não bloqueia o login por isso
}

// Insere nova sessão no banco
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
    json_out(false, 'Erro ao iniciar sessão. Tente novamente.');
}

// ── 7. Grava dados na sessão PHP ───────────────────────────
$_SESSION['usuario_id']    = (int) $usuario['id'];
$_SESSION['session_db_id'] = $session_db_id;
$_SESSION['ultimo_ativo']  = time();

// ── 8. Atualiza hash se necessário (pepper upgrade futuro) ─
if (password_needs_rehash($usuario['senha_hash'], PASSWORD_BCRYPT, ['cost' => 12])) {
    $novo_hash = password_hash($senha, PASSWORD_BCRYPT, ['cost' => 12]);
    try {
        db()->prepare("UPDATE auth_usuarios SET senha_hash = :h WHERE id = :id")
           ->execute([':h' => $novo_hash, ':id' => $usuario['id']]);
    } catch (PDOException $e) { /* Silencia */ }
}

// ── 9. Redireciona para o dashboard ───────────────────────
json_out(true, 'Login realizado.', ['redirect' => BASE_URL . '/dashboard.php']);

// ── 10. Registra na auditoria ──────────────────────────────
Auditoria::login_sucesso($usuario['id'], $usuario['email']);
