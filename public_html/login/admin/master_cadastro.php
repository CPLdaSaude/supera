<?php
require_once __DIR__ . '/../auth/guard.php';
require_once __DIR__ . '/../lib/Auditoria.php';

if (empty($usuario_logado['is_master'])) {
    http_response_code(403);
    exit('Acesso negado. Apenas Masters podem acessar esta página.');
}

function formatarCNPJMaster(string $cnpj): string {
    $numeros = preg_replace('/\D/', '', $cnpj);
    if (strlen($numeros) !== 14) return $cnpj;
    return substr($numeros,0,2).'.'.substr($numeros,2,3).'.'.substr($numeros,5,3).'/'.substr($numeros,8,4).'-'.substr($numeros,12,2);
}
function masterUrl(array $alteracoes = []): string {
    $params = array_merge($_GET, $alteracoes);
    foreach ($params as $k => $v) if ($v === '' || $v === null) unset($params[$k]);
    return '?' . http_build_query($params);
}

$busca = trim((string)($_GET['q'] ?? ''));
$status = trim((string)($_GET['status'] ?? ''));
$ordem = trim((string)($_GET['ordem'] ?? 'data_desc'));
$pagina = max(1, (int)($_GET['pagina'] ?? 1));
$porPagina = 20;
$permitidas = ['data_desc','data_asc','nome_asc','nome_desc'];
if (!in_array($ordem, $permitidas, true)) $ordem = 'data_desc';

$where = ['1=1'];
$params = [];
if ($busca !== '') {
    $where[] = '(nome_fantasia LIKE :q_nome OR razao_social LIKE :q_razao OR cnpj LIKE :q_cnpj)';
    $termo = '%' . $busca . '%';
    $params = [':q_nome'=>$termo, ':q_razao'=>$termo, ':q_cnpj'=>$termo];
}
if ($status === 'ativas') $where[] = 'ativo = 1';
elseif ($status === 'inativas') $where[] = 'ativo = 0';
else $status = '';

$ordens = [
    'data_desc'=>'criado_em DESC, id DESC',
    'data_asc'=>'criado_em ASC, id ASC',
    'nome_asc'=>'nome_fantasia ASC, id ASC',
    'nome_desc'=>'nome_fantasia DESC, id DESC',
];
$whereSql = implode(' AND ', $where);

try {
    $stmt = db_inscricao()->prepare("SELECT COUNT(*) FROM adesoes WHERE {$whereSql}");
    $stmt->execute($params);
    $total = (int)$stmt->fetchColumn();
    $paginas = max(1, (int)ceil($total / $porPagina));
    $pagina = min($pagina, $paginas);
    $offset = ($pagina - 1) * $porPagina;
    $stmt = db_inscricao()->prepare("SELECT id,nome_fantasia,razao_social,cnpj,criado_em,val_cnpj,ct,incluido_agenda_grupo,dados_conferidos,filiacao_concluida,ativo FROM adesoes WHERE {$whereSql} ORDER BY {$ordens[$ordem]} LIMIT {$porPagina} OFFSET {$offset}");
    $stmt->execute($params);
    $empresas = $stmt->fetchAll();
} catch (PDOException $e) {
    error_log('Master cadastro - listagem: '.$e->getMessage());
    $empresas=[]; $total=0; $paginas=1;
}

