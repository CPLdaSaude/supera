<?php
require_once __DIR__ . '/app/auth.php';
require_once __DIR__ . '/app/db.php';

$u = require_role('admin');

$origins = db()->query("SELECT id, label_pt FROM origins WHERE is_active=1 ORDER BY sort_order, label_pt")->fetchAll();
$links   = db()->query("SELECT id, label_pt FROM chain_link_types WHERE is_active=1 ORDER BY sort_order, label_pt")->fetchAll();
?>
<!doctype html>
<html lang="pt-BR">
<head><meta charset="utf-8"><title>Nova Empresa</title></head>
<body>
<h1>Nova Empresa</h1>
<p><a href="/admin_company_edit.php">← voltar</a></p>

<form method="post" action="/admin_company_store.php">
  <h3>Dados da empresa</h3>
  <label>Nome de exibição* <input type="text" name="display_name" required></label><br><br>

  <label>Status*
    <select name="company_status" required>
      <option value="active">Ativa</option>
      <option value="inactive">Inativa</option>
    </select>
  </label><br><br>

  <label>Tipo de ator*
    <select name="actor_type" required>
      <option value="primary">Primário</option>
      <option value="complementary">Complementar</option>
    </select>
  </label><br><br>

  <label>Origem*
    <select name="origin_id" required>
      <?php foreach($origins as $o): ?>
        <option value="<?= (int)$o['id'] ?>"><?= htmlspecialchars($o['label_pt']) ?></option>
      <?php endforeach; ?>
    </select>
  </label><br><br>

  <label>Tipo de elo*
    <select name="chain_link_type_id" required>
      <?php foreach($links as $l): ?>
        <option value="<?= (int)$l['id'] ?>"><?= htmlspecialchars($l['label_pt']) ?></option>
      <?php endforeach; ?>
    </select>
  </label><br><br>

  <h3>Acesso da empresa</h3>
  <label>E-mail do responsável administrativo* <input type="email" name="company_email" required></label><br><br>
  <label>Senha inicial temporária* <input type="text" name="temp_password" required></label><br><br>

  <button type="submit">Criar empresa + usuário</button>
</form>
</body>
</html>