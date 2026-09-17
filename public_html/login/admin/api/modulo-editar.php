<?php
require_once __DIR__ . '/../../auth/guard.php';
if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$id    = (int)($_POST['id']    ?? 0);
$nome  = trim($_POST['nome']   ?? '');
$slug  = trim($_POST['slug']   ?? '');
$icone = trim($_POST['icone']  ?? '');
$rota  = trim($_POST['rota']   ?? '');
$ordem = (int)($_POST['ordem'] ?? 0);

if ($id <= 0)                                              json_out(false, 'ID inválido.');
if (empty($nome) || strlen($nome) < 2)                    json_out(false, 'Informe um nome com pelo menos 2 caracteres.');
if (empty($slug) || !preg_match('/^[a-z0-9-]+$/', $slug)) json_out(false, 'Slug inválido.');
if (empty($rota))                                          json_out(false, 'Informe a rota.');

// Verifica se módulo existe
try {
    $chk = db()->prepare("SELECT id FROM auth_modulos WHERE id = :id LIMIT 1");
    $chk->execute([':id' => $id]);
    if (!$chk->fetch()) json_out(false, 'Módulo não encontrado.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

// Verifica slug duplicado em outro módulo
try {
    $chk = db()->prepare("SELECT id FROM auth_modulos WHERE slug = :slug AND id != :id LIMIT 1");
    $chk->execute([':slug' => $slug, ':id' => $id]);
    if ($chk->fetch()) json_out(false, 'Já existe outro módulo com este slug.');
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

try {
    db()->prepare("
        UPDATE auth_modulos
        SET    nome  = :nome,
               slug  = :slug,
               icone = :icone,
               rota  = :rota,
               ordem = :ordem
        WHERE  id    = :id
    ")->execute([
        ':nome'  => $nome,
        ':slug'  => $slug,
        ':icone' => $icone ?: null,
        ':rota'  => $rota,
        ':ordem' => $ordem,
        ':id'    => $id,
    ]);
} catch (PDOException $e) {
    json_out(false, 'Erro ao salvar alterações.');
}

json_out(true, 'Alterações salvas.');