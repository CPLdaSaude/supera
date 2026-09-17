<?php
/* ── Banco de dados ── */
define('DB_HOST', 'localhost');
define('DB_NAME', 'u345492777_inscricao');   /* mesmo do submit.php */
define('DB_USER', 'u345492777_poloadmin');
define('DB_PASS', 'Q6!eKgpl');


/* ── Credenciais do painel admin ── */
/* Troque para o usuário e senha que quiser */
define('ADMIN_USER', 'fred');
define('ADMIN_PASS', 'testedesenha');

/* ── Proteção de sessão ── */
function requerLogin() {
    if (session_status() === PHP_SESSION_NONE) session_start();
    if (empty($_SESSION['admin_logado'])) {
        header('Location: index.php');
        exit;
    }
}

function conectar() {
    return new PDO(
        'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=utf8mb4',
        DB_USER,
        DB_PASS,
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
         PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC]
    );
}