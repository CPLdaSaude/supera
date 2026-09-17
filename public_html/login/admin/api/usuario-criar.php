<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../vendor/autoload.php';
require_once __DIR__ . '/../../lib/EmailEventos.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) {
    json_out(false, 'Acesso negado.');
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    json_out(false, 'Método inválido.');
}

$nome = trim((string)($_POST['nome'] ?? ''));
$email = mb_strtolower(trim((string)($_POST['email'] ?? '')), 'UTF-8');
$gruposIds = array_values(
    array_unique(
        array_filter(
            array_map('intval', $_POST['grupos_ids'] ?? [])
        )
    )
);

if (mb_strlen($nome, 'UTF-8') < 2) {
    json_out(false, 'Informe o nome completo.');
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    json_out(false, 'Informe um e-mail válido.');
}

if (!$gruposIds) {
    json_out(false, 'Selecione pelo menos um grupo.');
}

$pdo = db();

try {
    $stmt = $pdo->prepare(
        "SELECT id FROM auth_usuarios WHERE email = :email LIMIT 1"
    );
    $stmt->execute([':email' => $email]);

    if ($stmt->fetch()) {
        json_out(false, 'Este e-mail já está cadastrado.');
    }

    $placeholders = implode(',', array_fill(0, count($gruposIds), '?'));

    $stmt = $pdo->prepare(
        "SELECT id
         FROM auth_grupos
         WHERE ativo = 1
           AND id IN ($placeholders)"
    );
    $stmt->execute($gruposIds);

    $validos = array_map(
        'intval',
        array_column($stmt->fetchAll(), 'id')
    );

    sort($validos);
    $recebidos = $gruposIds;
    sort($recebidos);

    if ($validos !== $recebidos) {
        json_out(false, 'Um ou mais grupos são inválidos.');
    }

    $pdo->beginTransaction();

    $stmt = $pdo->prepare(
        "INSERT INTO auth_usuarios
         (nome, email, is_master, ativo, primeiro_acesso)
         VALUES
         (:nome, :email, 0, 1, 1)"
    );
    $stmt->execute([
        ':nome' => $nome,
        ':email' => $email,
    ]);

    $usuarioId = (int)$pdo->lastInsertId();

    $insertGrupo = $pdo->prepare(
        "INSERT INTO auth_usuarios_grupos
         (usuario_id, grupo_id)
         VALUES (:usuario_id, :grupo_id)"
    );

    foreach ($gruposIds as $grupoId) {
        $insertGrupo->execute([
            ':usuario_id' => $usuarioId,
            ':grupo_id' => $grupoId,
        ]);
    }

    $token = bin2hex(random_bytes(32));

    $expira = (new DateTimeImmutable(
        'now',
        new DateTimeZone('America/Sao_Paulo')
    ))->modify('+72 hours')->format('Y-m-d H:i:s');

    $stmt = $pdo->prepare(
        "INSERT INTO auth_convites
         (usuario_id, token, expira_em, usado)
         VALUES (:usuario_id, :token, :expira, 0)"
    );
    $stmt->execute([
        ':usuario_id' => $usuarioId,
        ':token' => $token,
        ':expira' => $expira,
    ]);

    $pdo->commit();

    $link = BASE_URL . '/convite.php?token=' . rawurlencode($token);

    $resultadoEmail = EmailEventos::disparar(
        'usuario_primeiro_acesso',
        [
            'nome' => $nome,
            'link' => $link,
            'validade_horas' => '72',
        ],
        [],
        [
            'destinatarios' => [[
                'email' => $email,
                'nome' => $nome,
            ]],
        ]
    );

    Auditoria::usuario_criado(
        (int)$usuario_logado['id'],
        [
            'id' => $usuarioId,
            'nome' => $nome,
            'email' => $email,
            'grupos_ids' => $gruposIds,
        ]
    );

    json_out(
        true,
        !empty($resultadoEmail['enviados'])
            ? 'Usuário criado e convite enviado.'
            : 'Usuário criado. Confira o histórico de e-mails.'
    );
} catch (Throwable $e) {
    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }

    error_log('Criar usuário por grupos: ' . $e->getMessage());
    json_out(false, 'Não foi possível criar o usuário.');
}
