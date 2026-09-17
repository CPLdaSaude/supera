<?php
// ============================================================
// PROCESSAR-CONFIRMACAO.PHP
// Caminho:
// public_html/login/modulos/conferencia/api/processar-confirmacao.php
//
// Mantém o mecanismo atual de PDF e centraliza somente o e-mail.
// ============================================================

declare(strict_types=1);

require_once __DIR__ . '/../../../config.php';
iniciar_sessao();

header('Content-Type: application/json; charset=utf-8');

require_once __DIR__ . '/../../../vendor/autoload.php';
require_once __DIR__ . '/../../../lib/EmailEventos.php';

$id = filter_input(INPUT_POST, 'adesao_id', FILTER_VALIDATE_INT) ?: 0;

if ($id <= 0) {
    json_out(false, 'ID inválido.');
}

function formatarCPF(string $valor): string
{
    $valor = preg_replace('/\D/', '', $valor) ?? '';

    return strlen($valor) === 11
        ? preg_replace('/(\d{3})(\d{3})(\d{3})(\d{2})/', '$1.$2.$3-$4', $valor)
        : $valor;
}

function formatarCNPJ(string $valor): string
{
    $valor = preg_replace('/\D/', '', $valor) ?? '';

    return strlen($valor) === 14
        ? preg_replace('/(\d{2})(\d{3})(\d{3})(\d{4})(\d{2})/', '$1.$2.$3/$4-$5', $valor)
        : $valor;
}

function formatarCelular(string $valor): string
{
    $valor = preg_replace('/\D/', '', $valor) ?? '';

    if (strlen($valor) === 11) {
        return preg_replace('/(\d{2})(\d{5})(\d{4})/', '($1) $2-$3', $valor);
    }

    if (strlen($valor) === 10) {
        return preg_replace('/(\d{2})(\d{4})(\d{4})/', '($1) $2-$3', $valor);
    }

    return $valor;
}

function dataExtenso(?DateTimeInterface $data = null): string
{
    $data ??= new DateTimeImmutable();

    $meses = [
        1 => 'janeiro',
        2 => 'fevereiro',
        3 => 'março',
        4 => 'abril',
        5 => 'maio',
        6 => 'junho',
        7 => 'julho',
        8 => 'agosto',
        9 => 'setembro',
        10 => 'outubro',
        11 => 'novembro',
        12 => 'dezembro',
    ];

    return sprintf(
        '%d de %s de %d',
        (int) $data->format('j'),
        $meses[(int) $data->format('n')],
        (int) $data->format('Y')
    );
}

