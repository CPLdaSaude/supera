<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) {
    json_out(false, 'Acesso negado.');
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    json_out(false, 'Método inválido.');
}

$id = (int)($_POST['id'] ?? 0);
$nome = trim((string)($_POST['nome'] ?? ''));
$email = mb_strtolower(trim((string)($_POST['email'] ?? '')), 'UTF-8');
$gruposIds = array_values(
    array_unique(
        array_filter(
            array_map('intval', $_POST['grupos_ids'] ?? [])
        )
    )
);

if ($id <= 0) {
    json_out(false, 'ID inválido.');
}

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
        "SELECT id, nome, email, is_master
         FROM auth_usuarios
         WHERE id = :id
         LIMIT 1"
    );
    $stmt->execute([':id' => $id]);
    $anterior = $stmt->fetch();

    if (!$anterior) {
        json_out(false, 'Usuário não encontrado.');
    }

    if (!empty($anterior['is_master'])) {
        json_out(false, 'O Master não pode ser editado por aqui.');
    }

    $stmt = $pdo->prepare(
        "SELECT id
         FROM auth_usuarios
         WHERE email = :email
           AND id <> :id
         LIMIT 1"
    );
    $stmt->execute([
        ':email' => $email,
        ':id' => $id,
    ]);

    if ($stmt->fetch()) {
        json_out(false, 'Este e-mail já está em uso.');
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

    $pdo->prepare(
        "UPDATE auth_usuarios
         SET nome = :nome,
             email = :email
         WHERE id = :id"
    )->execute([
        ':nome' => $nome,
        ':email' => $email,
        ':id' => $id,
    ]);

    $pdo->prepare(
        "DELETE FROM auth_usuarios_grupos
         WHERE usuario_id = :usuario_id"
    )->execute([':usuario_id' => $id]);

    $insert = $pdo->prepare(
        "INSERT INTO auth_usuarios_grupos
         (usuario_id, grupo_id)
         VALUES (:usuario_id, :grupo_id)"
    );

    foreach ($gruposIds as $grupoId) {
        $insert->execute([
            ':usuario_id' => $id,
            ':grupo_id' => $grupoId,
        ]);
    }

    $pdo->commit();

    Auditoria::usuario_editado(
        (int)$usuario_logado['id'],
        $anterior,
        [
            'id' => $id,
            'nome' => $nome,
            'email' => $email,
            'grupos_ids' => $gruposIds,
        ]
    );

    json_out(true, 'Alterações salvas.');
} catch (Throwable $e) {
    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }

    error_log('Editar usuário por grupos: ' . $e->getMessage());
    json_out(false, 'Erro ao salvar alterações.');
}
