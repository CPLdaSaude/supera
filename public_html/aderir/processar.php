<?php
// ============================================================
//  ADERIR/PROCESSAR.PHP — Processamento do Formulário de Adesão
//  Caminho: public_html/aderir/processar.php
// ============================================================

header('Content-Type: application/json'); // Resposta sempre em JSON

require_once __DIR__ . '/../login/config.php';
require_once __DIR__ . '/../login/vendor/autoload.php';
require_once __DIR__ . '/../login/lib/EmailEventos.php';

// --- Funções de Validação de CPF e CNPJ (PHP) ---
function validarCPF($cpf) {
    $cpf = preg_replace('/\D/', '', $cpf);
    if (strlen($cpf) != 11) return false;
    if (preg_match('/^(\d)\1{10}$/', $cpf)) return false;

    for ($t = 9; $t < 11; $t++) {
        for ($d = 0, $c = 0; $c < $t; $c++) {
            $d += $cpf[$c] * (($t + 1) - $c);
        }
        $d = ((10 * $d) % 11) % 10;
        if ($cpf[$c] != $d) return false;
    }
    return true;
}

function validarCNPJ($cnpj) {
    $cnpj = preg_replace('/\D/', '', $cnpj);
    if (strlen($cnpj) != 14) return false;
    if (preg_match('/^(\d)\1{13}$/', $cnpj)) return false;

    $pesos1 = [5,4,3,2,9,8,7,6,5,4,3,2];
    $soma = 0;
    for ($i = 0; $i < 12; $i++) {
        $soma += $cnpj[$i] * $pesos1[$i];
    }
    $resto = $soma % 11;
    $dv1 = ($resto < 2) ? 0 : 11 - $resto;
    if ($cnpj[12] != $dv1) return false;

    $pesos2 = [6,5,4,3,2,9,8,7,6,5,4,3,2];
    $soma = 0;
    for ($i = 0; $i < 13; $i++) {
        $soma += $cnpj[$i] * $pesos2[$i];
    }
    $resto = $soma % 11;
    $dv2 = ($resto < 2) ? 0 : 11 - $resto;
    if ($cnpj[13] != $dv2) return false;

    return true;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(['success' => false, 'message' => 'Método não permitido.']);
    exit;
}

$errors = [];
$data = [];
$uploaded_files = [];

$upload_dir = __DIR__ . '/docs/';

// --- 1. Coleta e Sanitização de Dados ---
// NOTA: No PHP 8.1+, FILTER_SANITIZE_STRING está obsoleto. Usamos $_POST com trim().
$data['nome_fantasia'] = isset($_POST['nome_fantasia']) ? trim($_POST['nome_fantasia']) : '';

// CORREÇÃO CRÍTICA: Verificando se o checkbox foi realmente enviado e se tem o valor '1' ou 'on'
$data['sem_cnpj'] = (isset($_POST['sem_cnpj']) && ($_POST['sem_cnpj'] == '1' || $_POST['sem_cnpj'] === 'on' || $_POST['sem_cnpj'] === 'true'));

$data['cnpj'] = isset($_POST['cnpj']) ? trim($_POST['cnpj']) : '';
$data['endereco'] = isset($_POST['endereco']) ? trim($_POST['endereco']) : '';
$data['numero'] = isset($_POST['numero']) ? trim($_POST['numero']) : '';
$data['complemento'] = isset($_POST['complemento']) ? trim($_POST['complemento']) : '';
$data['bairro'] = isset($_POST['bairro']) ? trim($_POST['bairro']) : '';
$data['cidade'] = isset($_POST['cidade']) ? trim($_POST['cidade']) : '';
$data['estado'] = isset($_POST['estado']) ? trim($_POST['estado']) : '';
$data['cep'] = isset($_POST['cep']) ? trim($_POST['cep']) : '';

$data['rep_nome'] = isset($_POST['rep_nome']) ? trim($_POST['rep_nome']) : '';
$data['rep_estado_civil'] = isset($_POST['rep_estado_civil']) ? trim($_POST['rep_estado_civil']) : '';
$data['rep_cargo'] = isset($_POST['rep_cargo']) ? trim($_POST['rep_cargo']) : '';
$data['rep_rg'] = isset($_POST['rep_rg']) ? trim($_POST['rep_rg']) : '';
$data['rep_cpf'] = isset($_POST['rep_cpf']) ? trim($_POST['rep_cpf']) : '';
$data['rep_celular'] = isset($_POST['rep_celular']) ? trim($_POST['rep_celular']) : '';
$data['rep_email'] = filter_input(INPUT_POST, 'rep_email', FILTER_SANITIZE_EMAIL);

