<?php
require_once __DIR__ . '/../../auth/guard.php';
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$senha_atual = $_POST['senha_atual'] ?? '';
$nova_senha  = $_POST['nova_senha']  ?? '';
$conf_senha  = $_POST['conf_senha']  ?? '';

// Validações
if (strlen($nova_senha) < 8)
    json_out(false, 'A nova senha deve ter pelo menos 8 caracteres.');

if (!preg_match('/[A-Z]/', $nova_senha))
    json_out(false, 'A nova senha deve conter pelo menos uma letra maiúscula.');

if (!preg_match('/[0-9]/', $nova_senha))
    json_out(false, 'A nova senha deve conter pelo menos um número.');

if ($nova_senha !== $conf_senha)
    json_out(false, 'As senhas não conferem.');

// Busca hash atual
try {
    $stmt = db()->prepare("SELECT senha_hash FROM auth_usuarios WHERE id = :id LIMIT 1");
    $stmt->execute([':id' => $usuario_logado['id']]);
    $usuario = $stmt->fetch();
} catch (PDOException $e) {
    json_out(false, 'Erro interno.');
}

if (!$usuario) json_out(false, 'Usuário não encontrado.');

// Se já tem senha, verifica a senha atual
if (!empty($usuario['senha_hash'])) {
    if (empty($senha_atual)) {
        json_out(false, 'Informe sua senha atual para continuar.');
    }
    if (!password_verify($senha_atual, $usuario['senha_hash'])) {
        json_out(false, 'Senha atual incorreta.');
    }
}

// Gera novo hash e salva
$hash = password_hash($nova_senha, PASSWORD_BCRYPT, ['cost' => 12]);

try {
    db()->prepare("
        UPDATE auth_usuarios
        SET    senha_hash      = :hash,
               primeiro_acesso = 0
        WHERE  id              = :id
    ")->execute([':hash' => $hash, ':id' => $usuario_logado['id']]);

    // Invalida outras sessões ativas do usuário (mantém só a atual)
    db()->prepare("
        DELETE FROM auth_sessoes
        WHERE  usuario_id = :uid
        AND    id         != :sid
    ")->execute([
        ':uid' => $usuario_logado['id'],
        ':sid' => $_SESSION['session_db_id'],
    ]);
} catch (PDOException $e) {
    json_out(false, 'Erro ao salvar nova senha.');
}

json_out(true, 'Senha alterada com sucesso.');