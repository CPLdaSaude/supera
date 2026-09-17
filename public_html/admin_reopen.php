<?php
require_once __DIR__ . '/../app/auth.php';
require_once __DIR__ . '/../app/company_repo.php';

$u = require_role('admin');

$companyId = (int)($_POST['company_id'] ?? 0);
$reason = trim($_POST['reason'] ?? '');

if ($companyId <= 0) exit('company_id inválido.');

reopen_company_form_by_admin($companyId, $u['id'], $reason ?: null);

header('Location: admin_company_edit.php?reopened=1&company_id=' . $companyId);
exit;