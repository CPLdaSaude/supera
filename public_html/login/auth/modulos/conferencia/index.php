<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

Auditoria::registrar(
    $_SESSION['usuario_id'],
    'acesso_modulo',
    'conferencia_supera',
    'Acessou módulo Conferência SUPERA'
);

$filtro_status = trim($_GET['status'] ?? '');
$busca         = trim($_GET['q'] ?? '');
$pagina        = max(1, (int) ($_GET['pagina'] ?? 1));
$por_pagina    = 20;

$status_irregular = "(
    COALESCE(val_vinculo_supera, 0) = 2
    OR COALESCE(val_cnpj, 0) = 2
    OR COALESCE(val_area_saude, 0) = 2
    OR NULLIF(TRIM(COALESCE(motivo_rejeicao, '')), '') IS NOT NULL
)";

$status_completo = "(
    COALESCE(val_vinculo_supera, 0) = 1
    AND COALESCE(val_cnpj, 0) = 1
    AND COALESCE(val_area_saude, 0) = 1
    AND NULLIF(TRIM(COALESCE(motivo_rejeicao, '')), '') IS NULL
)";

$status_pendente = "(NOT {$status_irregular} AND NOT {$status_completo})";

// A Conferência exibe todas as adesões vinculadas ao SUPERA,
// inclusive as já processadas, para que nenhum cadastro desapareça da relação.
$where = ["LOWER(TRIM(COALESCE(supera_vinculo, ''))) = 'sim'"];
$params = [];

if ($filtro_status === 'irregular') {
    $where[] = $status_irregular;
} elseif ($filtro_status === 'pendente') {
    $where[] = $status_pendente;
} elseif ($filtro_status === 'completo') {
    $where[] = $status_completo;
} else {
    $filtro_status = '';
}

if ($busca !== '') {
    $where[] = '(nome_fantasia LIKE :busca OR razao_social LIKE :busca OR cnpj LIKE :busca)';
    $params[':busca'] = '%' . $busca . '%';
}

$where_sql = implode(' AND ', $where);

try {
    $stmt = db_inscricao()->prepare("SELECT COUNT(*) FROM adesoes WHERE {$where_sql}");
    $stmt->execute($params);
    $total_registros = (int) $stmt->fetchColumn();
    $total_paginas   = max(1, (int) ceil($total_registros / $por_pagina));
    $pagina          = min($pagina, $total_paginas);
    $offset          = ($pagina - 1) * $por_pagina;

    $sql = "
        SELECT
            id,
            nome_fantasia,
            razao_social,
            cnpj,
            rep_nome,
            criado_em,
            motivo_rejeicao,
            val_vinculo_supera,
            val_cnpj,
            val_area_saude
        FROM adesoes
        WHERE {$where_sql}
        ORDER BY id DESC
        LIMIT {$por_pagina} OFFSET {$offset}
    ";

    $stmt = db_inscricao()->prepare($sql);
    $stmt->execute($params);
    $adesoes = $stmt->fetchAll();

    $stats_sql = "
        SELECT
            SUM(CASE WHEN {$status_irregular} THEN 1 ELSE 0 END) AS irregular,
            SUM(CASE WHEN {$status_pendente} THEN 1 ELSE 0 END) AS pendente,
            SUM(CASE WHEN {$status_completo} THEN 1 ELSE 0 END) AS completo,
            COUNT(*) AS total
        FROM adesoes
        WHERE LOWER(TRIM(COALESCE(supera_vinculo, ''))) = 'sim'
    ";
    $stats = db_inscricao()->query($stats_sql)->fetch() ?: [];
} catch (PDOException $e) {
    error_log('Erro na Conferência SUPERA: ' . $e->getMessage());
    $adesoes = [];
    $total_registros = 0;
    $total_paginas = 1;
    $stats = ['irregular' => 0, 'pendente' => 0, 'completo' => 0, 'total' => 0];
}

function obter_status(array $row): string
{
    $vinculo = (int) ($row['val_vinculo_supera'] ?? 0);
    $cnpj    = (int) ($row['val_cnpj'] ?? 0);
    $area    = (int) ($row['val_area_saude'] ?? 0);
    $motivo  = trim((string) ($row['motivo_rejeicao'] ?? ''));

    if ($vinculo === 2 || $cnpj === 2 || $area === 2 || $motivo !== '') {
        return 'irregular';
    }

    if ($vinculo === 1 && $cnpj === 1 && $area === 1) {
        return 'completo';
    }

    return 'pendente';
}

function exibir_status(string $status): string
{
    $rotulos = [
        'irregular' => '🔴 Irregular',
        'pendente'  => '⏳ Pendente',
        'completo'  => '✅ Completo',
    ];

    $rotulo = $rotulos[$status] ?? $status;
    return '<span class="status-badge status-' . htmlspecialchars($status) . '">' . htmlspecialchars($rotulo) . '</span>';
}

