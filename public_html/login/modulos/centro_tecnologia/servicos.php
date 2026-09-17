<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';
guard_permissao('centro_tecnologia');

if ($_SERVER['REQUEST_METHOD'] === 'GET' && isset($_GET['buscar'])) {
    header('Content-Type: application/json; charset=utf-8');
    $termo = trim($_GET['buscar'] ?? '');
    if (mb_strlen($termo) < 2) { echo json_encode([]); exit; }
    try {
        $stmt = db_inscricao()->prepare("SELECT id, nome_fantasia, cnpj FROM adesoes WHERE ct=1 AND ativo=1 AND nome_fantasia LIKE :termo ORDER BY nome_fantasia LIMIT 10");
        $stmt->execute([':termo' => "%{$termo}%"]);
        echo json_encode($stmt->fetchAll(), JSON_UNESCAPED_UNICODE);
    } catch (PDOException $e) { echo json_encode([]); }
    exit;
}

$empresa_id = (int)($_GET['empresa_id'] ?? 0);
$empresa = null;
$servicos = [];
$tipos = [];
$total_tabela = $total_desconto = $total_cobrado = 0.0;
$filtro_inicio = $_GET['inicio'] ?? '';
$filtro_fim = $_GET['fim'] ?? '';
$filtro_tipo = (int)($_GET['tipo'] ?? 0);
$filtro_status = $_GET['status'] ?? 'A';
if (!in_array($filtro_status, ['A', 'C', 'todos'], true)) $filtro_status = 'A';

try {
    $tipos = db_inscricao()->query("SELECT id, nome FROM ct_tipos_servico ORDER BY ordem, nome")->fetchAll();
} catch (PDOException $e) { $tipos = []; }

if ($empresa_id > 0) {
    try {
        $stmt = db_inscricao()->prepare("SELECT id, nome_fantasia, cnpj FROM adesoes WHERE id=:id LIMIT 1");
        $stmt->execute([':id'=>$empresa_id]);
        $empresa = $stmt->fetch();
        if (!$empresa) { http_response_code(404); exit('Empresa não encontrada.'); }

        $where = ['s.empresa_id = :empresa'];
        $params = [':empresa'=>$empresa_id];
        if ($filtro_inicio !== '') { $where[] = 's.data_servico >= :inicio'; $params[':inicio'] = $filtro_inicio; }
        if ($filtro_fim !== '') { $where[] = 's.data_servico <= :fim'; $params[':fim'] = $filtro_fim; }
        if ($filtro_tipo > 0) { $where[] = 's.tipo_servico_id = :tipo'; $params[':tipo'] = $filtro_tipo; }
        if ($filtro_status !== 'todos') { $where[] = 's.status = :status'; $params[':status'] = $filtro_status; }

        $sql = "SELECT s.id,s.data_servico,s.descricao,s.valor_tabela,s.valor_cobrado,s.valor_desconto,s.status,s.criado_em,s.motivo_cancelamento,t.nome AS tipo_servico
                FROM ct_servicos s JOIN ct_tipos_servico t ON t.id=s.tipo_servico_id
                WHERE " . implode(' AND ', $where) . " ORDER BY s.data_servico DESC,s.id DESC";
        $stmt = db_inscricao()->prepare($sql);
        $stmt->execute($params);
        $servicos = $stmt->fetchAll();
        foreach ($servicos as $s) {
            $total_tabela += (float)$s['valor_tabela'];
            $total_desconto += (float)$s['valor_desconto'];
            $total_cobrado += (float)$s['valor_cobrado'];
        }
    } catch (PDOException $e) {
        $servicos = [];
    }
}

