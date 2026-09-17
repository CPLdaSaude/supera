<?php
// ============================================================
//  AUTH/GOOGLE.PHP — Inicia o fluxo OAuth com o Google
//  Caminho: public_html/login/auth/google.php
// ============================================================

require_once __DIR__ . '/../config.php';
iniciar_sessao();

// Se já está logado, vai ao dashboard
if (!empty($_SESSION['usuario_id'])) {
    redir(BASE_URL . '/dashboard.php');
}

// Gera state aleatório para prevenir CSRF
$state = bin2hex(random_bytes(16));
$_SESSION['oauth_state'] = $state;

// Parâmetros da URL de autorização do Google
$params = http_build_query([
    'client_id'             => GOOGLE_CLIENT_ID,
    'redirect_uri'          => GOOGLE_REDIRECT_URI,
    'response_type'         => 'code',
    'scope'                 => 'openid email profile',
    'access_type'           => 'online',
    'prompt'                => 'select_account',
    'state'                 => $state,
]);

redir('https://accounts.google.com/o/oauth2/v2/auth?' . $params);