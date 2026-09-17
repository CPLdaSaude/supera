<?php
require_once __DIR__ . '/../app/auth.php';
require_once __DIR__ . '/../app/company_repo.php';

$u = require_role('company');
$companyId = find_company_id_by_user($u['id']);
if (!$companyId) exit('Empresa não vinculada.');

$status = get_form_status($companyId);
if ($status === 'submitted_locked') {
    header('Location: company_form.php');
    exit;
}

submit_company_form($companyId);
header('Location: company_form.php?submitted=1');
exit;