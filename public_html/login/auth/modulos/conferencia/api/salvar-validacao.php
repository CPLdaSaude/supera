<?php
// ============================================================
//  API/SALVAR-VALIDACAO.PHP — Salvar validações da conferência
//  Caminho: public_html/login/modulos/conferencia/api/salvar-validacao.php
// ============================================================
// ALTERAÇÕES:
// - Linha 44: Corrigido supera_vinculo de 1 para 'sim' (string)
// - Linha 72-74: Validação de valor agora aceita 0, 1 e 2 (em vez de apenas 0 e 1)
// ============================================================

require_once __DIR__ . '/../../../auth/guard.php';
require_once __DIR__ . '/../../../lib/Auditoria.php';

header('Content-Type: application/json; charset=utf-8');

try {
    $adesao_id = (int)($_POST['adesao_id'] ?? 0);
    $campo = $_POST['campo'] ?? '';
    $valor = $_POST['valor'] ?? -1;
    $acao = $_POST['acao'] ?? '';

    if (!$adesao_id) {
        throw new Exception('ID da adesão inválido');
    }

    // CORRIGIDO: Verificação de supera_vinculo agora usa 'sim' (string, não número)
    $stmt = db_inscricao()->prepare("SELECT id FROM adesoes WHERE id = :id AND supera_vinculo = 'sim'");
    $stmt->execute([':id' => $adesao_id]);
    if (!$stmt->fetch()) {
        throw new Exception('Adesão não encontrada');
    }

    // Revisar tudo
    if ($acao === 'revisar_tudo') {
        $sql = "UPDATE adesoes SET val_vinculo_supera = NULL, val_cnpj = NULL, val_area_saude = NULL, motivo_rejeicao = NULL WHERE id = :id";
        $stmt = db_inscricao()->prepare($sql);
        $stmt->execute([':id' => $adesao_id]);
        
        Auditoria::registrar($_SESSION['usuario_id'], 'revisao_conferencia', 'conferencia_supera',
            "Revisou todas as validações para adesão #$adesao_id");
        
        echo json_encode(['ok' => true, 'msg' => 'Validações resetadas']);
        return;
    }

    // Salvar validação individual
    if (!in_array($campo, ['val_vinculo_supera', 'val_cnpj', 'val_area_saude'])) {
        throw new Exception('Campo inválido');
    }

    if ($valor === 'null' || $valor === null) {
        $valor = null;
    } else {
        $valor = (int)$valor;
        // CORRIGIDO: Agora aceita 0, 1 e 2 (em vez de apenas 0 e 1)
        if ($valor !== 0 && $valor !== 1 && $valor !== 2) {
            throw new Exception('Valor deve ser 0, 1 ou 2');
        }
    }

    // Atualiza o campo
    $sql = "UPDATE adesoes SET $campo = :valor WHERE id = :id";
    $stmt = db_inscricao()->prepare($sql);
    $stmt->execute([':valor' => $valor, ':id' => $adesao_id]);

    // Registra na auditoria
    Auditoria::registrar($_SESSION['usuario_id'], 'validacao_conferencia', 'conferencia_supera',
        "Validação $campo = $valor para adesão #$adesao_id");

    echo json_encode(['ok' => true, 'msg' => 'Validação salva com sucesso']);

} catch (Exception $e) {
    http_response_code(400);
    echo json_encode(['ok' => false, 'msg' => $e->getMessage()]);
}
