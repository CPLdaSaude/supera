<?php
require_once __DIR__ . '/../../auth/guard.php';
if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$id    = (int)($_POST['id']    ?? 0);
$ativo = (int)($_POST['ativo'] ?? 0);

if ($id <= 0) json_out(false, 'ID inválido.');
if (!in_array($ativo, [0, 1], true)) json_out(false, 'Status inválido.');

// Garante que não está desativando o master
try {
    $chk = db()->prepare("SELECT is_master FROM auth_usuarios WHERE id = :id LIMIT 1");
    $chk->execute([':id' => $id]);
    $u = $chk->fetch();
    if (!$u) json_out(false, 'Usuário não encontrado.');
    if (!empty($u['is_master'])) json_out(false, 'O master não pode ser desativado.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

try {
    db()->prepare("UPDATE auth_usuarios SET ativo = :ativo WHERE id = :id")
       ->execute([':ativo' => $ativo, ':id' => $id]);

    // Se desativando, destrói sessões ativas do usuário
    if ($ativo === 0) {
        db()->prepare("DELETE FROM auth_sessoes WHERE usuario_id = :id")
           ->execute([':id' => $id]);
    }
} catch (PDOException $e) {
    json_out(false, 'Erro ao alterar status.');
}

json_out(true, $ativo ? 'Usuário reativado.' : 'Usuário desativado.');

// Registra na auditoria
Auditoria::usuario_toggle($usuario_logado['id'], $id, (bool)$ativo);