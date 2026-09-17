<?php
require_once __DIR__ . '/../../auth/guard.php';
if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$raw = $_POST['ordem'] ?? '';
if (empty($raw)) json_out(false, 'Dados inválidos.');

$itens = json_decode($raw, true);
if (!is_array($itens)) json_out(false, 'Formato inválido.');

try {
    $stmt = db()->prepare("UPDATE auth_modulos SET ordem = :ordem WHERE id = :id");
    foreach ($itens as $item) {
        $id    = (int)($item['id']    ?? 0);
        $ordem = (int)($item['ordem'] ?? 0);
        if ($id > 0) {
            $stmt->execute([':ordem' => $ordem, ':id' => $id]);
        }
    }
} catch (PDOException $e) {
    json_out(false, 'Erro ao salvar ordem.');
}

json_out(true, 'Ordem salva.');