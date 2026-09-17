<?php
require_once __DIR__ . '/../config.php';

iniciar_sessao();

if (empty($_SESSION['usuario_id']) || empty($_SESSION['session_db_id'])) {
    redir(BASE_URL . '/index.php?motivo=sem_sessao');
}

$agora = time();

if (isset($_SESSION['ultimo_ativo'])) {
    $inativoHa = $agora - (int)$_SESSION['ultimo_ativo'];

    if ($inativoHa > SESSION_LIFETIME) {
        _destruir_sessao();
        redir(BASE_URL . '/index.php?motivo=expirado');
    }
}

$_SESSION['ultimo_ativo'] = $agora;

try {
    $stmt = db()->prepare(
        "SELECT
            s.id,
            s.expira_em,
            u.ativo,
            u.is_master,
            u.nome,
            u.email
         FROM auth_sessoes s
         JOIN auth_usuarios u
           ON u.id = s.usuario_id
         WHERE s.id = :sid
           AND s.session_id = :php_sid
           AND s.usuario_id = :uid
         LIMIT 1"
    );

    $stmt->execute([
        ':sid' => $_SESSION['session_db_id'],
        ':php_sid' => session_id(),
        ':uid' => $_SESSION['usuario_id'],
    ]);

    $sessao = $stmt->fetch();
} catch (Throwable $e) {
    error_log('Guard: ' . $e->getMessage());
    _destruir_sessao();
    redir(BASE_URL . '/index.php?motivo=erro_db');
}

if (!$sessao) {
    _destruir_sessao();
    redir(BASE_URL . '/index.php?motivo=sessao_invalida');
}

if (new DateTime() > new DateTime((string)$sessao['expira_em'])) {
    _destruir_sessao_banco((int)$_SESSION['session_db_id']);
    _destruir_sessao();
    redir(BASE_URL . '/index.php?motivo=expirado');
}

if (empty($sessao['ativo'])) {
    _destruir_sessao_banco((int)$_SESSION['session_db_id']);
    _destruir_sessao();
    redir(BASE_URL . '/index.php?motivo=desativado');
}

$isMaster = !empty($sessao['is_master']);

$gruposUsuario = [];

if (!$isMaster) {
    try {
        $stmt = db()->prepare(
            "SELECT g.id, g.nome
             FROM auth_grupos g
             JOIN auth_usuarios_grupos ug
               ON ug.grupo_id = g.id
             WHERE ug.usuario_id = :usuario_id
               AND g.ativo = 1
             ORDER BY g.nome"
        );
        $stmt->execute([':usuario_id' => (int)$_SESSION['usuario_id']]);
        $gruposUsuario = $stmt->fetchAll();
    } catch (Throwable $e) {
        error_log('Guard grupos: ' . $e->getMessage());
    }
}

$usuario_logado = [
    'id' => (int)$_SESSION['usuario_id'],
    'nome' => (string)$sessao['nome'],
    'email' => (string)$sessao['email'],
    'is_master' => $isMaster,
    'grupos' => $gruposUsuario,
];

function guard_permissao(
    string $slug,
    bool $exige_edicao = false
): void {
    global $usuario_logado;

    if ($usuario_logado['is_master']) {
        return;
    }

    try {
        $stmt = db()->prepare(
            "SELECT
                MAX(gp.pode_ver) AS pode_ver,
                MAX(gp.pode_editar) AS pode_editar
             FROM auth_grupo_permissoes gp
             JOIN auth_grupos g
               ON g.id = gp.grupo_id
             JOIN auth_usuarios_grupos ug
               ON ug.grupo_id = g.id
             JOIN auth_modulos m
               ON m.id = gp.modulo_id
             WHERE ug.usuario_id = :usuario_id
               AND g.ativo = 1
               AND g.usar_em_permissoes = 1
               AND m.ativo = 1
               AND m.slug = :slug"
        );

        $stmt->execute([
            ':usuario_id' => $usuario_logado['id'],
            ':slug' => $slug,
        ]);

        $permissao = $stmt->fetch();
    } catch (Throwable $e) {
        error_log('Guard permissão: ' . $e->getMessage());
        http_response_code(500);
        exit('Erro interno.');
    }

    if (!$permissao || empty($permissao['pode_ver'])) {
        http_response_code(403);
        exit('Acesso não autorizado.');
    }

    if ($exige_edicao && empty($permissao['pode_editar'])) {
        http_response_code(403);
        exit('Você não tem permissão para editar este módulo.');
    }
}

function _destruir_sessao(): void
{
    $_SESSION = [];

    if (ini_get('session.use_cookies')) {
        $params = session_get_cookie_params();

        setcookie(
            session_name(),
            '',
            time() - 42000,
            $params['path'],
            $params['domain'],
            $params['secure'],
            $params['httponly']
        );
    }

    session_destroy();
}

function _destruir_sessao_banco(int $sessionDbId): void
{
    try {
        db()->prepare(
            "DELETE FROM auth_sessoes WHERE id = :id"
        )->execute([':id' => $sessionDbId]);
    } catch (Throwable $e) {
        error_log('Falha ao remover sessão: ' . $e->getMessage());
    }
}