Auditoria::registrar($usuario_logado['id'], 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia');
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><meta name="robots" content="noindex, nofollow"><title>Histórico de Serviços — Centro de Tecnologia</title>
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin><link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet"><link rel="stylesheet" href="/styles/styles.css">
</head>
<body>
<div class="dash-topbar"><img src="/assets/logo3color.webp" alt="Polo da Saúde"><div class="topbar-right"><span><?= htmlspecialchars($usuario_logado['nome']) ?></span><a href="<?= BASE_URL ?>/logout.php">Sair</a></div></div>
<div class="container">
<div class="header"><h1>💻 Histórico de Serviços</h1><a href="index.php" class="btn btn-secondary">← Voltar</a></div>
<?php if(isset($_GET['msg'])):?><div class="msg"><?= $_GET['msg']==='cancelado'?'✅ Serviço cancelado e registrado na auditoria.':'✅ Serviço atualizado com sucesso.' ?></div><?php endif;?>
<?php if(!$empresa):?>
<div class="search-container"><h2  class="u-cd6f59cf">Selecione uma Empresa</h2><div class="search-box"><input type="text" id="searchInput" placeholder="Digite o nome da empresa..." autocomplete="off"><div class="search-results" id="searchResults"></div></div></div>
<?php else:?>
<div class="info-box"><strong>Empresa:</strong> <?= htmlspecialchars($empresa['nome_fantasia']) ?> (CNPJ: <?= htmlspecialchars($empresa['cnpj']) ?>)</div>
<form method="GET" class="filters"><input type="hidden" name="empresa_id" value="<?= $empresa_id ?>"><div class="filter-group"><label>Data inicial</label><input type="date" name="inicio" value="<?= htmlspecialchars($filtro_inicio) ?>"></div><div class="filter-group"><label>Data final</label><input type="date" name="fim" value="<?= htmlspecialchars($filtro_fim) ?>"></div><div class="filter-group"><label>Tipo</label><select name="tipo"><option value="0">Todos</option><?php foreach($tipos as $tipo):?><option value="<?= (int)$tipo['id'] ?>" <?= $filtro_tipo===(int)$tipo['id']?'selected':'' ?>><?= htmlspecialchars($tipo['nome']) ?></option><?php endforeach;?></select></div><div class="filter-group"><label>Status</label><select name="status"><option value="A" <?= $filtro_status==='A'?'selected':'' ?>>Ativos</option><option value="C" <?= $filtro_status==='C'?'selected':'' ?>>Cancelados</option><option value="todos" <?= $filtro_status==='todos'?'selected':'' ?>>Todos</option></select></div><button class="btn btn-primary" type="submit">Filtrar</button><a class="btn btn-secondary" href="servicos.php?empresa_id=<?= $empresa_id ?>">Limpar</a><button type="button" class="btn btn-secondary" onclick="window.print()">Imprimir relatório</button></form>
<div class="resumo"><div class="resumo-card"><h3>Total em Tabela</h3><div class="valor">R$ <?= number_format($total_tabela,2,',','.') ?></div></div><div class="resumo-card"><h3>Economia Concedida</h3><div class="valor u-0d5bdd04" >R$ <?= number_format($total_desconto,2,',','.') ?></div></div><div class="resumo-card"><h3>Total Cobrado</h3><div class="valor">R$ <?= number_format($total_cobrado,2,',','.') ?></div></div><div class="resumo-card"><h3>Quantidade</h3><div class="valor"><?= count($servicos) ?></div></div></div>
<?php if(empty($servicos)):?><div class="vazio"><p>Nenhum serviço encontrado com os filtros informados.</p><a href="novo_servico.php?empresa_id=<?= $empresa_id ?>" class="btn btn-primary btn-registrar-servico novo-servico"  data-css-class="u-8b24bb5e">+ Registrar Serviço</a></div><?php else:?>
<div class="tabela-wrapper"><table><thead><tr><th>Data</th><th>Tipo</th><th>Descrição</th><th>Valor Tabela</th><th>Desconto</th><th>Valor Cobrado</th><th>Status</th><th class="acoes">Ações</th></tr></thead><tbody>
<?php foreach($servicos as $s):?><tr class="<?= $s['status']==='C'?'linha-cancelada':'' ?>"><td><?= date('d/m/Y',strtotime($s['data_servico'])) ?></td><td><?= htmlspecialchars($s['tipo_servico']) ?></td><td><?= $s['descricao']?htmlspecialchars(mb_strimwidth($s['descricao'],0,55,'...')):'—' ?><?php if($s['status']==='C'&&$s['motivo_cancelamento']):?><br><small><strong>Motivo:</strong> <?= htmlspecialchars($s['motivo_cancelamento']) ?></small><?php endif;?></td><td>R$ <?= number_format($s['valor_tabela'],2,',','.') ?></td><td>R$ <?= number_format($s['valor_desconto'],2,',','.') ?></td><td><strong>R$ <?= number_format($s['valor_cobrado'],2,',','.') ?></strong></td><td><span class="status <?= $s['status']==='A'?'status-a':'status-c' ?>"><?= $s['status']==='A'?'Ativo':'Cancelado' ?></span></td><td class="acoes"><?php if($s['status']==='A'):?><a class="btn btn-secondary btn-small" href="editar_servico.php?id=<?= (int)$s['id'] ?>">Editar</a><a class="btn btn-danger btn-small" href="cancelar_servico.php?id=<?= (int)$s['id'] ?>">Cancelar</a><?php else:?>—<?php endif;?></td></tr><?php endforeach;?>
<tr class="totais"><td colspan="3">TOTAL</td><td>R$ <?= number_format($total_tabela,2,',','.') ?></td><td>R$ <?= number_format($total_desconto,2,',','.') ?></td><td>R$ <?= number_format($total_cobrado,2,',','.') ?></td><td colspan="2"></td></tr></tbody></table></div><div  class="u-6b1494b3" class="novo-servico"><a href="novo_servico.php?empresa_id=<?= $empresa_id ?>" class="btn btn-primary btn-registrar-servico">+ Registrar Novo Serviço</a></div>
<?php endif;?>
<?php endif;?>
</div>
<script>
const searchInput=document.getElementById('searchInput'),searchResults=document.getElementById('searchResults');if(searchInput){searchInput.addEventListener('input',function(){const termo=this.value.trim();if(termo.length<2){searchResults.style.display='none';return}fetch('servicos.php?buscar='+encodeURIComponent(termo)).then(r=>r.json()).then(data=>{searchResults.innerHTML='';if(!data.length){searchResults.innerHTML='<div class="search-result-item">Nenhuma empresa encontrada</div>'}else{data.forEach(empresa=>{const item=document.createElement('div');item.className='search-result-item';item.innerHTML='<strong>'+empresa.nome_fantasia+'</strong><small>CNPJ: '+empresa.cnpj+'</small>';item.onclick=()=>location.href='servicos.php?empresa_id='+empresa.id;searchResults.appendChild(item)})}searchResults.style.display='block'}).catch(()=>searchResults.style.display='none')});document.addEventListener('click',e=>{if(!searchResults.contains(e.target)&&e.target!==searchInput)searchResults.style.display='none'})}
</script></body></html>
