<?php
declare(strict_types=1);

require_once __DIR__ . '/../../../auth/guard.php';
require_once __DIR__ . '/../../../lib/Auditoria.php';
require_once __DIR__ . '/../../../lib/EmailEventos.php';
require_once dirname(__DIR__) . '/helpers.php';

guard_permissao('juridico', true);

/**
 * Envia o POST ao Apps Script e acompanha o redirecionamento final por GET.
 * O Google recebe o POST em /exec e responde com um redirecionamento para
 * googleusercontent.com. Reenviar POST ao endereço final provoca HTTP 405.
 */
function juridico_chamar_apps_script(string $url, array $payload): array
{
    $json = json_encode(
        $payload,
        JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_THROW_ON_ERROR
    );

    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST           => true,
        CURLOPT_POSTFIELDS     => $json,
        CURLOPT_HTTPHEADER     => [
            'Content-Type: application/json; charset=UTF-8',
            'Accept: application/json',
        ],
        CURLOPT_FOLLOWLOCATION => false,
        CURLOPT_HEADER         => true,
        CURLOPT_TIMEOUT        => 120,
        CURLOPT_CONNECTTIMEOUT => 20,
    ]);

    $raw = curl_exec($ch);
    $erro = curl_error($ch);
    $codigo = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
    $headerSize = (int) curl_getinfo($ch, CURLINFO_HEADER_SIZE);
    curl_close($ch);

    if ($raw === false || $erro !== '') {
        throw new RuntimeException('Falha de comunicação com o gerador: ' . $erro);
    }

    $cabecalhos = substr($raw, 0, $headerSize);
    $corpo = substr($raw, $headerSize);

    if (in_array($codigo, [301, 302, 303, 307, 308], true)) {
        if (!preg_match('/^Location:\s*(.+)$/mi', $cabecalhos, $match)) {
            throw new RuntimeException('O Google redirecionou a solicitação sem informar o destino.');
        }

        $destino = trim($match[1]);
        $ch = curl_init($destino);
        curl_setopt_array($ch, [
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_HTTPGET        => true,
            CURLOPT_HTTPHEADER     => ['Accept: application/json'],
            CURLOPT_FOLLOWLOCATION => true,
            CURLOPT_TIMEOUT        => 120,
            CURLOPT_CONNECTTIMEOUT => 20,
        ]);

        $corpo = curl_exec($ch);
        $erro = curl_error($ch);
        $codigo = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        curl_close($ch);

        if ($corpo === false || $erro !== '') {
            throw new RuntimeException('Falha ao receber o PDF gerado: ' . $erro);
        }
    }

    if ($codigo < 200 || $codigo >= 300) {
        throw new RuntimeException('O gerador respondeu com HTTP ' . $codigo . '.');
    }

    $dados = json_decode((string) $corpo, true);
    if (!is_array($dados)) {
        throw new RuntimeException('O gerador retornou uma resposta inválida.');
    }

    return $dados;
}