$data['adm_nome'] = isset($_POST['adm_nome']) ? trim($_POST['adm_nome']) : '';
$data['adm_celular'] = isset($_POST['adm_celular']) ? trim($_POST['adm_celular']) : '';
$data['adm_email'] = filter_input(INPUT_POST, 'adm_email', FILTER_SANITIZE_EMAIL);
$data['adm_mesmo_rep'] = !empty($_POST['adm_mesmo_rep']);

$data['fin_nome'] = isset($_POST['fin_nome']) ? trim($_POST['fin_nome']) : '';
$data['fin_celular'] = isset($_POST['fin_celular']) ? trim($_POST['fin_celular']) : '';
$data['fin_email'] = filter_input(INPUT_POST, 'fin_email', FILTER_SANITIZE_EMAIL);
$data['fin_mesmo_rep'] = !empty($_POST['fin_mesmo_rep']);
$data['fin_mesmo_adm'] = !empty($_POST['fin_mesmo_adm']);

$data['supera_vinculo'] = isset($_POST['supera_vinculo']) ? trim($_POST['supera_vinculo']) : '';
$data['plano'] = isset($_POST['plano']) ? trim($_POST['plano']) : '';

// --- 2. Validação de Dados (Server-side) ---
if (empty($data['nome_fantasia'])) $errors['nome_fantasia'] = 'Nome fantasia é obrigatório.';

// Se NÃO marcou "sem_cnpj", o CNPJ é obrigatório e deve ser válido
if (!$data['sem_cnpj']) {
    if (empty($data['cnpj']) || !validarCNPJ(str_replace(['.', '/', '-'], '', $data['cnpj']))) {
        $errors['cnpj'] = 'CNPJ inválido ou obrigatório.';
    }
} else {
    // Se marcou "sem_cnpj", limpa o campo CNPJ para garantir que não será salvo nada
    $data['cnpj'] = '';
}

if (empty($data['endereco'])) $errors['endereco'] = 'Endereço é obrigatório.';
if (empty($data['numero'])) $errors['numero'] = 'Número é obrigatório.';
if (empty($data['bairro'])) $errors['bairro'] = 'Bairro é obrigatório.';
if (empty($data['cidade'])) $errors['cidade'] = 'Cidade é obrigatória.';
if (empty($data['estado']) || strlen($data['estado']) !== 2) $errors['estado'] = 'Estado é obrigatório (2 letras).';
if (empty($data['cep']) || strlen(str_replace('-', '', $data['cep'])) !== 8) $errors['cep'] = 'CEP inválido ou obrigatório.';

if (empty($data['rep_nome'])) $errors['rep_nome'] = 'Nome do representante legal é obrigatório.';
if (empty($data['rep_estado_civil'])) $errors['rep_estado_civil'] = 'Estado civil é obrigatório.';
if (empty($data['rep_cargo'])) $errors['rep_cargo'] = 'Cargo é obrigatório.';
if (empty($data['rep_rg'])) $errors['rep_rg'] = 'RG é obrigatório.';
if (empty($data['rep_cpf']) || !validarCPF(str_replace(['.', '-'], '', $data['rep_cpf']))) {
    $errors['rep_cpf'] = 'CPF inválido ou obrigatório.';
}
if (empty($data['rep_celular']) || strlen(preg_replace('/\D/', '', $data['rep_celular'])) < 10) $errors['rep_celular'] = 'Celular do representante legal é obrigatório.';
if (empty($data['rep_email']) || !filter_var($data['rep_email'], FILTER_VALIDATE_EMAIL)) $errors['rep_email'] = 'E-mail do representante legal é obrigatório ou inválido.';

// Contatos (mesmo que representante, etc.)
if ($data['adm_mesmo_rep']) {
    $data['adm_nome'] = $data['rep_nome'];
    $data['adm_celular'] = $data['rep_celular'];
    $data['adm_email'] = $data['rep_email'];
} else {
    if (empty($data['adm_nome'])) $errors['adm_nome'] = 'Nome do contato administrativo é obrigatório.';
    if (empty($data['adm_celular']) || strlen(preg_replace('/\D/', '', $data['adm_celular'])) < 10) $errors['adm_celular'] = 'Celular do contato administrativo é obrigatório.';
    if (empty($data['adm_email']) || !filter_var($data['adm_email'], FILTER_VALIDATE_EMAIL)) $errors['adm_email'] = 'E-mail do contato administrativo é obrigatório ou inválido.';
}

