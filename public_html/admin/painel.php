<?php
require_once 'config.php';
requerLogin();

$pdo = conectar();

/* ── Filtros e busca ── */
$busca   = trim($_GET['q'] ?? '');
$filtro  = $_GET['supera'] ?? '';
$ordem   = in_array($_GET['ordem'] ?? '', ['criado_em','nome_fantasia']) ? $_GET['ordem'] : 'criado_em';
$dir     = ($_GET['dir'] ?? 'desc') === 'asc' ? 'asc' : 'desc';
$pagina  = max(1, intval($_GET['p'] ?? 1));
$por_pag = 20;
$offset  = ($pagina - 1) * $por_pag;

$where  = [];
$params = [];

if ($busca !== '') {
    $where[]  = '(nome_fantasia LIKE :busca OR rep_nome LIKE :busca2 OR rep_email LIKE :busca3 OR cnpj LIKE :busca4)';
    $params[':busca']  = "%$busca%";
    $params[':busca2'] = "%$busca%";
    $params[':busca3'] = "%$busca%";
    $params[':busca4'] = "%$busca%";
}
if ($filtro === 'sim' || $filtro === 'nao') {
    $where[]           = 'supera_vinculo = :supera';
    $params[':supera'] = $filtro;
}

$clausula = $where ? 'WHERE ' . implode(' AND ', $where) : '';

$total = $pdo->prepare("SELECT COUNT(*) FROM adesoes $clausula");
$total->execute($params);
$total = (int)$total->fetchColumn();
$paginas = (int)ceil($total / $por_pag);

$sql = "SELECT id, nome_fantasia, cnpj, sem_cnpj, cidade, estado,
               rep_nome, rep_email, supera_vinculo, plano, criado_em
        FROM adesoes $clausula
        ORDER BY $ordem $dir
        LIMIT $por_pag OFFSET $offset";
$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$registros = $stmt->fetchAll();

$planos = [
    '12x_250'  => '12× R$ 250',
    '2x_1350'  => '2× R$ 1.350',
    '1x_2640'  => '1× R$ 2.640',
];

