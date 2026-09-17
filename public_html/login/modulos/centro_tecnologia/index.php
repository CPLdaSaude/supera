<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

guard_permissao('centro_tecnologia');

$busca      = trim($_GET['q'] ?? '');
$pagina     = max(1, (int) ($_GET['pagina'] ?? 1));
$por_pagina = 20;
$where      = ['a.ct = 1', 'a.ativo = 1'];
$params     = [];

if ($busca !== '') {
    $where[] = '(a.nome_fantasia LIKE :busca_nome OR a.razao_social LIKE :busca_razao OR a.cnpj LIKE :busca_cnpj)';
    $termoBusca = '%' . $busca . '%';
    $params[':busca_nome'] = $termoBusca;
    $params[':busca_razao'] = $termoBusca;
    $params[':busca_cnpj'] = $termoBusca;
}
$where_sql = implode(' AND ', $where);

try {
    $stmt = db_inscricao()->prepare("SELECT COUNT(*) FROM adesoes a WHERE {$where_sql}");
    $stmt->execute($params);
    $total_registros = (int) $stmt->fetchColumn();
    $total_paginas   = max(1, (int) ceil($total_registros / $por_pagina));
    $pagina          = min($pagina, $total_paginas);
    $offset          = ($pagina - 1) * $por_pagina;

    $sql = "
        SELECT
            a.id,
            a.nome_fantasia,
            a.cnpj,
            a.razao_social,
            COUNT(CASE WHEN s.status = 'A' THEN 1 END) AS qtd_servicos,
            COALESCE(SUM(CASE WHEN s.status = 'A' THEN s.valor_desconto ELSE 0 END), 0) AS economia
        FROM adesoes a
        LEFT JOIN ct_servicos s ON s.empresa_id = a.id
        WHERE {$where_sql}
        GROUP BY a.id, a.nome_fantasia, a.cnpj, a.razao_social
        ORDER BY a.nome_fantasia
        LIMIT {$por_pagina} OFFSET {$offset}
    ";
    $stmt = db_inscricao()->prepare($sql);
    $stmt->execute($params);
    $empresas = $stmt->fetchAll();

    $stmtTotais = db_inscricao()->query("
        SELECT
            (SELECT COUNT(*) FROM adesoes WHERE ct = 1 AND ativo = 1) AS empresas_ativas,
            COUNT(CASE WHEN status = 'A' THEN 1 END) AS qtd_servicos,
            COALESCE(SUM(CASE WHEN status = 'A' THEN valor_tabela ELSE 0 END), 0) AS total_tabela,
            COALESCE(SUM(CASE WHEN status = 'A' THEN valor_cobrado ELSE 0 END), 0) AS total_cobrado,
            COALESCE(SUM(CASE WHEN status = 'A' THEN valor_desconto ELSE 0 END), 0) AS total_economizado
        FROM ct_servicos
    ");
    $totais = $stmtTotais->fetch();
} catch (PDOException $e) {
    error_log('Erro no Centro de Tecnologia: ' . $e->getMessage());
    $empresas = [];
    $total_registros = 0;
    $total_paginas = 1;
    $totais = [
        'empresas_ativas' => 0,
        'qtd_servicos' => 0,
        'total_tabela' => 0,
        'total_cobrado' => 0,
        'total_economizado' => 0,
    ];
}

Auditoria::registrar(
    $usuario_logado['id'],
    'acesso_modulo',
    'centro_tecnologia',
    'Acessou módulo Centro de Tecnologia'
);

function ct_url_pagina(int $pagina, string $busca): string
{
    return '?' . http_build_query(['q' => $busca, 'pagina' => $pagina]);
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Centro de Tecnologia — Polo da Saúde</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body>
  <div class="dash-topbar">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde">
    <div class="topbar-right">
      <span><?= htmlspecialchars($usuario_logado['nome']) ?></span>
      <a href="<?= BASE_URL ?>/logout.php">Sair</a>
    </div>
  </div>

  <div class="container">
    <div class="header">
      <h1>💻 Centro de Tecnologia</h1>
      <a href="<?= BASE_URL ?>/dashboard.php" class="btn btn-secondary">← Voltar</a>
    </div>

    <div class="resumo-geral">
      <div class="resumo-card"><div class="rotulo">Empresas ativas no Polo</div><div class="valor"><?= (int) $totais['empresas_ativas'] ?></div></div>
      <div class="resumo-card"><div class="rotulo">Serviços realizados</div><div class="valor"><?= (int) $totais['qtd_servicos'] ?></div></div>
      <div class="resumo-card"><div class="rotulo">Valores de tabela</div><div class="valor">R$ <?= number_format((float) $totais['total_tabela'], 2, ',', '.') ?></div></div>
      <div class="resumo-card"><div class="rotulo">Valores cobrados</div><div class="valor">R$ <?= number_format((float) $totais['total_cobrado'], 2, ',', '.') ?></div></div>
      <div class="resumo-card"><div class="rotulo">Valores economizados</div><div class="valor">R$ <?= number_format((float) $totais['total_economizado'], 2, ',', '.') ?></div></div>
    </div>

    <form method="get" class="busca-empresas pagination-search">
      <div>
        <label for="buscaEmpresa">Buscar empresa</label>
        <input type="text" id="buscaEmpresa" name="q" value="<?= htmlspecialchars($busca) ?>" placeholder="Digite o nome da empresa..." autocomplete="off">
      </div>
      <button type="submit" class="btn btn-primary">Buscar</button>
      <?php if ($busca !== ''): ?><a href="index.php" class="btn btn-secondary">Limpar</a><?php endif; ?>
    </form>

    <div class="lista-titulo">
      <h2>Relação das empresas ativas no Polo da Saúde</h2>
      <p class="results-summary"><?= $total_registros ?> empresa<?= $total_registros === 1 ? '' : 's' ?> encontrada<?= $total_registros === 1 ? '' : 's' ?>.</p>
    </div>

    <?php if (empty($empresas)): ?>
      <div class="vazio"><p>Nenhuma empresa ativa encontrada.</p></div>
    <?php else: ?>
      <div class="cards">
        <?php foreach ($empresas as $empresa): ?>
          <div class="card empresa-card">
            <h3><?= htmlspecialchars($empresa['nome_fantasia']) ?></h3>
            <p><strong>CNPJ:</strong> <?= htmlspecialchars($empresa['cnpj']) ?></p>
            <p><strong>Razão Social:</strong> <?= htmlspecialchars($empresa['razao_social']) ?></p>
            <div class="metricas">
              <div class="metrica">Serviços ativos <strong><?= (int) $empresa['qtd_servicos'] ?></strong></div>
              <div class="metrica">Economia concedida <strong>R$ <?= number_format((float) $empresa['economia'], 2, ',', '.') ?></strong></div>
            </div>
            <div class="card-footer">
              <a href="novo_servico.php?empresa_id=<?= (int) $empresa['id'] ?>" class="btn btn-primary btn-small">+ Novo Serviço</a>
              <a href="servicos.php?empresa_id=<?= (int) $empresa['id'] ?>" class="btn btn-secondary btn-small">📋 Histórico e Relatórios</a>
            </div>
          </div>
        <?php endforeach; ?>
      </div>

      <?php if ($total_paginas > 1): ?>
        <nav class="pagination" aria-label="Paginação">
          <a class="<?= $pagina <= 1 ? 'disabled' : '' ?>" href="<?= $pagina > 1 ? htmlspecialchars(ct_url_pagina(1, $busca)) : '#' ?>">« Primeira</a>
          <a class="<?= $pagina <= 1 ? 'disabled' : '' ?>" href="<?= $pagina > 1 ? htmlspecialchars(ct_url_pagina($pagina - 1, $busca)) : '#' ?>">‹ Anterior</a>
          <?php for ($i = max(1, $pagina - 2); $i <= min($total_paginas, $pagina + 2); $i++): ?>
            <a class="<?= $i === $pagina ? 'current' : '' ?>" href="<?= htmlspecialchars(ct_url_pagina($i, $busca)) ?>"><?= $i ?></a>
          <?php endfor; ?>
          <span>Página <?= $pagina ?> de <?= $total_paginas ?></span>
          <a class="<?= $pagina >= $total_paginas ? 'disabled' : '' ?>" href="<?= $pagina < $total_paginas ? htmlspecialchars(ct_url_pagina($pagina + 1, $busca)) : '#' ?>">Próxima ›</a>
          <a class="<?= $pagina >= $total_paginas ? 'disabled' : '' ?>" href="<?= $pagina < $total_paginas ? htmlspecialchars(ct_url_pagina($total_paginas, $busca)) : '#' ?>">Última »</a>
        </nav>
      <?php endif; ?>
    <?php endif; ?>
  </div>
<script src="<?= BASE_URL ?>/assets/js/busca-imediata.js" defer></script>
</body>
</html>
