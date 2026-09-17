<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$id = (int)($_POST['id'] ?? 0);
$ativo = (int)($_POST['ativo'] ?? 0);

if ($id <= 0) json_out(false, 'ID inválido.');

// Busca o grupo
try {
    $chk = db()->prepare("SELECT nome FROM auth_grupos WHERE id = :id LIMIT 1");
    $chk->execute([':id' => $id]);
    $grupo = $chk->fetch();
    if (!$grupo) json_out(false, 'Grupo não encontrado.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

// Atualiza
try {
    db()->prepare("UPDATE auth_grupos SET ativo = :ativo WHERE id = :id")
       ->execute([':ativo' => $ativo, ':id' => $id]);
} catch (PDOException $e) {
    json_out(false, 'Erro ao atualizar grupo.');
}

// Registra na auditoria
Auditoria::grupo_toggle($usuario_logado['id'], $id, $grupo['nome'], (bool)$ativo);

json_out(true, 'Grupo atualizado com sucesso.');
