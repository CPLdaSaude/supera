<?php
require_once __DIR__ . '/../../auth/guard.php';
if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$id    = (int)($_POST['id']    ?? 0);
$ativo = (int)($_POST['ativo'] ?? 0);

if ($id <= 0)                        json_out(false, 'ID inválido.');
if (!in_array($ativo, [0, 1], true)) json_out(false, 'Status inválido.');

try {
    $chk = db()->prepare("SELECT id FROM auth_modulos WHERE id = :id LIMIT 1");
    $chk->execute([':id' => $id]);
    if (!$chk->fetch()) json_out(false, 'Módulo não encontrado.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

try {
    db()->prepare("UPDATE auth_modulos SET ativo = :ativo WHERE id = :id")
       ->execute([':ativo' => $ativo, ':id' => $id]);
} catch (PDOException $e) {
    json_out(false, 'Erro ao alterar status.');
}

json_out(true, $ativo ? 'Módulo reativado.' : 'Módulo desativado.');