function seta($campo, $atual, $dir_atual) {
    $novo_dir = ($campo === $atual && $dir_atual === 'asc') ? 'desc' : 'asc';
    $params = array_merge($_GET, ['ordem' => $campo, 'dir' => $novo_dir, 'p' => 1]);
    $seta = ($campo === $atual) ? ($dir_atual === 'asc' ? ' ↑' : ' ↓') : ' ↕';
    return '?' . http_build_query($params) . '">' . $seta . '</a>';
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Painel – Polo da Saúde</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    :root {
      --azul-claro: #23bbe7; --ciano: #26ceff; --azul-escuro: #093440;
      --principal: #22bae5; --branco: #fff;
      --fundo: #071e26; --card: #0d2d38; --borda: #1a4a5c;
      --texto-sec: #a8c8d4; --sucesso: #4ecdc4; --erro: #ff6b6b;
    }
    body { font-family:'Inter',sans-serif; background:var(--fundo); color:var(--branco); min-height:100vh; }

    /* ── TOPO ── */
    .topo {
      background: linear-gradient(135deg,var(--azul-escuro),#0d3347);
      border-bottom: 1px solid var(--borda);
      padding: 16px 28px;
      display: flex; align-items: center; justify-content: space-between; gap:16px;
      flex-wrap: wrap;
    }
    .topo-esq { display:flex; align-items:center; gap:14px; }
    .topo img { height:36px; }
    .topo h1 { font-size:.95rem; font-weight:700; color:var(--azul-claro); }
    .topo-dir { display:flex; align-items:center; gap:12px; }
    .tag-user {
      font-size:.78rem; color:var(--texto-sec);
      background:rgba(34,186,229,.08);
      border:1px solid var(--borda);
      border-radius:6px; padding:4px 10px;
    }
    .btn-sair {
      font-size:.78rem; font-weight:600;
      background:rgba(255,107,107,.1);
      border:1px solid rgba(255,107,107,.3);
      border-radius:6px; padding:5px 12px;
      color:var(--erro); cursor:pointer;
      text-decoration:none; transition:all .2s;
      font-family:'Inter',sans-serif;
    }
    .btn-sair:hover { background:rgba(255,107,107,.2); }

    /* ── CONTEÚDO ── */
    .conteudo { max-width:1300px; margin:0 auto; padding:28px 20px; }

    /* ── RESUMO ── */
    .cards-resumo { display:grid; grid-template-columns:repeat(auto-fit,minmax(160px,1fr)); gap:14px; margin-bottom:24px; }
    .card-num {
      background:var(--card); border:1px solid var(--borda);
      border-radius:12px; padding:18px 20px;
      text-align:center; position:relative; overflow:hidden;
    }
    .card-num::before {
      content:''; position:absolute; top:0; left:0; right:0; height:2px;
      background:linear-gradient(90deg,var(--principal),var(--ciano));
    }
    .card-num .num { font-size:1.8rem; font-weight:700; color:var(--branco); }
    .card-num .leg { font-size:.72rem; color:var(--texto-sec); margin-top:4px; text-transform:uppercase; letter-spacing:.05em; }

    /* ── BARRA DE FILTROS ── */
    .barra-filtros {
      display:flex; gap:12px; flex-wrap:wrap;
      margin-bottom:20px; align-items:center;
    }
    .barra-filtros form { display:flex; gap:10px; flex-wrap:wrap; width:100%; align-items:center; }
    .input-busca {
      flex:1; min-width:200px;
      background:rgba(9,52,64,.6); border:1.5px solid var(--borda);
      border-radius:8px; color:var(--branco);
      font-family:'Inter',sans-serif; font-size:.88rem;
      padding:9px 14px; outline:none; transition:all .25s;
    }
    .input-busca:focus { border-color:var(--principal); box-shadow:0 0 0 3px rgba(34,186,229,.12); }
    .input-busca::placeholder { color:rgba(168,200,212,.4); }
    select.filtro-sel {
      background:rgba(9,52,64,.6); border:1.5px solid var(--borda);
      border-radius:8px; color:var(--branco);
      font-family:'Inter',sans-serif; font-size:.85rem;
      padding:9px 14px; outline:none; cursor:pointer;
    }
    select.filtro-sel option { background:var(--azul-escuro); }
    .btn-filtro {
      background:linear-gradient(135deg,var(--principal),var(--ciano));
      color:var(--azul-escuro); font-family:'Inter',sans-serif;
      font-weight:700; font-size:.85rem; border:none;
      border-radius:8px; padding:9px 18px; cursor:pointer;
      transition:all .25s;
    }
    .btn-filtro:hover { transform:translateY(-1px); box-shadow:0 4px 14px rgba(34,186,229,.35); }
    .btn-limpar {
      background:transparent; border:1.5px solid var(--borda);
      border-radius:8px; color:var(--texto-sec);
      font-family:'Inter',sans-serif; font-size:.83rem;
      padding:8px 14px; cursor:pointer; text-decoration:none;
      transition:all .2s; white-space:nowrap;
    }
    .btn-limpar:hover { border-color:var(--principal); color:var(--azul-claro); }

    /* ── TABELA ── */
    .tabela-wrap { overflow-x:auto; border-radius:12px; border:1px solid var(--borda); }
    table { width:100%; border-collapse:collapse; font-size:.83rem; }
    thead { background:rgba(9,52,64,.8); }
    th {
      padding:12px 14px; text-align:left;
      color:var(--texto-sec); font-weight:600;
      text-transform:uppercase; letter-spacing:.04em; font-size:.72rem;
      white-space:nowrap;
    }
    th a { color:inherit; text-decoration:none; }
    th a:hover { color:var(--azul-claro); }
    tbody tr {
      border-top:1px solid var(--borda);
      transition:background .15s;
    }
    tbody tr:hover { background:rgba(34,186,229,.04); }
    td { padding:12px 14px; vertical-align:middle; }
    td.empresa { font-weight:600; color:var(--branco); }
    td.pessoa { color:var(--texto-sec); font-size:.8rem; }
    td.local { color:var(--texto-sec); font-size:.8rem; white-space:nowrap; }
    td.data { color:var(--texto-sec); font-size:.78rem; white-space:nowrap; }

    .badge {
      display:inline-block; border-radius:20px; padding:3px 9px;
      font-size:.7rem; font-weight:600; white-space:nowrap;
    }
    .badge-sim { background:rgba(78,205,196,.12); color:var(--sucesso); border:1px solid rgba(78,205,196,.3); }
    .badge-nao { background:rgba(34,186,229,.1); color:var(--azul-claro); border:1px solid rgba(34,186,229,.2); }
    .badge-plano { background:rgba(255,255,255,.06); color:#ccc; border:1px solid var(--borda); }

    .btn-ver {
      display:inline-flex; align-items:center; gap:5px;
      background:rgba(34,186,229,.1); border:1px solid rgba(34,186,229,.25);
      border-radius:6px; color:var(--azul-claro);
      font-size:.75rem; font-weight:600; padding:5px 10px;
      text-decoration:none; transition:all .2s; white-space:nowrap;
    }
    .btn-ver:hover { background:rgba(34,186,229,.2); border-color:var(--principal); }

    /* ── PAGINAÇÃO ── */
    .paginacao {
      display:flex; justify-content:center; align-items:center;
      gap:6px; margin-top:24px; flex-wrap:wrap;
    }
    .paginacao a, .paginacao span {
      display:inline-flex; align-items:center; justify-content:center;
      width:34px; height:34px; border-radius:8px;
      font-size:.82rem; font-weight:600; text-decoration:none;
      border:1.5px solid var(--borda); color:var(--texto-sec);
      transition:all .2s;
    }
    .paginacao a:hover { border-color:var(--principal); color:var(--azul-claro); }
    .paginacao span.atual { background:var(--principal); border-color:var(--principal); color:var(--azul-escuro); }
    .paginacao .info-pag { width:auto; padding:0 12px; font-size:.75rem; color:var(--texto-sec); border:none; }

    .vazio { text-align:center; padding:48px; color:var(--texto-sec); }
  </style>
</head>
<body>

<div class="topo">
  <div class="topo-esq">
    <img src="../bv/logo.webp" alt="Polo" />
    <h1>Painel de Adesões</h1>
  </div>
  <div class="topo-dir">
    <span class="tag-user">👤 <?= htmlspecialchars($_SESSION['admin_user']) ?></span>
    <a href="logout.php" class="btn-sair">Sair</a>
  </div>
</div>

<div class="conteudo">

  <?php
  /* ── Contadores para os cards ── */
  $tot_geral  = (int)$pdo->query("SELECT COUNT(*) FROM adesoes")->fetchColumn();
  $tot_supera = (int)$pdo->query("SELECT COUNT(*) FROM adesoes WHERE supera_vinculo='sim'")->fetchColumn();
  $tot_novo   = (int)$pdo->query("SELECT COUNT(*) FROM adesoes WHERE supera_vinculo='nao'")->fetchColumn();
  $tot_hoje   = (int)$pdo->query("SELECT COUNT(*) FROM adesoes WHERE DATE(criado_em)=CURDATE()")->fetchColumn();
  ?>

  <div class="cards-resumo">
    <div class="card-num"><div class="num"><?= $tot_geral ?></div><div class="leg">Total de Cadastros</div></div>
    <div class="card-num"><div class="num"><?= $tot_supera ?></div><div class="leg">Vinculados ao Supera</div></div>
    <div class="card-num"><div class="num"><?= $tot_novo ?></div><div class="leg">Novos Membros</div></div>
    <div class="card-num"><div class="num"><?= $tot_hoje ?></div><div class="leg">Cadastros Hoje</div></div>
  </div>

  <!-- Filtros -->
  <div class="barra-filtros">
    <form method="GET" action="painel.php">
      <input class="input-busca" type="text" name="q" placeholder="🔍  Buscar por empresa, representante, e-mail ou CNPJ..." value="<?= htmlspecialchars($busca) ?>" />
      <select class="filtro-sel" name="supera">
        <option value="">Todos os vínculos</option>
        <option value="sim" <?= $filtro==='sim'?'selected':'' ?>>Vinculados ao Supera</option>
        <option value="nao" <?= $filtro==='nao'?'selected':'' ?>>Não vinculados</option>
      </select>
      <button type="submit" class="btn-filtro">Filtrar</button>
      <?php if ($busca || $filtro): ?>
        <a href="painel.php" class="btn-limpar">✕ Limpar</a>
      <?php endif; ?>
    </form>
  </div>

  <!-- Tabela -->
  <div class="tabela-wrap">
    <table>
      <thead>
        <tr>
          <th>#</th>
          <th><a href="<?= seta('nome_fantasia',$ordem,$dir) ?>Empresa</th>
          <th>Representante</th>
          <th>Cidade/UF</th>
          <th>Supera</th>
          <th>Plano</th>
          <th><a href="<?= seta('criado_em',$ordem,$dir) ?>Data</th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <?php if (empty($registros)): ?>
          <tr><td colspan="8" class="vazio">Nenhum registro encontrado.</td></tr>
        <?php else: foreach ($registros as $r): ?>
        <tr>
          <td style="color:var(--texto-sec)"><?= $r['id'] ?></td>
          <td class="empresa">
            <?= htmlspecialchars($r['nome_fantasia']) ?>
            <?php if ($r['sem_cnpj']): ?>
              <span style="font-size:.7rem;color:var(--texto-sec);display:block;font-weight:400">sem CNPJ</span>
            <?php else: ?>
              <span style="font-size:.72rem;color:var(--texto-sec);display:block;font-weight:400"><?= htmlspecialchars($r['cnpj']) ?></span>
            <?php endif; ?>
          </td>
          <td class="pessoa">
            <?= htmlspecialchars($r['rep_nome']) ?><br>
            <span style="color:#6b9bb8;font-size:.75rem"><?= htmlspecialchars($r['rep_email']) ?></span>
          </td>
          <td class="local"><?= htmlspecialchars($r['cidade']) ?>/<?= $r['estado'] ?></td>
          <td>
            <?php if ($r['supera_vinculo'] === 'sim'): ?>
              <span class="badge badge-sim">✓ Vinculado</span>
            <?php else: ?>
              <span class="badge badge-nao">Novo</span>
            <?php endif; ?>
          </td>
          <td>
            <?php if ($r['supera_vinculo'] === 'sim'): ?>
              <span class="badge badge-sim">Isento</span>
            <?php elseif ($r['plano'] && isset($planos[$r['plano']])): ?>
              <span class="badge badge-plano"><?= $planos[$r['plano']] ?></span>
            <?php else: ?>
              <span style="color:var(--texto-sec);font-size:.75rem">—</span>
            <?php endif; ?>
          </td>
          <td class="data">
            <?= date('d/m/Y', strtotime($r['criado_em'])) ?><br>
            <span style="color:#4a7a8a"><?= date('H:i', strtotime($r['criado_em'])) ?></span>
          </td>
          <td>
            <a href="registro.php?id=<?= $r['id'] ?>" class="btn-ver">Ver →</a>
          </td>
        </tr>
        <?php endforeach; endif; ?>
      </tbody>
    </table>
  </div>

  <!-- Paginação -->
  <?php if ($paginas > 1): ?>
  <div class="paginacao">
    <?php if ($pagina > 1): ?>
      <a href="?<?= http_build_query(array_merge($_GET,['p'=>$pagina-1])) ?>">‹</a>
    <?php endif; ?>

    <?php for ($i = max(1,$pagina-2); $i <= min($paginas,$pagina+2); $i++): ?>
      <?php if ($i === $pagina): ?>
        <span class="atual"><?= $i ?></span>
      <?php else: ?>
        <a href="?<?= http_build_query(array_merge($_GET,['p'=>$i])) ?>"><?= $i ?></a>
      <?php endif; ?>
    <?php endfor; ?>

    <?php if ($pagina < $paginas): ?>
      <a href="?<?= http_build_query(array_merge($_GET,['p'=>$pagina+1])) ?>">›</a>
    <?php endif; ?>

    <span class="info-pag"><?= $total ?> registros · página <?= $pagina ?>/<?= $paginas ?></span>
  </div>
  <?php endif; ?>

</div><!-- /conteudo -->
</body>
</html>