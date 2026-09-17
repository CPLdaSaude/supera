<?php
require_once __DIR__ . '/../../auth/guard.php';
if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$nome  = trim($_POST['nome']  ?? '');
$slug  = trim($_POST['slug']  ?? '');
$icone = trim($_POST['icone'] ?? '');
$rota  = trim($_POST['rota']  ?? '');
$ordem = (int)($_POST['ordem'] ?? 0);

if (empty($nome) || strlen($nome) < 2)
    json_out(false, 'Informe um nome com pelo menos 2 caracteres.');

if (empty($slug) || !preg_match('/^[a-z0-9-]+$/', $slug))
    json_out(false, 'Slug inválido. Use apenas letras minúsculas, números e hífens.');

if (empty($rota))
    json_out(false, 'Informe a rota do módulo.');

if (strlen($nome) > 120) json_out(false, 'Nome muito longo.');
if (strlen($slug) > 80)  json_out(false, 'Slug muito longo.');
if (strlen($rota) > 255) json_out(false, 'Rota muito longa.');

// Verifica slug duplicado
try {
    $chk = db()->prepare("SELECT id FROM auth_modulos WHERE slug = :slug LIMIT 1");
    $chk->execute([':slug' => $slug]);
    if ($chk->fetch()) json_out(false, 'Já existe um módulo com este slug.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

try {
    db()->prepare("
        INSERT INTO auth_modulos (slug, nome, icone, rota, ordem, ativo)
        VALUES (:slug, :nome, :icone, :rota, :ordem, 1)
    ")->execute([
        ':slug'  => $slug,
        ':nome'  => $nome,
        ':icone' => $icone ?: null,
        ':rota'  => $rota,
        ':ordem' => $ordem,
    ]);
} catch (PDOException $e) {
    json_out(false, 'Erro ao criar módulo.');
}

json_out(true, 'Módulo criado com sucesso.');