<?php
require_once __DIR__ . '/app/auth.php';
require_once __DIR__ . '/app/company_repo.php';

$u = require_role('admin');
$companies = admin_list_companies();
?>
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <title>Painel Admin</title>
  <style>
    body{font-family:Arial,sans-serif;padding:20px}
    .top{display:flex;justify-content:space-between;align-items:center;margin-bottom:16px}
    .btn{display:inline-block;padding:10px 14px;border-radius:8px;text-decoration:none;background:#16a34a;color:#fff}
    table{border-collapse:collapse;width:100%}
    th,td{border:1px solid #ddd;padding:8px}
    th{background:#f3f4f6;text-align:left}
    .empty{padding:14px;border:1px dashed #bbb;border-radius:8px;background:#fafafa;margin-top:12px}
  </style>
</head>
<body>
  <div class="top">
    <h1>Painel Admin</h1>
    <a class="btn" href="/admin_company_create.php">+ Nova empresa</a>
  </div>

  <p>Logado como: <?= htmlspecialchars($u['email']) ?></p>

  <?php if (empty($companies)): ?>
    <div class="empty">
      Nenhuma empresa cadastrada ainda.<br>
      Clique em <strong>+ Nova empresa</strong> para criar o primeiro registro.
    </div>
  <?php else: ?>
    <table>
      <thead>
        <tr>
          <th>ID</th>
          <th>Empresa</th>
          <th>Status empresa</th>
          <th>Status formulário</th>
          <th>Enviado em</th>
          <th>Ações</th>
        </tr>
      </thead>
      <tbody>
      <?php foreach ($companies as $c): ?>
        <tr>
          <td><?= (int)$c['id'] ?></td>
          <td><?= htmlspecialchars($c['display_name']) ?></td>
          <td><?= htmlspecialchars($c['company_status']) ?></td>
          <td><?= htmlspecialchars($c['form_status'] ?? 'draft') ?></td>
          <td><?= htmlspecialchars($c['submitted_at'] ?? '-') ?></td>
          <td>
            <a href="/admin_company_view.php?id=<?= (int)$c['id'] ?>">Editar</a>
            <?php if (($c['form_status'] ?? '') === 'submitted_locked'): ?>
              <form method="post" action="/admin_reopen.php" style="display:inline-block;margin-left:8px">
                <input type="hidden" name="company_id" value="<?= (int)$c['id'] ?>">
                <input type="hidden" name="reason" value="Reaberto pelo admin">
                <button type="submit">Reabrir formulário</button>
              </form>
            <?php endif; ?>
          </td>
        </tr>
      <?php endforeach; ?>
      </tbody>
    </table>
  <?php endif; ?>
</body>
</html>