function url_pagina(int $pagina, string $status, string $busca): string
{
    return '?' . http_build_query([
        'status' => $status,
        'q' => $busca,
        'pagina' => $pagina,
    ]);
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Conferência SUPERA — Painel Polo da Saúde</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body>
  <div class="dash-topbar">
    <a href="<?= BASE_URL ?>/dashboard.php">
      <img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130" height="40">
    </a>
    <div class="topbar-right">
      <a href="<?= BASE_URL ?>/dashboard.php" class="button-secondary u-86649c22">← Painel</a>
      <a href="<?= BASE_URL ?>/logout.php" class="button-secondary u-86649c22">Sair</a>
    </div>
  </div>

  <div class="container">
    <h1>🏥 Conferência SUPERA</h1>
    <p class="subtitle">Valide e processe as inscrições de empresas do ecossistema SUPERA.</p>

    <div class="u-aba282e3">
      <div class="u-fe235698">
        <div class="u-6258fa99"><?= (int) ($stats['irregular'] ?? 0) ?></div>
        <div class="u-7c743be8">🔴 IRREGULAR</div>
      </div>
      <div class="u-a7d757d0">
        <div class="u-aea6159e"><?= (int) ($stats['pendente'] ?? 0) ?></div>
        <div class="u-76f62d75">⏳ PENDENTE</div>
      </div>
      <div class="u-b03fd272">
        <div class="u-4f70ef93"><?= (int) ($stats['completo'] ?? 0) ?></div>
        <div class="u-c4b49186">✅ COMPLETO</div>
      </div>
    </div>

    <form method="get" class="filters">
      <div class="filter-group u-db52d2bb">
        <label for="busca">BUSCAR POR EMPRESA</label>
        <input type="text" id="busca" name="q" value="<?= htmlspecialchars($busca) ?>" placeholder="Digite o nome da empresa..." class="u-97af28d7">
      </div>
      <div class="filter-group">
        <label for="filtroStatus">FILTRAR POR STATUS DE CONFERÊNCIA</label>
        <select id="filtroStatus" name="status">
          <option value="">Todos</option>
          <option value="irregular" <?= $filtro_status === 'irregular' ? 'selected' : '' ?>>🔴 Irregular</option>
          <option value="pendente" <?= $filtro_status === 'pendente' ? 'selected' : '' ?>>⏳ Pendente</option>
          <option value="completo" <?= $filtro_status === 'completo' ? 'selected' : '' ?>>✅ Completo</option>
        </select>
      </div>
      <button type="submit" class="btn-filter">🔍 Filtrar</button>
    </form>

    <p class="results-summary">
      <?= $total_registros ?> registro<?= $total_registros === 1 ? '' : 's' ?> encontrado<?= $total_registros === 1 ? '' : 's' ?>.
    </p>

    <?php if (empty($adesoes)): ?>
      <div class="table-wrap"><div class="vazio"><p>Nenhuma inscrição SUPERA encontrada.</p></div></div>
    <?php else: ?>
      <div class="table-wrap table-responsive">
        <table>
          <thead>
            <tr><th>ID</th><th>Empresa</th><th>CNPJ</th><th>Representante</th><th>Criado em</th><th>Status</th><th>Ações</th></tr>
          </thead>
          <tbody>
            <?php foreach ($adesoes as $a): ?>
              <?php $status = obter_status($a); ?>
              <tr>
                <td><strong>#<?= (int) $a['id'] ?></strong></td>
                <td><?= htmlspecialchars($a['nome_fantasia']) ?></td>
                <td><?= htmlspecialchars($a['cnpj']) ?></td>
                <td><?= htmlspecialchars($a['rep_nome']) ?></td>
                <td><?= (new DateTime($a['criado_em'], new DateTimeZone('America/Sao_Paulo')))->format('d/m/Y H:i') ?></td>
                <td><?= exibir_status($status) ?></td>
                <td><a href="<?= BASE_URL ?>/modulos/conferencia/detalhes.php?id=<?= (int) $a['id'] ?>" class="btn-conferir">👁️ Conferir</a></td>
              </tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>

      <?php if ($total_paginas > 1): ?>
        <nav class="pagination" aria-label="Paginação">
          <a class="<?= $pagina <= 1 ? 'disabled' : '' ?>" href="<?= $pagina > 1 ? htmlspecialchars(url_pagina(1, $filtro_status, $busca)) : '#' ?>">« Primeira</a>
          <a class="<?= $pagina <= 1 ? 'disabled' : '' ?>" href="<?= $pagina > 1 ? htmlspecialchars(url_pagina($pagina - 1, $filtro_status, $busca)) : '#' ?>">‹ Anterior</a>

          <?php for ($i = max(1, $pagina - 2); $i <= min($total_paginas, $pagina + 2); $i++): ?>
            <a class="<?= $i === $pagina ? 'current' : '' ?>" href="<?= htmlspecialchars(url_pagina($i, $filtro_status, $busca)) ?>"><?= $i ?></a>
          <?php endfor; ?>

          <span>Página <?= $pagina ?> de <?= $total_paginas ?></span>
          <a class="<?= $pagina >= $total_paginas ? 'disabled' : '' ?>" href="<?= $pagina < $total_paginas ? htmlspecialchars(url_pagina($pagina + 1, $filtro_status, $busca)) : '#' ?>">Próxima ›</a>
          <a class="<?= $pagina >= $total_paginas ? 'disabled' : '' ?>" href="<?= $pagina < $total_paginas ? htmlspecialchars(url_pagina($total_paginas, $filtro_status, $busca)) : '#' ?>">Última »</a>
        </nav>
      <?php endif; ?>
    <?php endif; ?>
  </div>
<script src="<?= BASE_URL ?>/assets/js/busca-imediata.js" defer></script>
</body>
</html>