Auditoria::registrar((int)$usuario_logado['id'], 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros');
?>
<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex,nofollow"><title>Master Cadastro — Polo da Saúde</title><link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin><link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet"><link rel="stylesheet" href="/styles/styles.css"></head>
<body><header class="dash-topbar"><a href="<?=BASE_URL?>/dashboard.php"><img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130"></a><div class="topbar-right"><a href="<?=BASE_URL?>/admin/usuarios.php" class="button-secondary">← Admin</a><a href="<?=BASE_URL?>/logout.php" class="button-secondary">Sair</a></div></header>
<main class="page-main master-cadastro-lista"><div class="page-header"><div><h1>Cadastros de empresas</h1><p>Consulte as empresas e abra um cadastro específico para edição.</p></div></div>
<form method="get" class="filters master-list-filters" data-busca-imediata>
<div class="filter-group master-filter-search"><label for="masterBuscaEmpresa">Buscar por empresa</label><input type="search" id="masterBuscaEmpresa" name="q" value="<?=htmlspecialchars($busca)?>" placeholder="Digite nome, razão social ou CNPJ" autocomplete="off"></div>
<div class="filter-group"><label for="masterStatus">Situação</label><select id="masterStatus" name="status"><option value="">Ativas e inativas</option><option value="ativas" <?=$status==='ativas'?'selected':''?>>Ativas</option><option value="inativas" <?=$status==='inativas'?'selected':''?>>Inativas</option></select></div>
<div class="filter-group"><label for="masterOrdem">Classificar</label><select id="masterOrdem" name="ordem"><option value="data_desc" <?=$ordem==='data_desc'?'selected':''?>>Cadastro mais recente</option><option value="data_asc" <?=$ordem==='data_asc'?'selected':''?>>Cadastro mais antigo</option><option value="nome_asc" <?=$ordem==='nome_asc'?'selected':''?>>Nome: A–Z</option><option value="nome_desc" <?=$ordem==='nome_desc'?'selected':''?>>Nome: Z–A</option></select></div>
<button type="submit" class="button-primary master-search-button">Buscar</button></form>
<p class="results-summary"><?=$total?> empresa<?=$total===1?'':'s'?> encontrada<?=$total===1?'':'s'?>.</p>
<div class="table-wrap table-responsive"><table class="master-status-table"><thead><tr><th>Empresa</th><th>CNPJ</th><th>Cadastro</th><th>CNPJ</th><th>CT</th><th>Agenda</th><th>Dados</th><th>Filiação</th><th>Ativa</th><th>Ação</th></tr></thead><tbody>
<?php if(!$empresas):?><tr><td colspan="10" class="table-empty">Nenhum cadastro encontrado.</td></tr><?php endif;?>
<?php foreach($empresas as $e):?>
<?php
  $statusIcon = static function (bool $ok, string $sim, string $nao): string {
      $classe = $ok ? 'master-check-ok' : 'master-check-no';
      $icone = $ok ? '✓' : '✕';
      $titulo = $ok ? $sim : $nao;
      return '<span class="master-check-dot '.$classe.'" title="'.htmlspecialchars($titulo, ENT_QUOTES, 'UTF-8').'" aria-label="'.htmlspecialchars($titulo, ENT_QUOTES, 'UTF-8').'" role="img">'.$icone.'</span>';
  };
?>
<tr>
  <td><strong><?=htmlspecialchars($e['nome_fantasia'])?></strong><?php if(!empty($e['razao_social'])):?><br><small><?=htmlspecialchars($e['razao_social'])?></small><?php endif;?></td>
  <td><?=htmlspecialchars(formatarCNPJMaster((string)($e['cnpj']??'')))?:'—'?></td>
  <td><?=!empty($e['criado_em'])?date('d/m/Y',strtotime($e['criado_em'])):'—'?></td>
  <td class="status-cell"><?=$statusIcon((int)($e['val_cnpj']??0)===1,'CNPJ conferido','CNPJ não conferido')?></td>
  <td class="status-cell"><?=$statusIcon(!empty($e['ct']),'Apta ao CT','Não apta ao CT')?></td>
  <td class="status-cell"><?=$statusIcon(!empty($e['incluido_agenda_grupo']),'Incluída na agenda e no grupo','Não incluída na agenda e no grupo')?></td>
  <td class="status-cell"><?=$statusIcon(!empty($e['dados_conferidos']),'Dados conferidos','Dados não conferidos')?></td>
  <td class="status-cell"><?=$statusIcon(!empty($e['filiacao_concluida']),'Filiação concluída','Filiação não concluída')?></td>
  <td class="status-cell"><?=$statusIcon(!empty($e['ativo']),'Empresa ativa','Empresa inativa')?></td>
  <td><a href="master_cadastro_editar.php?id=<?=(int)$e['id']?>" class="button-primary button-small master-edit-button">Editar</a></td>
</tr>
<?php endforeach;?></tbody></table></div>
<?php if($paginas>1):?><nav class="pagination" aria-label="Paginação"><a class="<?=$pagina<=1?'disabled':''?>" href="<?=$pagina>1?htmlspecialchars(masterUrl(['pagina'=>1])):'#'?>">« Primeira</a><a class="<?=$pagina<=1?'disabled':''?>" href="<?=$pagina>1?htmlspecialchars(masterUrl(['pagina'=>$pagina-1])):'#'?>">‹ Anterior</a><?php for($p=max(1,$pagina-2);$p<=min($paginas,$pagina+2);$p++):?><a class="<?=$p===$pagina?'current':''?>" href="<?=htmlspecialchars(masterUrl(['pagina'=>$p]))?>"><?=$p?></a><?php endfor;?><span>Página <?=$pagina?> de <?=$paginas?></span><a class="<?=$pagina>=$paginas?'disabled':''?>" href="<?=$pagina<$paginas?htmlspecialchars(masterUrl(['pagina'=>$pagina+1])):'#'?>">Próxima ›</a><a class="<?=$pagina>=$paginas?'disabled':''?>" href="<?=$pagina<$paginas?htmlspecialchars(masterUrl(['pagina'=>$paginas])):'#'?>">Última »</a></nav><?php endif;?>
</main><script src="<?=BASE_URL?>/assets/js/busca-imediata.js" defer></script></body></html>
