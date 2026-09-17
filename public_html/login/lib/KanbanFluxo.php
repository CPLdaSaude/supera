<?php

declare(strict_types=1);

final class KanbanFluxo
{
    public const COLUNAS = [
        'pendencia'          => 'Pendência',
        'validacao'          => 'Em validação',
        'conferencia_supera' => 'Em conferência SUPERA',
        'juridico'           => 'No Jurídico',
        'assinatura'         => 'Em assinatura',
        'concluido'          => 'Concluído',
    ];

    public static function determinarColuna(array $empresa, ?array $contrato = null): string
    {
        $supera = strtolower(trim((string) ($empresa['supera_vinculo'] ?? '')));
        $motivo = trim((string) ($empresa['motivo_rejeicao'] ?? ''));

        $cnpjIrregular = (int) ($empresa['val_cnpj'] ?? 0) === 2;
        $superaIrregular = in_array($supera, ['sim'], true)
            && (
                (int) ($empresa['val_vinculo_supera'] ?? 0) === 2
                || (int) ($empresa['val_area_saude'] ?? 0) === 2
            );

        if ($motivo !== '' || $cnpjIrregular || $superaIrregular) {
            return 'pendencia';
        }

        if ((int) ($empresa['filiacao_concluida'] ?? 0) === 1) {
            return 'concluido';
        }

        $termoGerado = trim((string) ($empresa['arquivo_termo'] ?? '')) !== '';
        $contratoGerado = (int) ($empresa['contrato_gerado'] ?? 0) === 1
            || !empty($contrato['data_geracao_pdf'])
            || in_array(
                (string) ($contrato['status'] ?? ''),
                ['gerado', 'enviado', 'enviado_solar', 'assinado', 'concluido'],
                true
            );

        if (($supera === 'sim' && $termoGerado)
            || (in_array($supera, ['nao', 'não'], true) && $contratoGerado)) {
            return 'assinatura';
        }

        $dadosConferidos = (int) ($empresa['dados_conferidos'] ?? 0) === 1
            || !empty($empresa['data_conferencia']);

        if ($dadosConferidos && $supera === 'sim') {
            return 'conferencia_supera';
        }

        if ($dadosConferidos && in_array($supera, ['nao', 'não'], true)) {
            return 'juridico';
        }

        return 'validacao';
    }

    public static function sincronizar(
        int $empresaId,
        string $novaColuna,
        ?int $usuarioId = null,
        string $origem = 'kanban'
    ): array {
        if (!array_key_exists($novaColuna, self::COLUNAS)) {
            throw new InvalidArgumentException('Coluna inválida.');
        }

        $pdo = db();
        $stmt = $pdo->prepare(
            'SELECT id, coluna_nova, movimentado_em
             FROM kanban_movimentacoes
             WHERE empresa_id = :empresa
             ORDER BY id DESC
             LIMIT 1'
        );
        $stmt->execute([':empresa' => $empresaId]);
        $ultima = $stmt->fetch();

        if ($ultima && $ultima['coluna_nova'] === $novaColuna) {
            return $ultima;
        }

        $stmt = $pdo->prepare(
            'INSERT INTO kanban_movimentacoes
             (empresa_id, coluna_anterior, coluna_nova, movimentado_por, origem, movimentado_em)
             VALUES (:empresa, :anterior, :nova, :usuario, :origem, :data)'
        );
        $agora = (new DateTimeImmutable('now', new DateTimeZone('America/Sao_Paulo')))
            ->format('Y-m-d H:i:s');
        $stmt->execute([
            ':empresa' => $empresaId,
            ':anterior' => $ultima['coluna_nova'] ?? null,
            ':nova' => $novaColuna,
            ':usuario' => $usuarioId,
            ':origem' => $origem,
            ':data' => $agora,
        ]);

        return [
            'id' => (int) $pdo->lastInsertId(),
            'coluna_nova' => $novaColuna,
            'movimentado_em' => $agora,
        ];
    }

    public static function diasParado(string $data): int
    {
        $tz = new DateTimeZone('America/Sao_Paulo');
        $inicio = new DateTimeImmutable($data, $tz);
        $agora = new DateTimeImmutable('now', $tz);

        if ($inicio > $agora) {
            return 0;
        }

        return (int) floor(($agora->getTimestamp() - $inicio->getTimestamp()) / 86400);
    }
}