try {
    $empresaId = (int) ($_POST['empresa_id'] ?? 0);
    $numero = trim((string) ($_POST['numero_contrato'] ?? ''));
    $data = trim((string) ($_POST['data_contrato'] ?? ''));

    if ($empresaId <= 0 || $numero === '' || $data === '') {
        throw new RuntimeException('Informe o número e a data do contrato.');
    }

    $stmt = db_inscricao()->prepare(
        "SELECT * FROM adesoes WHERE id = :id AND supera_vinculo = 'nao' LIMIT 1"
    );
    $stmt->execute([':id' => $empresaId]);
    $a = $stmt->fetch();

    if (!$a) {
        throw new RuntimeException('Empresa externa não encontrada.');
    }

    $url = trim((string) config_get('google_apps_script.juridico_pdf_url', ''));
    if ($url === '') {
        throw new RuntimeException('Gerador do contrato jurídico ainda não foi configurado.');
    }

    $segredo = trim(
        (string) config_get(
            'google_apps_script.juridico_pdf_secret',
            ''
        )
    );

    if ($segredo === '') {
        throw new RuntimeException(
            'Segredo do gerador jurídico ainda não foi configurado.'
        );
    }


    $payload = [
        'tipo'                => 'contrato_juridico',
        'numero_contrato'     => $numero,
        'data_contrato'       => $data,
        'empresa'             => $a,
        'usuario_gerador'     => $usuario_logado['nome'],
        'data_hora_geracao'   => date('d/m/Y H:i'),
        'segredo'             => $segredo,
    ];

    $gas = juridico_chamar_apps_script($url, $payload);

    if (empty($gas['sucesso']) || empty($gas['pdf_base64'])) {
        throw new RuntimeException((string) ($gas['mensagem'] ?? 'Resposta inválida do gerador.'));
    }

    $pdf = base64_decode((string) $gas['pdf_base64'], true);
    if ($pdf === false || $pdf === '') {
        throw new RuntimeException('PDF inválido retornado pelo gerador.');
    }

    $dir = dirname(__DIR__, 3) . '/uploads/juridico';
    if (!is_dir($dir) && !mkdir($dir, 0755, true) && !is_dir($dir)) {
        throw new RuntimeException('Não foi possível criar a pasta de contratos.');
    }

    $safe = preg_replace('/[^A-Za-z0-9_-]+/', '_', $numero) ?: 'contrato';
    $nome = 'Contrato_' . $safe . '_' . $empresaId . '_' . date('Ymd_His') . '.pdf';
    $path = $dir . '/' . $nome;

    if (file_put_contents($path, $pdf, LOCK_EX) === false) {
        throw new RuntimeException('Não foi possível salvar o contrato.');
    }

    $public = BASE_URL . '/uploads/juridico/' . $nome;
    $pdo = db();
    $pdo->beginTransaction();

    $stmt = $pdo->prepare(
        'SELECT id, versao_atual FROM juridico_contratos WHERE empresa_id = :id FOR UPDATE'
    );
    $stmt->execute([':id' => $empresaId]);
    $atual = $stmt->fetch();
    $versao = (int) ($atual['versao_atual'] ?? 0) + 1;

    if ($atual) {
        $pdo->prepare(
            "UPDATE juridico_contratos
             SET numero_contrato = :numero,
                 data_contrato = :data,
                 data_geracao_pdf = NOW(),
                 arquivo_pdf = :arquivo,
                 versao_atual = :versao,
                 drive_file_id_atual = :drive_id,
                 drive_url_atual = :drive_url,
                 status = 'gerado',
                 atualizado_por = :usuario
             WHERE empresa_id = :empresa"
        )->execute([
            ':numero'    => $numero,
            ':data'      => $data,
            ':arquivo'   => $public,
            ':versao'    => $versao,
            ':drive_id'  => $gas['arquivo_drive_id'] ?? null,
            ':drive_url' => $gas['arquivo_drive_url'] ?? null,
            ':usuario'   => $usuario_logado['id'],
            ':empresa'   => $empresaId,
        ]);
        $contratoId = (int) $atual['id'];
    } else {
        $pdo->prepare(
            "INSERT INTO juridico_contratos
             (empresa_id, numero_contrato, data_contrato, data_geracao_pdf,
              arquivo_pdf, versao_atual, drive_file_id_atual, drive_url_atual,
              status, criado_por, atualizado_por)
             VALUES
             (:empresa, :numero, :data, NOW(), :arquivo, 1, :drive_id, :drive_url,
              'gerado', :usuario, :usuario)"
        )->execute([
            ':empresa'   => $empresaId,
            ':numero'    => $numero,
            ':data'      => $data,
            ':arquivo'   => $public,
            ':drive_id'  => $gas['arquivo_drive_id'] ?? null,
            ':drive_url' => $gas['arquivo_drive_url'] ?? null,
            ':usuario'   => $usuario_logado['id'],
        ]);
        $contratoId = (int) $pdo->lastInsertId();
    }

    $pdo->prepare(
        "INSERT INTO juridico_contratos_versoes
         (contrato_id, empresa_id, numero_versao, numero_contrato, data_contrato,
          template_documento_id, plano_codigo, plano_descricao,
          dados_documento_json, nome_arquivo_pdf, caminho_arquivo_local,
          drive_file_id, drive_url, hash_sha256, status, gerado_por)
         VALUES
         (:contrato, :empresa, :versao, :numero, :data,
          'juridico_google_apps_script', :plano, :plano,
          :dados, :nome, :caminho, :drive_id, :drive_url,
          :hash, 'gerado', :usuario)"
    )->execute([
        ':contrato'  => $contratoId,
        ':empresa'   => $empresaId,
        ':versao'    => $versao,
        ':numero'    => $numero,
        ':data'      => $data,
        ':plano'     => $a['plano'] ?? null,
        ':dados'     => json_encode($payload, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
        ':nome'      => $nome,
        ':caminho'   => $path,
        ':drive_id'  => $gas['arquivo_drive_id'] ?? null,
        ':drive_url' => $gas['arquivo_drive_url'] ?? null,
        ':hash'      => hash_file('sha256', $path),
        ':usuario'   => $usuario_logado['id'],
    ]);

    db_inscricao()->prepare(
        'UPDATE adesoes SET contrato_gerado = 1, data_geracao_contrato = NOW() WHERE id = :id'
    )->execute([':id' => $empresaId]);

    $pdo->commit();

    $anexos = [['path' => $path, 'name' => $nome]];
    foreach ([
        ['contrato_social_arquivo', 'Contrato_social.pdf'],
        ['documento_identificacao_arquivo', 'Documento_responsavel_legal.pdf'],
    ] as [$campo, $nomeAnexo]) {
        $documento = juridico_documento_path($a[$campo] ?? null);
        if ($documento) {
            $anexos[] = ['path' => $documento, 'name' => $nomeAnexo];
        }
    }

    $resultado = EmailEventos::disparar(
        'juridico_contrato_gerado',
        [
            'empresa'          => $a['nome_fantasia'],
            'numero_contrato'  => $numero,
            'data_contrato'    => date('d/m/Y', strtotime($data)),
            'usuario'          => $usuario_logado['nome'],
            'data_hora'        => date('d/m/Y H:i'),
            'dados_empresa'    => juridico_dados_texto($a),
            'link'             => BASE_URL . '/modulos/juridico/contrato.php?empresa_id=' . $empresaId,
        ],
        $anexos
    );

    Auditoria::registrar(
        (int) $usuario_logado['id'],
        'juridico_contrato_gerado',
        'juridico',
        "Gerou contrato {$numero} da empresa #{$empresaId}"
    );

    $mensagem = 'Contrato gerado e salvo com sucesso.';
    if (empty($resultado['enviados'])) {
        $mensagem .= ' Não houve envio porque nenhum template ou destinatário ativo foi encontrado.';
    } elseif (!empty($resultado['falhas'])) {
        $mensagem .= ' O contrato foi salvo, mas houve falha em uma comunicação.';
    } else {
        $mensagem .= ' O e-mail foi enviado ao grupo Jurídico.';
    }

    json_out(true, $mensagem);
} catch (Throwable $e) {
    if (isset($pdo) && $pdo instanceof PDO && $pdo->inTransaction()) {
        $pdo->rollBack();
    }

    error_log('Gerar contrato jurídico: ' . $e->getMessage());
    json_out(false, $e->getMessage());
}
