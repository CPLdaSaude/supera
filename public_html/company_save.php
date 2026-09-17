<?php
require_once __DIR__ . '/../app/auth.php';
require_once __DIR__ . '/../app/company_repo.php';

$u = require_role('company');
$companyId = find_company_id_by_user($u['id']);
if (!$companyId) exit('Empresa não vinculada.');

if (get_form_status($companyId) === 'submitted_locked') {
    http_response_code(423);
    exit('Formulário bloqueado pelo envio final.');
}

save_company_draft($companyId, $_POST);
header('Location: company_form.php?saved=1');
exit;