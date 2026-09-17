<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/KanbanFluxo.php';

guard_permissao('kanban');

$colunas = KanbanFluxo::COLUNAS;
$dados = array_fill_keys(array_keys($colunas), []);
$erroModulo = '';

try {
    $itens = db_inscricao()->query(
        "SELECT id, nome_fantasia, razao_social, supera_vinculo,
                dados_conferidos, data_conferencia,
                val_cnpj, val_vinculo_supera, val_area_saude,
                motivo_rejeicao, arquivo_termo, contrato_gerado,
                ativo, ct, criado_em
         FROM adesoes"
    )->fetchAll();

    $contratos = [];
    if ($itens) {
        $ids = array_map(static fn(array $item): int => (int) $item['id'], $itens);
        $marcadores = implode(',', array_fill(0, count($ids), '?'));
        $stmt = db()->prepare(
            "SELECT empresa_id, status, data_geracao_pdf, atualizado_em
             FROM juridico_contratos
             WHERE empresa_id IN ({$marcadores})"
        );
        $stmt->execute($ids);
        foreach ($stmt->fetchAll() as $contrato) {
            $contratos[(int) $contrato['empresa_id']] = $contrato;
        }
    }

    foreach ($itens as $item) {
        $empresaId = (int) $item['id'];
        $coluna = KanbanFluxo::determinarColuna(
            $item,
            $contratos[$empresaId] ?? null
        );

        $movimento = KanbanFluxo::sincronizar(
            $empresaId,
            $coluna,
            isset($usuario_logado['id']) ? (int) $usuario_logado['id'] : null,
            'visualizacao_kanban'
        );

        $item['coluna'] = $coluna;
        $item['movimentado_em'] = $movimento['movimentado_em'];
        $item['dias_parado'] = KanbanFluxo::diasParado($movimento['movimentado_em']);
        $dados[$coluna][] = $item;
    }

    foreach ($dados as &$itensColuna) {
        usort(
            $itensColuna,
            static fn(array $a, array $b): int =>
                strcmp((string) $b['movimentado_em'], (string) $a['movimentado_em'])
        );
    }
    unset($itensColuna);
} catch (Throwable $e) {
    error_log('Erro no Kanban: ' . $e->getMessage());
    $erroModulo = 'Não foi possível carregar o fluxo de inscrições neste momento.';
}
?>
<!doctype html>
<html lang="pt-BR">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="robots" content="noindex,nofollow">
    <title>Fluxo de inscrições — Polo da Saúde</title>
    <link rel="stylesheet" href="/styles/styles.css">
</head>
<body class="page-kanban">
<header class="dash-topbar">
    <a href="<?= BASE_URL ?>/dashboard.php">
        <img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130">
    </a>
    <a class="button-secondary" href="<?= BASE_URL ?>/dashboard.php">← Voltar</a>
</header>

<main class="kanban-page">
    <div class="page-header">
        <div>
            <h1>🗂️ Fluxo de inscrições</h1>
            <p>Acompanhamento das empresas desde a validação inicial até a conclusão.</p>
        </div>
    </div>

    <?php if ($erroModulo): ?>
        <div class="msg msg-erro"><?= htmlspecialchars($erroModulo) ?></div>
    <?php endif; ?>

    <div class="kanban-viewport">
        <div class="kanban-board">
            <?php foreach ($colunas as $chave => $titulo): ?>
                <section class="kanban-column kanban-column-<?= htmlspecialchars($chave) ?>">
                    <header>
                        <strong><?= htmlspecialchars($titulo) ?></strong>
                        <span><?= count($dados[$chave]) ?></span>
                    </header>

                    <div class="kanban-cards">
                        <?php foreach ($dados[$chave] as $item): ?>
                            <?php
                            $supera = strtolower(trim((string) $item['supera_vinculo'])) === 'sim';
                            $dias = (int) $item['dias_parado'];
                            ?>
                            <article class="kanban-card">
                                <strong><?= htmlspecialchars($item['nome_fantasia']) ?></strong>

                                <?php if (!empty($item['razao_social'])
                                    && $item['razao_social'] !== $item['nome_fantasia']): ?>
                                    <small class="kanban-razao-social">
                                        <?= htmlspecialchars($item['razao_social']) ?>
                                    </small>
                                <?php endif; ?>

                                <div class="kanban-tags">
                                    <span class="kanban-tag <?= $supera ? 'tag-supera' : 'tag-externa' ?>">
                                        <?= $supera ? 'SUPERA' : 'Externa' ?>
                                    </span>
                                    <?php if ((int) $item['ct'] === 1): ?>
                                        <span class="kanban-tag tag-ct">CT</span>
                                    <?php endif; ?>
                                </div>

                                <div class="kanban-movement">
                                    <span>
                                        <?= date('d/m/Y H:i', strtotime($item['movimentado_em'])) ?>
                                    </span>
                                    <strong class="kanban-days" title="Tempo nesta etapa">
                                        <?= $dias ?> <?= $dias === 1 ? 'dia' : 'dias' ?>
                                    </strong>
                                </div>

                                <a
                                    class="button-primary button-small"
                                    href="<?= BASE_URL ?>/admin/master_cadastro_editar.php?id=<?= (int) $item['id'] ?>"
                                >
                                    Abrir cadastro
                                </a>
                            </article>
                        <?php endforeach; ?>
                    </div>
                </section>
            <?php endforeach; ?>
        </div>
    </div>
</main>
</body>
</html>
