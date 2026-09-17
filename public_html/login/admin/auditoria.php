<?php
// ============================================================
//  ADMIN/AUDITORIA.PHP — Visualização de logs de auditoria
//  Caminho: public_html/login/admin/auditoria.php
// ============================================================

require_once __DIR__ . '/../auth/guard.php';

// Apenas master pode acessar
if (!$usuario_logado['is_master']) {
    http_response_code(403);
    exit('Acesso não autorizado.');
}

// Filtros
$filtro_data_inicio = $_GET['data_inicio'] ?? '';
$filtro_data_fim    = $_GET['data_fim']    ?? '';
$filtro_usuario_id  = (int)($_GET['usuario_id'] ?? 0);
$filtro_acao        = $_GET['acao']        ?? '';
$filtro_modulo      = $_GET['modulo']      ?? '';
$pagina              = max(1, (int) ($_GET['pagina'] ?? 1));
$por_pagina          = 50;

// Busca usuários para o select
try {
    $usuarios = db()->query("
        SELECT id, nome, email
        FROM auth_usuarios
        WHERE ativo = 1
        ORDER BY nome ASC
    ")->fetchAll();
} catch (PDOException $e) {
    $usuarios = [];
}

// Monta query de auditoria com filtros
$where = ['1=1'];
$params = [];

if (!empty($filtro_data_inicio)) {
    $where[] = 'DATE(criado_em) >= :data_inicio';
    $params[':data_inicio'] = $filtro_data_inicio;
}

if (!empty($filtro_data_fim)) {
    $where[] = 'DATE(criado_em) <= :data_fim';
    $params[':data_fim'] = $filtro_data_fim;
}

if ($filtro_usuario_id > 0) {
    $where[] = 'usuario_id = :usuario_id';
    $params[':usuario_id'] = $filtro_usuario_id;
}

if (!empty($filtro_acao)) {
    $where[] = 'acao LIKE :acao';
    $params[':acao'] = "%{$filtro_acao}%";
}

if (!empty($filtro_modulo)) {
    $where[] = 'modulo = :modulo';
    $params[':modulo'] = $filtro_modulo;
}

$where_sql = implode(' AND ', $where);

try {
    $stmt = db()->prepare("SELECT COUNT(*) FROM auth_auditoria WHERE {$where_sql}");
    $stmt->execute($params);
    $total_registros = (int) $stmt->fetchColumn();
    $total_paginas = max(1, (int) ceil($total_registros / $por_pagina));
    $pagina = min($pagina, $total_paginas);
    $offset = ($pagina - 1) * $por_pagina;

    $query = "
        SELECT *
        FROM auth_auditoria
        WHERE {$where_sql}
        ORDER BY criado_em DESC
        LIMIT {$por_pagina} OFFSET {$offset}
    ";
    $stmt = db()->prepare($query);
    $stmt->execute($params);
    $logs = $stmt->fetchAll();
} catch (PDOException $e) {
    $logs = [];
    $total_registros = 0;
    $total_paginas = 1;
}

function auditoria_url_pagina(int $pagina): string
{
    $params = $_GET;
    $params['pagina'] = $pagina;
    return '?' . http_build_query($params);
}

// Busca ações únicas para o select
try {
    $acoes = db()->query("
        SELECT DISTINCT acao FROM auth_auditoria
        ORDER BY acao ASC
    ")->fetchAll();
} catch (PDOException $e) {
    $acoes = [];
}

// Busca módulos únicos para o select
try {
    $modulos = db()->query("
        SELECT DISTINCT modulo FROM auth_auditoria
        WHERE modulo IS NOT NULL
        ORDER BY modulo ASC
    ")->fetchAll();
} catch (PDOException $e) {
    $modulos = [];
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Auditoria — Painel Polo da Saúde</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body>

<!-- ── Topbar ──────────────────────────────────────────────── -->
<header class="dash-topbar">
  <a href="<?= BASE_URL ?>/dashboard.php">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130" height="40">
  </a>
  <div class="topbar-right">
    <a href="<?= BASE_URL ?>/dashboard.php" class="button-secondary"  data-css-class="u-517252cd">
      ← Painel
    </a>
    <a href="<?= BASE_URL ?>/logout.php" class="button-secondary"  data-css-class="u-517252cd">
      Sair
    </a>
  </div>
</header>

<!-- ── Conteúdo ────────────────────────────────────────────── -->
<main class="page-main">

  <div class="page-header">
    <div>
      <h1>📋 Auditoria do Sistema</h1>
      <p>Visualize o histórico de todas as ações realizadas no sistema.</p>
    </div>
  </div>

  <form method="get" class="filtros">
    <div class="filtro-grupo">
      <label>Data Início</label>
      <input type="date" name="data_inicio" value="<?php echo htmlspecialchars($filtro_data_inicio); ?>">
    </div>

    <div class="filtro-grupo">
      <label>Data Fim</label>
      <input type="date" name="data_fim" value="<?php echo htmlspecialchars($filtro_data_fim); ?>">
    </div>

    <div class="filtro-grupo">
      <label>Usuário</label>
      <select name="usuario_id">
        <option value="">Todos</option>
        <?php foreach ($usuarios as $u): ?>
          <option value="<?php echo $u['id']; ?>" <?php echo $filtro_usuario_id === (int)$u['id'] ? 'selected' : ''; ?>>
            <?php echo htmlspecialchars($u['nome']); ?>
          </option>
        <?php endforeach; ?>
      </select>
    </div>

    <div class="filtro-grupo">
      <label>Ação</label>
      <select name="acao">
        <option value="">Todas</option>
        <?php foreach ($acoes as $a): ?>
          <option value="<?php echo htmlspecialchars($a['acao']); ?>" <?php echo $filtro_acao === $a['acao'] ? 'selected' : ''; ?>>
            <?php echo htmlspecialchars($a['acao']); ?>
          </option>
        <?php endforeach; ?>
      </select>
    </div>

    <div class="filtro-grupo">
      <label>Módulo</label>
      <select name="modulo">
        <option value="">Todos</option>
        <?php foreach ($modulos as $m): ?>
          <option value="<?php echo htmlspecialchars($m['modulo']); ?>" <?php echo $filtro_modulo === $m['modulo'] ? 'selected' : ''; ?>>
            <?php echo htmlspecialchars($m['modulo']); ?>
          </option>
        <?php endforeach; ?>
      </select>
    </div>

    <button type="submit" class="btn-filtrar">🔍 Filtrar</button>
  </form>

  <p class="results-summary">
    <?= $total_registros ?> registro<?= $total_registros === 1 ? '' : 's' ?> encontrado<?= $total_registros === 1 ? '' : 's' ?>.
  </p>

  <?php if (empty($logs)): ?>
    <div class="vazio">
      <p>Nenhum registro de auditoria encontrado com os filtros aplicados.</p>
    </div>
  <?php else: ?>
    <div class="tabela-wrapper">
      <div class="table-responsive">
        <table>
          <thead>
            <tr>
              <th>Data/Hora</th>
              <th>Usuário</th>
              <th>Ação</th>
              <th>Módulo</th>
              <th>Descrição</th>
              <th>IP</th>
            </tr>
          </thead>
          <tbody>
            <?php foreach ($logs as $log): ?>
              <tr>
                <td><?php echo (new DateTime($log['criado_em'], new DateTimeZone('America/Sao_Paulo')))->format('d/m/Y H:i:s'); ?></td>
                <td>
                  <?php
                    $usuario_encontrado = false;
                    foreach ($usuarios as $u) {
                      if ($u['id'] == $log['usuario_id']) {
                        echo htmlspecialchars($u['nome']);
                        $usuario_encontrado = true;
                        break;
                      }
                    }
                    if (!$usuario_encontrado) {
                      echo '—';
                    }
                  ?>
                </td>
                <td>
                  <span class="badge badge-acesso"><?php echo htmlspecialchars($log['acao']); ?></span>
                </td>
                <td><?php echo $log['modulo'] ? htmlspecialchars($log['modulo']) : '—'; ?></td>
                <td><?php echo $log['descricao'] ? htmlspecialchars($log['descricao']) : '—'; ?></td>
                <td><?php echo $log['ip'] ? htmlspecialchars($log['ip']) : '—'; ?></td>
              </tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>
    </div>

    <?php if ($total_paginas > 1): ?>
      <nav class="pagination" aria-label="Paginação da auditoria">
        <a class="<?= $pagina <= 1 ? 'disabled' : '' ?>" href="<?= $pagina > 1 ? htmlspecialchars(auditoria_url_pagina(1)) : '#' ?>">« Primeira</a>
        <a class="<?= $pagina <= 1 ? 'disabled' : '' ?>" href="<?= $pagina > 1 ? htmlspecialchars(auditoria_url_pagina($pagina - 1)) : '#' ?>">‹ Anterior</a>

        <?php for ($i = max(1, $pagina - 2); $i <= min($total_paginas, $pagina + 2); $i++): ?>
          <a class="<?= $i === $pagina ? 'current' : '' ?>" href="<?= htmlspecialchars(auditoria_url_pagina($i)) ?>"><?= $i ?></a>
        <?php endfor; ?>

        <span>Página <?= $pagina ?> de <?= $total_paginas ?></span>
        <a class="<?= $pagina >= $total_paginas ? 'disabled' : '' ?>" href="<?= $pagina < $total_paginas ? htmlspecialchars(auditoria_url_pagina($pagina + 1)) : '#' ?>">Próxima ›</a>
        <a class="<?= $pagina >= $total_paginas ? 'disabled' : '' ?>" href="<?= $pagina < $total_paginas ? htmlspecialchars(auditoria_url_pagina($total_paginas)) : '#' ?>">Última »</a>
      </nav>
    <?php endif; ?>
  <?php endif; ?>

</main>

</body>
</html>
