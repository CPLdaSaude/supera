<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../vendor/autoload.php';
require_once __DIR__ . '/../../lib/Mail.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) json_out(false, 'Acesso negado.');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(false, 'Método inválido.');

$id = (int)($_POST['id'] ?? 0);
if ($id <= 0) json_out(false, 'ID inválido.');

$pdo = db();
try {
    $stmt = $pdo->prepare('SELECT id,nome,email,ativo,primeiro_acesso,is_master FROM auth_usuarios WHERE id=:id LIMIT 1');
    $stmt->execute([':id'=>$id]);
    $u = $stmt->fetch();
    if (!$u || !empty($u['is_master'])) json_out(false, 'Usuário não encontrado.');
    if (!(int)$u['ativo']) json_out(false, 'Ative o usuário antes de reenviar o convite.');
    if (!(int)$u['primeiro_acesso']) json_out(false, 'Este usuário já concluiu o primeiro acesso.');

    $pdo->beginTransaction();
    $pdo->prepare('UPDATE auth_convites SET usado=1 WHERE usuario_id=:uid AND usado=0')->execute([':uid'=>$id]);
    $token = bin2hex(random_bytes(32));
    $expira = (new DateTimeImmutable('now', new DateTimeZone('America/Sao_Paulo')))
        ->modify('+72 hours')->format('Y-m-d H:i:s');
    $pdo->prepare('INSERT INTO auth_convites(usuario_id,token,expira_em,usado) VALUES(:uid,:token,:expira,0)')
        ->execute([':uid'=>$id, ':token'=>$token, ':expira'=>$expira]);
    $pdo->commit();

    $link = BASE_URL . '/convite.php?token=' . rawurlencode($token);
    Mail::convitePrimeiroAcesso((string)$u['email'], (string)$u['nome'], $link);
    Auditoria::registrar($usuario_logado['id'], 'convite_reenviado', 'usuarios',
        'Reenviou convite de primeiro acesso para ' . $u['email']);
    json_out(true, 'Novo convite enviado com validade de 72 horas.');
} catch (Throwable $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    error_log('Erro ao reenviar convite: ' . $e->getMessage());
    json_out(false, 'Não foi possível reenviar o convite.');
}