try {
    $stmt = db_inscricao()->prepare('SELECT * FROM adesoes WHERE id = :id LIMIT 1');
    $stmt->execute([':id' => $id]);
    $adesao = $stmt->fetch();

    if (!$adesao) {
        throw new RuntimeException('Adesão não encontrada.');
    }

    $razaoSocial = trim((string) ($adesao['razao_social'] ?? ''));
    if ($razaoSocial === '') {
        $razaoSocial = (string) ($adesao['nome_fantasia'] ?? '');
    }

    $payload = [
        'nome_fantasia' => (string) ($adesao['nome_fantasia'] ?? ''),
        'variaveis' => [
            'adm_celular'      => formatarCelular((string) ($adesao['adm_celular'] ?? '')),
            'adm_email'        => (string) ($adesao['adm_email'] ?? ''),
            'adm_nome'         => (string) ($adesao['adm_nome'] ?? ''),
            'bairro'           => (string) ($adesao['bairro'] ?? ''),
            'cep'              => (string) ($adesao['cep'] ?? ''),
            'cidade'           => (string) ($adesao['cidade'] ?? ''),
            'cnpj'             => formatarCNPJ((string) ($adesao['cnpj'] ?? '')),
            'complemento'      => (string) ($adesao['complemento'] ?? ''),
            'endereco'         => (string) ($adesao['endereco'] ?? ''),
            'estado'           => (string) ($adesao['estado'] ?? ''),
            'fin_celular'      => formatarCelular((string) ($adesao['fin_celular'] ?? '')),
            'fin_email'        => (string) ($adesao['fin_email'] ?? ''),
            'fin_nome'         => (string) ($adesao['fin_nome'] ?? ''),
            'numero'           => (string) ($adesao['numero'] ?? ''),
            'razao_social'     => $razaoSocial,
            'rep_cargo'        => (string) ($adesao['rep_cargo'] ?? ''),
            'rep_celular'      => formatarCelular((string) ($adesao['rep_celular'] ?? '')),
            'rep_cpf'          => formatarCPF((string) ($adesao['rep_cpf'] ?? '')),
            'rep_email'        => (string) ($adesao['rep_email'] ?? ''),
            'rep_estado_civil' => (string) ($adesao['rep_estado_civil'] ?? ''),
            'rep_nome'         => (string) ($adesao['rep_nome'] ?? ''),
            'rep_rg'           => (string) ($adesao['rep_rg'] ?? ''),
            'datadehoje'       => dataExtenso(),
        ],
    ];

    $gasUrl = trim((string) config_get('google_apps_script.conferencia_pdf_url', ''));

    if ($gasUrl === '') {
        throw new RuntimeException('Gerador de PDF da Conferência não configurado.');
    }

    $ch = curl_init($gasUrl);

    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST           => true,
        CURLOPT_POSTFIELDS     => json_encode(
            $payload,
            JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES
        ),
        CURLOPT_HTTPHEADER     => ['Content-Type: application/json'],
        CURLOPT_FOLLOWLOCATION => true,
        CURLOPT_TIMEOUT        => 60,
    ]);

    $respostaGas = curl_exec($ch);
    $erroCurl    = curl_error($ch);
    $httpCode    = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);

    curl_close($ch);

    if ($erroCurl !== '') {
        throw new RuntimeException('Erro de comunicação com o gerador de PDF.');
    }

    if ($httpCode < 200 || $httpCode >= 300) {
        throw new RuntimeException('O gerador de PDF respondeu com erro.');
    }

    $gas = json_decode((string) $respostaGas, true);

    if (!is_array($gas) || empty($gas['sucesso']) || empty($gas['pdf_base64'])) {
        throw new RuntimeException(
            'Erro no gerador de PDF: ' . ($gas['mensagem'] ?? 'resposta inválida')
        );
    }

    $pdf = base64_decode((string) $gas['pdf_base64'], true);

    if ($pdf === false || $pdf === '') {
        throw new RuntimeException('O PDF retornado é inválido.');
    }

    $nomeSeguro = preg_replace(
        '/[^a-zA-Z0-9_-]+/',
        '_',
        (string) ($adesao['nome_fantasia'] ?? 'empresa')
    );

    $nomeArquivo = sprintf(
        'Termo_%s_%s.pdf',
        trim((string) $nomeSeguro, '_'),
        date('Ymd_His')
    );

    $pasta = '/home/u345492777/domains/polodasauderp.com.br/public_html/aderir/termo_adesao_gerado';
    $arquivoCompleto = $pasta . '/' . $nomeArquivo;

    if (!is_dir($pasta) || !is_writable($pasta)) {
        throw new RuntimeException('Pasta de termos indisponível para gravação.');
    }

    if (file_put_contents($arquivoCompleto, $pdf, LOCK_EX) === false) {
        throw new RuntimeException('Erro ao salvar o PDF.');
    }

    try {
        $stmt = db_inscricao()->prepare(
            'UPDATE adesoes SET arquivo_termo = :arquivo WHERE id = :id'
        );
        $stmt->execute([
            ':arquivo' => $nomeArquivo,
            ':id'      => $id,
        ]);

        EmailEventos::disparar(
            'supera_termo_gerado_representante',
            [
                'nome' => (string)($adesao['rep_nome'] ?? ''),
                'empresa' => (string)($adesao['nome_fantasia'] ?? ''),
                'data_hora' => date('d/m/Y H:i'),
            ],
            [['path' => $arquivoCompleto, 'name' => 'Termo_de_Adesao.pdf']],
            [
                'destinatarios' => [[
                    'email' => (string)($adesao['rep_email'] ?? ''),
                    'nome' => (string)($adesao['rep_nome'] ?? ''),
                ]],
            ]
        );

        EmailEventos::disparar(
            'supera_conferencia_aprovada',
            [
                'empresa' => (string)($adesao['nome_fantasia'] ?? ''),
                'cnpj' => (string)($adesao['cnpj'] ?? ''),
                'usuario' => (string)($usuario_logado['nome'] ?? 'Sistema'),
                'data_hora' => date('d/m/Y H:i'),
                'link' => BASE_URL . '/admin/master_cadastro_editar.php?id=' . $id,
            ]
        );
    } catch (Throwable $e) {
        @unlink($arquivoCompleto);
        throw $e;
    }

    json_out(true, 'Termo gerado e enviado com sucesso.');
} catch (Throwable $e) {
    error_log(
        sprintf(
            'Falha em processar-confirmacao.php para adesão %d: %s',
            $id,
            $e->getMessage()
        )
    );

    json_out(false, 'Não foi possível gerar e enviar o termo.');
}
