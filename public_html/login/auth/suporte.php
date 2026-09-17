<?php
// ============================================================
//  AUTH/SUPORTE.PHP
//  Recebe formulário de suporte e envia e-mail.
// ============================================================

require_once __DIR__ . '/../config.php';
require_once __DIR__ . '/../lib/EmailEventos.php';

header('Content-Type: application/json; charset=utf-8');

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    json_out(false, 'Método não permitido.');
}

// ── Validação ──────────────────────────────────────────────
$email           = trim($_POST['email']           ?? '');
$celular         = trim($_POST['celular']         ?? '');
$mensagem        = trim($_POST['mensagem']        ?? '');
$recaptcha_token = trim($_POST['recaptcha_token'] ?? '');

if (empty($email) || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
    json_out(false, 'Informe um e-mail válido.');
}

if (empty($celular)) {
    json_out(false, 'Informe seu celular.');
}

if (empty($mensagem) || mb_strlen($mensagem) < 10) {
    json_out(false, 'Escreva uma mensagem com pelo menos 10 caracteres.');
}

if (mb_strlen($mensagem) > 2000) {
    json_out(false, 'Mensagem muito longa (máximo 2000 caracteres).');
}

// ── reCAPTCHA ──────────────────────────────────────────────
if (!verificar_recaptcha($recaptcha_token)) {
    json_out(false, 'Verificação de segurança falhou. Tente novamente.');
}

// ── Sanitização ────────────────────────────────────────────
$email    = htmlspecialchars($email,    ENT_QUOTES, 'UTF-8');
$celular  = htmlspecialchars($celular,  ENT_QUOTES, 'UTF-8');
$mensagem = htmlspecialchars($mensagem, ENT_QUOTES, 'UTF-8');

// ── Dispara evento centralizado ─────────────────────────
$resultado = EmailEventos::disparar(
    'suporte_solicitado',
    [
        'email' => html_entity_decode($email, ENT_QUOTES, 'UTF-8'),
        'celular' => html_entity_decode($celular, ENT_QUOTES, 'UTF-8'),
        'mensagem' => html_entity_decode($mensagem, ENT_QUOTES, 'UTF-8'),
        'data_hora' => date('d/m/Y H:i:s'),
    ],
    [],
    [
        'destinatarios' => [[
            'email' => (string)config_get('email.support_address'),
            'nome' => 'Suporte Polo da Saúde',
        ]],
        'reply_to_email' => html_entity_decode($email, ENT_QUOTES, 'UTF-8'),
    ]
);

if (!empty($resultado['enviados'])) {
    json_out(true, 'Mensagem enviada com sucesso.');
}

json_out(false, 'Não foi possível enviar. Tente novamente.');
