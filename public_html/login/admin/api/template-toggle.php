<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$id = (int)($_POST['id'] ?? 0);
$ativo = (int)($_POST['ativo'] ?? 0);

if ($id <= 0) json_out(false, 'ID inválido.');

// Busca o template
try {
    $chk = db()->prepare("SELECT nome FROM email_templates WHERE id = :id LIMIT 1");
    $chk->execute([':id' => $id]);
    $template = $chk->fetch();
    if (!$template) json_out(false, 'Template não encontrado.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

// Atualiza
try {
    db()->prepare("UPDATE email_templates SET ativo = :ativo WHERE id = :id")
       ->execute([':ativo' => $ativo, ':id' => $id]);
} catch (PDOException $e) {
    json_out(false, 'Erro ao atualizar template.');
}

$status = $ativo ? 'ativado' : 'desativado';
Auditoria::registrar($usuario_logado['id'], 'template_' . ($ativo ? 'ativado' : 'desativado'), 'email_templates', "Template {$status}: {$template['nome']}");

json_out(true, 'Template atualizado com sucesso.');
