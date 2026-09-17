<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$nome = trim($_POST['nome'] ?? '');
$descricao = trim($_POST['descricao'] ?? '');

if (empty($nome) || strlen($nome) < 2)
    json_out(false, 'Informe o nome do grupo.');

// Verifica se nome já existe
try {
    $chk = db()->prepare("SELECT id FROM auth_grupos WHERE LOWER(nome) = LOWER(:nome) LIMIT 1");
    $chk->execute([':nome' => $nome]);
    if ($chk->fetch()) json_out(false, 'Este nome de grupo já está em uso.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

// Cria o grupo
try {
    $ins = db()->prepare("
        INSERT INTO auth_grupos (nome, descricao, ativo)
        VALUES (:nome, :desc, 1)
    ");
    $ins->execute([':nome' => $nome, ':desc' => $descricao ?: null]);
    $grupo_id = (int) db()->lastInsertId();
} catch (PDOException $e) {
    json_out(false, 'Erro ao criar grupo.');
}

// Registra na auditoria
Auditoria::grupo_criado($usuario_logado['id'], [
    'id' => $grupo_id,
    'nome' => $nome,
    'descricao' => $descricao
]);

json_out(true, 'Grupo criado com sucesso.');
