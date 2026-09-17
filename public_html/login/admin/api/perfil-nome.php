<?php
require_once __DIR__ . '/../../auth/guard.php';
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$nome = trim($_POST['nome'] ?? '');

if (empty($nome) || strlen($nome) < 2)
    json_out(false, 'Informe um nome com pelo menos 2 caracteres.');

if (strlen($nome) > 180)
    json_out(false, 'Nome muito longo.');

try {
    db()->prepare("
        UPDATE auth_usuarios SET nome = :nome WHERE id = :id
    ")->execute([':nome' => $nome, ':id' => $usuario_logado['id']]);
} catch (PDOException $e) {
    json_out(false, 'Erro ao salvar nome.');
}

json_out(true, 'Nome atualizado.');