<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) {
    json_out(false, 'Acesso negado.');
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    json_out(false, 'Método inválido.');
}

$grupoId = (int)($_POST['grupo_id'] ?? 0);
$modulos = json_decode((string)($_POST['modulos'] ?? ''), true);

if ($grupoId <= 0) {
    json_out(false, 'Grupo inválido.');
}

if (!is_array($modulos)) {
    json_out(false, 'Formato inválido.');
}

$pdo = db();

try {
    $stmt = $pdo->prepare(
        "SELECT id, nome
         FROM auth_grupos
         WHERE id = :id
           AND usar_em_permissoes = 1
         LIMIT 1"
    );
    $stmt->execute([':id' => $grupoId]);
    $grupo = $stmt->fetch();

    if (!$grupo) {
        json_out(false, 'Grupo não encontrado.');
    }

    $idsValidos = array_map(
        'intval',
        array_column(
            $pdo->query(
                "SELECT id FROM auth_modulos WHERE ativo = 1"
            )->fetchAll(),
            'id'
        )
    );

    $upsert = $pdo->prepare(
        "INSERT INTO auth_grupo_permissoes
         (grupo_id, modulo_id, pode_ver, pode_editar)
         VALUES
         (:grupo_id, :modulo_id, :pode_ver, :pode_editar)
         ON DUPLICATE KEY UPDATE
           pode_ver = VALUES(pode_ver),
           pode_editar = VALUES(pode_editar)"
    );

    $pdo->beginTransaction();

    foreach ($modulos as $item) {
        $moduloId = (int)($item['modulo_id'] ?? 0);

        if (!in_array($moduloId, $idsValidos, true)) {
            continue;
        }

        $podeVer = !empty($item['pode_ver']) ? 1 : 0;
        $podeEditar = $podeVer && !empty($item['pode_editar']) ? 1 : 0;

        $upsert->execute([
            ':grupo_id' => $grupoId,
            ':modulo_id' => $moduloId,
            ':pode_ver' => $podeVer,
            ':pode_editar' => $podeEditar,
        ]);
    }

    $pdo->commit();

    Auditoria::registrar(
        (int)$usuario_logado['id'],
        'grupo_permissoes_atualizadas',
        'auth_grupo_permissoes',
        'Atualizou permissões do grupo ' . $grupo['nome']
    );

    json_out(true, 'Permissões salvas.');
} catch (Throwable $e) {
    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }

    error_log('Permissões por grupo: ' . $e->getMessage());
    json_out(false, 'Erro ao salvar permissões.');
}
