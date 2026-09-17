<?php
declare(strict_types=1);

ini_set('log_errors', '1');
ini_set('display_errors', '0'); // produção
error_reporting(E_ALL);

require_once __DIR__ . '/app/auth.php';

// Segurança extra para evitar warning virar dor de cabeça visual
$email = '';
$error = null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    try {
        $ok = login($email, $password);
        if ($ok) {
            $u = auth_user();
            if (($u['role'] ?? '') === 'admin') {
                header('Location: /admin_company_edit.php');
            } else {
                header('Location: /company_form.php');
            }
            exit;
        }
        $error = 'Credenciais inválidas.';
    } catch (Throwable $e) {
        error_log('Erro em login.php: ' . $e->getMessage());
        $error = 'Erro interno. Tente novamente em instantes.';
    }
}
?>
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <title>Login</title>
</head>
<body>
  <h1>Acesso ao sistema</h1>
  <?php if ($error): ?>
    <p style="color:#b91c1c"><?= htmlspecialchars($error) ?></p>
  <?php endif; ?>

  <form method="post">
    <label>E-mail<br>
      <input type="email" name="email" required value="<?= htmlspecialchars($email) ?>">
    </label><br><br>

    <label>Senha<br>
      <input type="password" name="password" required>
    </label><br><br>

    <button type="submit">Entrar</button>
  </form>
</body>
</html>