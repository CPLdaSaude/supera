<?php
// ============================================================
//  API/COMUNICAR-IRREGULARIDADE.PHP — Comunicar irregularidade
//  Caminho: public_html/login/modulos/conferencia/api/comunicar-irregularidade.php
// ============================================================

require_once __DIR__ . '/../../../auth/guard.php';
require_once __DIR__ . '/../../../lib/Auditoria.php';
require_once __DIR__ . '/../../../config.php';
require_once __DIR__ . '/../../../lib/EmailEventos.php';

header('Content-Type: application/json; charset=utf-8');

try {
    $adesao_id = (int)($_POST['adesao_id'] ?? 0);
    $motivo = $_POST['motivo'] ?? '';

    if (!$adesao_id || !$motivo) {
        throw new Exception('Parâmetros inválidos');
    }

    // Busca a adesão
    $stmt = db_inscricao()->prepare("SELECT * FROM adesoes WHERE id = :id AND supera_vinculo = 'sim'");
    $stmt->execute([':id' => $adesao_id]);
    $adesao = $stmt->fetch();

    if (!$adesao) {
        throw new Exception('Adesão não encontrada');
    }

    // Atualiza o motivo de rejeição
    $sql = "UPDATE adesoes SET motivo_rejeicao = :motivo WHERE id = :id";
    $stmt = db_inscricao()->prepare($sql);
    $stmt->execute([':motivo' => $motivo, ':id' => $adesao_id]);

    // Dispara o evento centralizado.
    EmailEventos::disparar(
        'supera_conferencia_irregular',
        [
            'empresa' => (string)$adesao['nome_fantasia'],
            'cnpj' => (string)$adesao['cnpj'],
            'motivo' => (string)$motivo,
            'usuario' => (string)$usuario_logado['nome'],
            'data_hora' => date('d/m/Y H:i'),
            'link' => BASE_URL . '/admin/master_cadastro_editar.php?id=' . $adesao_id,
        ]
    );

    // Registra na auditoria
    Auditoria::registrar($_SESSION['usuario_id'], 'irregularidade_conferencia', 'conferencia_supera',
        "Comunicou irregularidade para adesão #$adesao_id: $motivo");

    echo json_encode(['ok' => true, 'msg' => 'Irregularidade comunicada com sucesso']);

} catch (Exception $e) {
    http_response_code(400);
    echo json_encode(['ok' => false, 'msg' => $e->getMessage()]);
}
