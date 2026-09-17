<?php
ob_clean();
header('Content-Type: application/json; charset=utf-8');

$resultado = [];

// Teste 1: Autoload
$resultado['teste_1_autoload'] = file_exists('./vendor/autoload.php') ? 'OK' : 'FALHOU';

// Teste 2: Carregar autoload
try {
    require_once './vendor/autoload.php';
    $resultado['teste_2_carregar_autoload'] = 'OK';
} catch (Exception $e) {
    $resultado['teste_2_carregar_autoload'] = 'FALHOU: ' . $e->getMessage();
}

// Teste 3: Verificar TCPDF
$resultado['teste_3_tcpdf_existe'] = class_exists('TCPDF') ? 'OK' : 'NÃO ENCONTRADA';

// Teste 4: Verificar GoogleDocsTermoAdesao
$resultado['teste_4_googledocs_existe'] = file_exists('./login/lib/GoogleDocsTermoAdesao.php') ? 'OK' : 'NÃO ENCONTRADA';

// Teste 5: Carregar GoogleDocsTermoAdesao
try {
    require_once './login/lib/GoogleDocsTermoAdesao.php';
    $resultado['teste_5_carregar_googledocs'] = 'OK';
} catch (Exception $e) {
    $resultado['teste_5_carregar_googledocs'] = 'FALHOU: ' . $e->getMessage();
}

// Teste 6: Verificar GeradorPDFTermoAdesao
$resultado['teste_6_gerador_existe'] = file_exists('./login/lib/GeradorPDFTermoAdesao.php') ? 'OK' : 'NÃO ENCONTRADA';

// Teste 7: Carregar GeradorPDFTermoAdesao
try {
    require_once './login/lib/GeradorPDFTermoAdesao.php';
    $resultado['teste_7_carregar_gerador'] = 'OK';
} catch (Exception $e) {
    $resultado['teste_7_carregar_gerador'] = 'FALHOU: ' . $e->getMessage();
}

// Teste 8: Verificar credenciais Google
$resultado['teste_8_credenciais_google'] = file_exists('./login/config/google-docs-credentials.json') ? 'OK' : 'NÃO ENCONTRADA';

// Teste 9: Verificar PHPMailer
$resultado['teste_9_phpmailer_existe'] = class_exists('PHPMailer\PHPMailer\PHPMailer') ? 'OK' : 'NÃO ENCONTRADA';

echo json_encode($resultado, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