if ($data['fin_mesmo_rep']) {
    $data['fin_nome'] = $data['rep_nome'];
    $data['fin_celular'] = $data['rep_celular'];
    $data['fin_email'] = $data['rep_email'];
} elseif ($data['fin_mesmo_adm']) {
    $data['fin_nome'] = $data['adm_nome'];
    $data['fin_celular'] = $data['adm_celular'];
    $data['fin_email'] = $data['adm_email'];
} else {
    if (empty($data['fin_nome'])) $errors['fin_nome'] = 'Nome do contato financeiro é obrigatório.';
    if (empty($data['fin_celular']) || strlen(preg_replace('/\D/', '', $data['fin_celular'])) < 10) $errors['fin_celular'] = 'Celular do contato financeiro é obrigatório.';
    if (empty($data['fin_email']) || !filter_var($data['fin_email'], FILTER_VALIDATE_EMAIL)) $errors['fin_email'] = 'E-mail do contato financeiro é obrigatório ou inválido.';
}

// Vínculo e Plano
if (empty($data['supera_vinculo'])) $errors['supera_vinculo'] = 'Selecione o vínculo com o Supera Parque.';
$isSemVinculo = (strtolower($data['supera_vinculo']) === 'nao');
if ($isSemVinculo && empty($data['plano'])) {
    $errors['plano'] = 'Selecione um plano de membership.';
}

// --- 3. Upload de Arquivos ---
if ($isSemVinculo) {
    // Contrato Social
    if (empty($_FILES['contrato_social_arquivo']['name'])) {
        $errors['contrato_social_arquivo'] = 'Contrato Social é obrigatório.';
    } else {
        $file = $_FILES['contrato_social_arquivo'];
        if ($file['error'] === UPLOAD_ERR_OK && $file['type'] === 'application/pdf') {
            $filename = uniqid('contrato_') . '.pdf';
            if (move_uploaded_file($file['tmp_name'], $upload_dir . $filename)) {
                $uploaded_files['contrato_social_arquivo'] = $filename;
            } else {
                $errors['contrato_social_arquivo'] = 'Falha ao salvar Contrato Social.';
            }
        } else {
            $errors['contrato_social_arquivo'] = 'Arquivo inválido (deve ser PDF).';
        }
    }

    // Documento Identificação
    if (empty($_FILES['documento_identificacao_arquivo']['name'])) {
        $errors['documento_identificacao_arquivo'] = 'Documento de Identificação é obrigatório.';
    } else {
        $file = $_FILES['documento_identificacao_arquivo'];
        if ($file['error'] === UPLOAD_ERR_OK && $file['type'] === 'application/pdf') {
            $filename = uniqid('doc_rep_') . '.pdf';
            if (move_uploaded_file($file['tmp_name'], $upload_dir . $filename)) {
                $uploaded_files['documento_identificacao_arquivo'] = $filename;
            } else {
                $errors['documento_identificacao_arquivo'] = 'Falha ao salvar Documento.';
            }
        } else {
            $errors['documento_identificacao_arquivo'] = 'Arquivo inválido (deve ser PDF).';
        }
    }
} else {
    $uploaded_files['contrato_social_arquivo'] = null;
    $uploaded_files['documento_identificacao_arquivo'] = null;
    $data['plano'] = '';
}

if (!empty($errors)) {
    foreach ($uploaded_files as $f) { if ($f && file_exists($upload_dir . $f)) unlink($upload_dir . $f); }
    echo json_encode(['success' => false, 'message' => 'Corrija os erros.', 'errors' => $errors]);
    exit;
}

