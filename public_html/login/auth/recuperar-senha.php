<?php
// ============================================================
//  AUTH/RECUPERAR-SENHA.PHP
//  Envia e-mail com link de redefinição de senha.
//  Sempre retorna sucesso para não revelar se o e-mail existe.
// ============================================================

require_once __DIR__ . '/../config.php';
require_once __DIR__ . '/../lib/EmailEventos.php';

header('Content-Type: application/json; charset=utf-8');

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    json_out(false, 'Método não permitido.');
}

$email           = trim($_POST['email']           ?? '');
$recaptcha_token = trim($_POST['recaptcha_token'] ?? '');

// Sempre retorna sucesso visualmente (anti-enumeração)
if (empty($email) || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
    json_out(true, 'Se o e-mail estiver cadastrado, você receberá as instruções.');
}

if (!verificar_recaptcha($recaptcha_token)) {
    json_out(true, 'Se o e-mail estiver cadastrado, você receberá as instruções.');
}

// Busca usuário
try {
    $stmt = db()->prepare("SELECT id, nome FROM auth_usuarios WHERE email = :email AND ativo = 1 LIMIT 1");
    $stmt->execute([':email' => $email]);
    $usuario = $stmt->fetch();
} catch (PDOException $e) {
    json_out(true, 'Se o e-mail estiver cadastrado, você receberá as instruções.');
}

if (!$usuario) {
    json_out(true, 'Se o e-mail estiver cadastrado, você receberá as instruções.');
}

// Gera token único
$token    = bin2hex(random_bytes(32));
$expira   = (new DateTime())->modify('+60 minutes')->format('Y-m-d H:i:s');

// Invalida tokens anteriores deste usuário
try {
    db()->prepare("UPDATE auth_tokens_recuperacao SET usado = 1 WHERE usuario_id = :uid")
       ->execute([':uid' => $usuario['id']]);

    db()->prepare("
        INSERT INTO auth_tokens_recuperacao (usuario_id, token, expira_em)
        VALUES (:uid, :token, :exp)
    ")->execute([
        ':uid'   => $usuario['id'],
        ':token' => $token,
        ':exp'   => $expira,
    ]);
} catch (PDOException $e) {
    json_out(true, 'Se o e-mail estiver cadastrado, você receberá as instruções.');
}

// Dispara o template centralizado.
$link = BASE_URL . '/redefinir-senha.php?token=' . rawurlencode($token);

EmailEventos::disparar(
    'recuperacao_senha',
    [
        'nome' => (string)$usuario['nome'],
        'link' => $link,
        'validade_minutos' => '60',
    ],
    [],
    [
        'destinatarios' => [[
            'email' => $email,
            'nome' => (string)$usuario['nome'],
        ]],
    ]
);

json_out(true, 'Se o e-mail estiver cadastrado, você receberá as instruções.');