<?php
require_once __DIR__ . '/app/auth.php';
require_once __DIR__ . '/app/db.php';

$admin = require_role('admin');

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: /admin_company_create.php');
    exit;
}

$displayName = trim($_POST['display_name'] ?? '');
$companyStatus = $_POST['company_status'] ?? 'active';
$actorType = $_POST['actor_type'] ?? 'primary';
$originId = (int)($_POST['origin_id'] ?? 0);
$chainId = (int)($_POST['chain_link_type_id'] ?? 0);
$email = trim($_POST['company_email'] ?? '');
$tempPassword = trim($_POST['temp_password'] ?? '');

if (!$displayName || !$email || !$tempPassword || $originId <= 0 || $chainId <= 0) {
    exit('Dados obrigatórios ausentes.');
}

$pdo = db();
$pdo->beginTransaction();

try {
    // 1) cria empresa
    $st = $pdo->prepare("INSERT INTO companies
      (company_status, logo_background_preference, actor_type, origin_id, chain_link_type_id, display_name, has_cnpj, created_at, updated_at)
      VALUES (:company_status, 'light', :actor_type, :origin_id, :chain_id, :display_name, 0, NOW(), NOW())");
    $st->execute([
      'company_status' => $companyStatus,
      'actor_type' => $actorType,
      'origin_id' => $originId,
      'chain_id' => $chainId,
      'display_name' => $displayName
    ]);
    $companyId = (int)$pdo->lastInsertId();

    // 2) cria fluxo de formulário
    $pdo->prepare("INSERT INTO form_submissions (company_id, status, created_at, updated_at)
                   VALUES (:cid, 'draft', NOW(), NOW())")
        ->execute(['cid' => $companyId]);

    // 3) cria usuário company
    $passwordHash = password_hash($tempPassword, PASSWORD_DEFAULT);
    $st = $pdo->prepare("INSERT INTO users (email, password_hash, full_name, role, is_active, created_at, updated_at)
                         VALUES (:email, :hash, :name, 'company', 1, NOW(), NOW())");
    $st->execute([
      'email' => $email,
      'hash' => $passwordHash,
      'name' => $displayName . ' - Responsável'
    ]);
    $userId = (int)$pdo->lastInsertId();

    // 4) vínculo usuário-empresa
    $pdo->prepare("INSERT INTO company_users (company_id, user_id, is_primary, created_at)
                   VALUES (:cid, :uid, 1, NOW())")
        ->execute(['cid' => $companyId, 'uid' => $userId]);

    // 5) gera convite/token
    $plainToken = bin2hex(random_bytes(24));   // enviar por e-mail
    $tokenHash = hash('sha256', $plainToken);

    $pdo->prepare("INSERT INTO invites (company_id, email, token_hash, expires_at, status, created_by_user_id, created_at)
                   VALUES (:cid, :email, :token_hash, DATE_ADD(NOW(), INTERVAL 7 DAY), 'pending', :admin_id, NOW())")
        ->execute([
          'cid' => $companyId,
          'email' => $email,
          'token_hash' => $tokenHash,
          'admin_id' => $admin['id']
        ]);

    $pdo->commit();

    // Link que você manda no e-mail (com token em texto)
    $accessLink = 'https://polodasauderp.com.br/login.php?invite=' . urlencode($plainToken);

    echo "<h2>Empresa criada com sucesso.</h2>";
    echo "<p><strong>Empresa ID:</strong> {$companyId}</p>";
    echo "<p><strong>Login:</strong> " . htmlspecialchars($email) . "</p>";
    echo "<p><strong>Senha temporária:</strong> " . htmlspecialchars($tempPassword) . "</p>";
    echo "<p><strong>Link para enviar à empresa:</strong><br><a href='{$accessLink}'>{$accessLink}</a></p>";
    echo "<p><a href='/admin_company_edit.php'>Voltar ao painel</a></p>";

} catch (Throwable $e) {
    $pdo->rollBack();
    error_log('Erro admin_company_store.php: ' . $e->getMessage());
    http_response_code(500);
    echo "Erro ao criar empresa: " . htmlspecialchars($e->getMessage());
}