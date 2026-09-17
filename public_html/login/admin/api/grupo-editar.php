<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$id = (int)($_POST['id'] ?? 0);
$nome = trim($_POST['nome'] ?? '');
$descricao = trim($_POST['descricao'] ?? '');

if ($id <= 0) json_out(false, 'ID inválido.');
if (empty($nome) || strlen($nome) < 2) json_out(false, 'Informe o nome do grupo.');

// Busca o grupo atual
try {
    $chk = db()->prepare("SELECT nome, descricao FROM auth_grupos WHERE id = :id LIMIT 1");
    $chk->execute([':id' => $id]);
    $grupo = $chk->fetch();
    if (!$grupo) json_out(false, 'Grupo não encontrado.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

// Verifica se nome já existe em outro grupo
try {
    $chk = db()->prepare("SELECT id FROM auth_grupos WHERE LOWER(nome) = LOWER(:nome) AND id != :id LIMIT 1");
    $chk->execute([':nome' => $nome, ':id' => $id]);
    if ($chk->fetch()) json_out(false, 'Este nome de grupo já está em uso.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

// Atualiza
try {
    db()->prepare("
        UPDATE auth_grupos
        SET nome = :nome, descricao = :desc
        WHERE id = :id
    ")->execute([':nome' => $nome, ':desc' => $descricao ?: null, ':id' => $id]);
} catch (PDOException $e) {
    json_out(false, 'Erro ao salvar alterações.');
}

// Registra na auditoria
Auditoria::grupo_editado($usuario_logado['id'], 
    ['id' => $id, 'nome' => $grupo['nome'], 'descricao' => $grupo['descricao']],
    ['id' => $id, 'nome' => $nome, 'descricao' => $descricao]
);

json_out(true, 'Grupo atualizado com sucesso.');
