<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) {
    json_out(false, 'Acesso negado.');
}

if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $grupoId = (int)($_GET['grupo_id'] ?? 0);

    if ($grupoId <= 0) {
        json_out(false, 'ID do grupo inválido.');
    }

    try {
        $stmt = db()->prepare(
            "SELECT u.id, u.nome, u.email
             FROM auth_usuarios u
             JOIN auth_usuarios_grupos ug
               ON ug.usuario_id = u.id
             WHERE ug.grupo_id = :grupo_id
               AND u.ativo = 1
             ORDER BY u.nome"
        );
        $stmt->execute([':grupo_id' => $grupoId]);
        $usuariosGrupo = $stmt->fetchAll();

        $stmt = db()->prepare(
            "SELECT u.id, u.nome, u.email
             FROM auth_usuarios u
             WHERE u.ativo = 1
               AND NOT EXISTS (
                   SELECT 1
                   FROM auth_usuarios_grupos ug
                   WHERE ug.usuario_id = u.id
                     AND ug.grupo_id = :grupo_id
               )
             ORDER BY u.nome"
        );
        $stmt->execute([':grupo_id' => $grupoId]);
        $usuariosDisponiveis = $stmt->fetchAll();

        json_out(true, 'OK', [
            'usuarios_grupo' => $usuariosGrupo,
            'usuarios_disponiveis' => $usuariosDisponiveis,
        ]);
    } catch (Throwable $e) {
        error_log('Listar usuários do grupo: ' . $e->getMessage());
        json_out(false, 'Erro ao carregar usuários.');
    }
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $grupoId = (int)($_POST['grupo_id'] ?? 0);
    $usuariosIds = array_values(
        array_unique(
            array_filter(
                array_map('intval', $_POST['usuarios_ids'] ?? [])
            )
        )
    );

    if ($grupoId <= 0) {
        json_out(false, 'ID do grupo inválido.');
    }

    try {
        $grupoStmt = db()->prepare(
            "SELECT nome FROM auth_grupos
             WHERE id = :id
             LIMIT 1"
        );
        $grupoStmt->execute([':id' => $grupoId]);
        $grupo = $grupoStmt->fetch();

        if (!$grupo) {
            json_out(false, 'Grupo não encontrado.');
        }

        if ($usuariosIds) {
            $ph = implode(',', array_fill(0, count($usuariosIds), '?'));
            $usuariosStmt = db()->prepare(
                "SELECT id
                 FROM auth_usuarios
                 WHERE ativo = 1
                   AND id IN ($ph)"
            );
            $usuariosStmt->execute($usuariosIds);
            $validos = array_map(
                'intval',
                array_column($usuariosStmt->fetchAll(), 'id')
            );
            sort($validos);
            $recebidos = $usuariosIds;
            sort($recebidos);

            if ($validos !== $recebidos) {
                json_out(false, 'Um ou mais usuários são inválidos.');
            }
        }

        db()->beginTransaction();

        db()->prepare(
            "DELETE FROM auth_usuarios_grupos
             WHERE grupo_id = :grupo_id"
        )->execute([':grupo_id' => $grupoId]);

        if ($usuariosIds) {
            $insert = db()->prepare(
                "INSERT INTO auth_usuarios_grupos
                 (usuario_id, grupo_id)
                 VALUES (:usuario_id, :grupo_id)"
            );

            foreach ($usuariosIds as $usuarioId) {
                $insert->execute([
                    ':usuario_id' => $usuarioId,
                    ':grupo_id' => $grupoId,
                ]);
            }
        }

        db()->commit();

        Auditoria::registrar(
            (int)$usuario_logado['id'],
            'grupo_usuarios_atualizados',
            'auth_grupos',
            sprintf(
                'Atualizou o grupo "%s" com %d usuário(s).',
                $grupo['nome'],
                count($usuariosIds)
            )
        );

        json_out(
            true,
            sprintf(
                'Grupo atualizado com %d usuário(s).',
                count($usuariosIds)
            )
        );
    } catch (Throwable $e) {
        if (db()->inTransaction()) {
            db()->rollBack();
        }

        error_log('Salvar usuários do grupo: ' . $e->getMessage());
        json_out(false, 'Erro ao salvar os usuários do grupo.');
    }
}

json_out(false, 'Método não permitido.');
