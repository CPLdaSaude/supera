<?php
require_once __DIR__ . '/../app/auth.php';
require_once __DIR__ . '/../app/company_repo.php';
require_once __DIR__ . '/../app/i18n.php';

$u = require_role('company');
$companyId = find_company_id_by_user($u['id']);
if (!$companyId) exit('Empresa não vinculada ao usuário.');

$status = get_form_status($companyId);
$isLocked = ($status === 'submitted_locked');
?>
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <title><?= t('company.form.title') ?></title>
  <link rel="stylesheet" href="assets/css/theme.css">
</head>
<body>
  <h1><?= t('company.form.title') ?></h1>

  <?php if ($isLocked): ?>
    <div class="alert-lock"><?= t('company.locked') ?></div>
  <?php endif; ?>

  <form method="post" action="company_save.php">
    <fieldset <?= $isLocked ? 'disabled' : '' ?>>
      <label>Nome de exibição
        <input type="text" name="display_name">
      </label>

      <label>Ano de fundação
        <input type="number" name="foundation_year" min="1800" max="<?= date('Y') ?>">
      </label>

      <label>Site <input type="url" name="website_url"></label>
      <label>Instagram <input type="url" name="instagram_url"></label>

      <label>Descrição curta
        <textarea name="short_description" rows="4"></textarea>
      </label>

      <button type="submit"><?= t('company.save_draft') ?></button>
    </fieldset>
  </form>

  <?php if (!$isLocked): ?>
    <form method="post" action="company_submit.php" style="margin-top:12px;">
      <button type="submit"><?= t('company.submit') ?></button>
    </form>
  <?php endif; ?>
</body>
</html>