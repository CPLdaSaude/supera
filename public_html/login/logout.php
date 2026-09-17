<?php
// ============================================================
//  LOGOUT.PHP
//  Destrói a sessão PHP e o registro no banco, depois
//  redireciona ao login com mensagem de confirmação.
// ============================================================

require_once __DIR__ . '/config.php';
iniciar_sessao();

// Remove sessão do banco se existir
if (!empty($_SESSION['session_db_id'])) {
    try {
        db()->prepare("DELETE FROM auth_sessoes WHERE id = :id")
           ->execute([':id' => (int) $_SESSION['session_db_id']]);
    } catch (PDOException $e) {
        // Silencia — o importante é destruir a sessão PHP
    }
}

// Destroi sessão PHP
$_SESSION = [];

if (ini_get('session.use_cookies')) {
    $p = session_get_cookie_params();
    setcookie(
        session_name(), '',
        time() - 42000,
        $p['path'],
        $p['domain'],
        $p['secure'],
        $p['httponly']
    );
}

session_destroy();

// Redireciona ao login
redir(BASE_URL . '/index.php?motivo=logout');