// --- 4. Inserção no Banco de Dados ---
try {
    $pdo = db_inscricao();
    $stmt = $pdo->prepare("
        INSERT INTO adesoes (
    nome_fantasia, sem_cnpj, cnpj, razao_social, endereco, numero, complemento, bairro, cidade, estado, cep,
    rep_nome, rep_estado_civil, rep_cargo, rep_rg, rep_cpf, rep_celular, rep_email,
    adm_nome, adm_celular, adm_email,
    fin_nome, fin_celular, fin_email,
    supera_vinculo, plano,
    contrato_social_arquivo, documento_identificacao_arquivo,
    val_vinculo_supera, val_cnpj, val_area_saude,
    criado_em
        ) VALUES (
    :nome_fantasia, :sem_cnpj, :cnpj, :razao_social, :endereco, :numero, :complemento, :bairro, :cidade, :estado, :cep,
    :rep_nome, :rep_estado_civil, :rep_cargo, :rep_rg, :rep_cpf, :rep_celular, :rep_email, 
    :adm_nome, :adm_celular, :adm_email,
    :fin_nome, :fin_celular, :fin_email,
    :supera_vinculo, :plano,
    :contrato_social_arquivo, :documento_identificacao_arquivo,
    :val_vinculo_supera, :val_cnpj, :val_area_saude,
    NOW()
)
    ");

$stmt->execute([
        ':nome_fantasia' => $data['nome_fantasia'],
        ':sem_cnpj' => $data['sem_cnpj'] ? 1 : 0,
        ':cnpj' => $data['sem_cnpj'] ? null : preg_replace('/\D/', '', $data['cnpj']),
        ':razao_social' => null,
        ':endereco' => $data['endereco'],
        ':numero' => $data['numero'],
        ':complemento' => $data['complemento'],
        ':bairro' => $data['bairro'],
        ':cidade' => $data['cidade'],
        ':estado' => $data['estado'],
        ':cep' => preg_replace('/\D/', '', $data['cep']),
        ':rep_nome' => $data['rep_nome'],
        ':rep_estado_civil' => $data['rep_estado_civil'],
        ':rep_cargo' => $data['rep_cargo'],
        ':rep_rg' => $data['rep_rg'],
        ':rep_cpf' => preg_replace('/\D/', '', $data['rep_cpf']),
        ':rep_celular' => preg_replace('/\D/', '', $data['rep_celular']),
        ':rep_email' => $data['rep_email'],
        ':adm_nome' => $data['adm_nome'],
        ':adm_celular' => preg_replace('/\D/', '', $data['adm_celular']),
        ':adm_email' => $data['adm_email'],
        ':fin_nome' => $data['fin_nome'],
        ':fin_celular' => preg_replace('/\D/', '', $data['fin_celular']),
        ':fin_email' => $data['fin_email'],
        ':supera_vinculo' => $data['supera_vinculo'],
        ':plano' => $data['plano'],
        ':contrato_social_arquivo' => $uploaded_files['contrato_social_arquivo'],
        ':documento_identificacao_arquivo' => $uploaded_files['documento_identificacao_arquivo'],
        ':val_vinculo_supera' => 0,
        ':val_cnpj' => 0,
        ':val_area_saude' => 0
    ]);


    $last_id = $pdo->lastInsertId();

} catch (PDOException $e) {
    error_log("Erro DB: " . $e->getMessage());
    echo json_encode(['success' => false, 'message' => 'Erro interno.']);
    exit;
}

// --- 5. E-mails ---
try {
        $dadosEvento = [
            'empresa' => (string)$data['nome_fantasia'],
            'razao_social' => (string)($data['razao_social'] ?? ''),
            'cnpj' => (string)($data['cnpj'] ?? ''),
            'representante' => (string)$data['rep_nome'],
            'email_representante' => (string)$data['rep_email'],
            'id' => (string)$last_id,
            'data_hora' => date('d/m/Y H:i'),
            'link' => BASE_URL . '/admin/master_cadastro_editar.php?id=' . $last_id,
            'nome' => (string)$data['rep_nome'],
            'link_regimento' => HOME_URL . '/regimento',
        ];

        EmailEventos::disparar('inscricao_admin', $dadosEvento);

        $eventoRepresentante = (($data['supera_vinculo'] ?? '') === 'sim')
            ? 'inscricao_representante_supera'
            : 'inscricao_representante_externa';

        EmailEventos::disparar(
            $eventoRepresentante,
            $dadosEvento,
            [],
            [
                'destinatarios' => [[
                    'email' => (string)$data['rep_email'],
                    'nome' => (string)$data['rep_nome'],
                ]],
            ]
        );
    } catch (Throwable $e) {
        error_log('Erro ao disparar eventos da adesão: ' . $e->getMessage());
    }

echo json_encode([
    'success' => true,
    'redirect' => HOME_URL . '/aderir/success.php'
]);

exit;
