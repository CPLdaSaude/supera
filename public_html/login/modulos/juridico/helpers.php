<?php
declare(strict_types=1);

function juridico_documento_path(?string $arquivo): ?string
{
    $arquivo = trim((string)$arquivo);
    if ($arquivo === '') return null;
    $nome = basename($arquivo);
    $path = dirname(__DIR__, 3) . '/aderir/docs/' . $nome;
    return is_file($path) ? $path : null;
}

function juridico_documento_url(int $empresaId, string $tipo, bool $download = false): string
{
    return BASE_URL . '/modulos/juridico/documento.php?' . http_build_query([
        'empresa_id' => $empresaId,
        'tipo' => $tipo,
        'download' => $download ? 1 : 0,
    ]);
}

function juridico_dados_texto(array $a): string
{
    $campos = [
        'Nome fantasia' => 'nome_fantasia', 'Razão social' => 'razao_social', 'CNPJ' => 'cnpj',
        'Endereço' => 'endereco', 'Número' => 'numero', 'Complemento' => 'complemento',
        'Bairro' => 'bairro', 'Cidade' => 'cidade', 'Estado' => 'estado', 'CEP' => 'cep',
        'Representante legal' => 'rep_nome', 'Estado civil' => 'rep_estado_civil',
        'Cargo' => 'rep_cargo', 'RG' => 'rep_rg', 'CPF' => 'rep_cpf',
        'Celular do representante' => 'rep_celular', 'E-mail do representante' => 'rep_email',
        'Contato administrativo' => 'adm_nome', 'E-mail administrativo' => 'adm_email',
        'Celular administrativo' => 'adm_celular', 'Contato financeiro' => 'fin_nome',
        'E-mail financeiro' => 'fin_email', 'Celular financeiro' => 'fin_celular',
        'Plano' => 'plano', 'Data da inscrição' => 'criado_em',
    ];
    $linhas = [];
    foreach ($campos as $rotulo => $campo) {
        $valor = trim((string)($a[$campo] ?? ''));
        $linhas[] = $rotulo . ': ' . ($valor !== '' ? $valor : '—');
    }
    return implode("\n", $linhas);
}
