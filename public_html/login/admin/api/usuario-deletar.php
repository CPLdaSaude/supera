<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$id = (int)($_POST['id'] ?? 0);
if ($id <= 0) json_out(false, 'ID inválido.');
if ($id === (int)$usuario_logado['id']) json_out(false, 'Você não pode excluir o próprio usuário.');

$pdo = db();
try {
    $stmt = $pdo->prepare('SELECT id,nome,email,is_master FROM auth_usuarios WHERE id=:id LIMIT 1');
    $stmt->execute([':id'=>$id]);
    $usuario = $stmt->fetch();
    if (!$usuario) json_out(false, 'Usuário não encontrado.');
    if (!empty($usuario['is_master'])) json_out(false, 'O usuário master não pode ser excluído.');

    $pdo->beginTransaction();
    $pdo->prepare('DELETE FROM auth_sessoes WHERE usuario_id=:id')->execute([':id'=>$id]);
    $pdo->prepare('DELETE FROM auth_convites WHERE usuario_id=:id')->execute([':id'=>$id]);
    $pdo->prepare('DELETE FROM auth_usuarios_grupos WHERE usuario_id=:id')->execute([':id'=>$id]);
    $stmt = $pdo->prepare('DELETE FROM auth_usuarios WHERE id=:id');
    $stmt->execute([':id'=>$id]);
    if ($stmt->rowCount() !== 1) throw new RuntimeException('Exclusão não confirmada.');
    $pdo->commit();

    Auditoria::registrar($usuario_logado['id'], 'usuario_excluido', 'usuarios',
        'Excluiu usuário ' . $usuario['email']);
    json_out(true, 'Usuário excluído com sucesso.');
} catch (Throwable $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    error_log('Erro ao excluir usuário: ' . $e->getMessage());
    json_out(false, 'Não foi possível excluir o usuário. Ele pode possuir vínculos que precisam ser preservados.');
}
