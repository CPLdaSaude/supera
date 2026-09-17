<?php
require_once __DIR__ . '/app/auth.php';
require_once __DIR__ . '/app/db.php';
require_once __DIR__ . '/app/company_repo.php';

$u = require_role('admin');
$companyId = (int)($_GET['id'] ?? 0);
if ($companyId <= 0) exit('ID inválido.');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    admin_save_company_core($companyId, $_POST);
    header('Location: admin_company_view.php?id=' . $companyId . '&ok=1');
    exit;
}

$c = admin_get_company($companyId);
if (!$c) exit('Empresa não encontrada.');

$origins = db()->query("SELECT id, label_pt FROM origins WHERE is_active=1 ORDER BY sort_order, label_pt")->fetchAll();
$links   = db()->query("SELECT id, label_pt FROM chain_link_types WHERE is_active=1 ORDER BY sort_order, label_pt")->fetchAll();
?>
<!doctype html>
<html lang="pt-BR">
<head><meta charset="utf-8"><title>Editar Empresa</title></head>
<body>
  <h1>Editar Empresa (Admin)</h1>
  <p><a href="admin_company_edit.php">← voltar</a></p>
  <?php if (isset($_GET['ok'])): ?><p style="color:green">Salvo com sucesso.</p><?php endif; ?>

  <form method="post">
    <label>Status da empresa
      <select name="company_status">
        <option value="active" <?= $c['company_status']==='active'?'selected':'' ?>>Ativa</option>
        <option value="inactive" <?= $c['company_status']==='inactive'?'selected':'' ?>>Inativa</option>
      </select>
    </label><br><br>

    <label>Fundo da logo
      <select name="logo_background_preference">
        <option value="light" <?= $c['logo_background_preference']==='light'?'selected':'' ?>>Claro</option>
        <option value="dark" <?= $c['logo_background_preference']==='dark'?'selected':'' ?>>Escuro</option>
      </select>
    </label><br><br>

    <label>Tipo de ator
      <select name="actor_type">
        <option value="primary" <?= $c['actor_type']==='primary'?'selected':'' ?>>Primário</option>
        <option value="complementary" <?= $c['actor_type']==='complementary'?'selected':'' ?>>Complementar</option>
      </select>
    </label><br><br>

    <label>Origem
      <select name="origin_id">
        <?php foreach($origins as $o): ?>
          <option value="<?= (int)$o['id'] ?>" <?= (int)$c['origin_id']===(int)$o['id']?'selected':'' ?>>
            <?= htmlspecialchars($o['label_pt']) ?>
          </option>
        <?php endforeach; ?>
      </select>
    </label><br><br>

    <label>Tipo de elo
      <select name="chain_link_type_id">
        <?php foreach($links as $l): ?>
          <option value="<?= (int)$l['id'] ?>" <?= (int)$c['chain_link_type_id']===(int)$l['id']?'selected':'' ?>>
            <?= htmlspecialchars($l['label_pt']) ?>
          </option>
        <?php endforeach; ?>
      </select>
    </label><br><br>

    <label>Tem CNPJ?
      <select name="has_cnpj">
        <option value="1" <?= (int)$c['has_cnpj']===1?'selected':'' ?>>Sim</option>
        <option value="0" <?= (int)$c['has_cnpj']===0?'selected':'' ?>>Não</option>
      </select>
    </label><br><br>

    <label>CNPJ <input type="text" name="cnpj" value="<?= htmlspecialchars($c['cnpj'] ?? '') ?>"></label><br><br>
    <label>Razão social <input type="text" name="legal_name" value="<?= htmlspecialchars($c['legal_name'] ?? '') ?>"></label><br><br>
    <label>Nome fantasia <input type="text" name="trade_name" value="<?= htmlspecialchars($c['trade_name'] ?? '') ?>"></label><br><br>

    <label>Latitude <input type="text" name="hq_latitude" value="<?= htmlspecialchars($c['hq_latitude'] ?? '') ?>"></label><br><br>
    <label>Longitude <input type="text" name="hq_longitude" value="<?= htmlspecialchars($c['hq_longitude'] ?? '') ?>"></label><br><br>

    <button type="submit">Salvar</button>
  </form>
</body>
</html>