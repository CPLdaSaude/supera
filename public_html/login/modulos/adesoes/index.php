<?php
require_once __DIR__ . '/../../auth/guard.php';

guard_permissao('adesoes');

function adesoesUrl(array $alteracoes=[]): string {
    $params=array_merge($_GET,$alteracoes);
    foreach($params as $k=>$v) if($v===''||$v===null) unset($params[$k]);
    return '?' . http_build_query($params);
}
function rotuloCampo(string $campo): string {
    $map=[
        'id'=>'ID','nome_fantasia'=>'Nome fantasia','sem_cnpj'=>'Sem CNPJ','cnpj'=>'CNPJ','razao_social'=>'Razão social',
        'endereco'=>'Endereço','numero'=>'Número','complemento'=>'Complemento','bairro'=>'Bairro','cidade'=>'Cidade','estado'=>'Estado','cep'=>'CEP',
        'rep_nome'=>'Representante — nome','rep_estado_civil'=>'Representante — estado civil','rep_cargo'=>'Representante — cargo','rep_rg'=>'Representante — RG','rep_cpf'=>'Representante — CPF','rep_celular'=>'Representante — celular','rep_email'=>'Representante — e-mail',
        'adm_nome'=>'Administrativo — nome','adm_email'=>'Administrativo — e-mail','adm_celular'=>'Administrativo — celular',
        'fin_nome'=>'Financeiro — nome','fin_email'=>'Financeiro — e-mail','fin_celular'=>'Financeiro — celular',
        'supera_vinculo'=>'Vínculo SUPERA','ativo'=>'Filiação concluída','ct'=>'Apta ao Centro de Tecnologia','plano'=>'Plano','criado_em'=>'Data do cadastro',
        'dados_conferidos'=>'Dados conferidos','contrato_gerado'=>'Contrato gerado','data_conferencia'=>'Data da conferência','data_geracao_contrato'=>'Data da geração do contrato',
        'contrato_social_arquivo'=>'Contrato social','documento_identificacao_arquivo'=>'Documento de identificação','val_vinculo_supera'=>'Validação do vínculo SUPERA','val_cnpj'=>'Validação do CNPJ','val_area_saude'=>'Validação da área da saúde','motivo_rejeicao'=>'Motivo de rejeição','arquivo_termo'=>'Termo'
    ];
    return $map[$campo] ?? ucwords(str_replace('_',' ',$campo));
}
function valorCampo(string $campo,$valor): string {
    if ($valor===null || $valor==='') return '—';
    if (in_array($campo,['sem_cnpj','ativo','ct','dados_conferidos','contrato_gerado'],true)) return (int)$valor===1?'Sim':'Não';
    if (in_array($campo,['val_vinculo_supera','val_cnpj','val_area_saude'],true)) return ['0'=>'Pendente','1'=>'OK','2'=>'Irregular'][(string)$valor] ?? (string)$valor;
    if (preg_match('/(?:_em|data_)/',$campo) && strtotime((string)$valor)!==false) return date('d/m/Y H:i',strtotime((string)$valor));
    return (string)$valor;
}

$id=max(0,(int)($_GET['id']??0));
if($id>0){
    $stmt=db_inscricao()->prepare('SELECT * FROM adesoes WHERE id=:id LIMIT 1');
    $stmt->execute([':id'=>$id]);
    $empresa=$stmt->fetch();
    if(!$empresa){http_response_code(404);exit('Empresa não encontrada.');}
}else{
    $q=trim((string)($_GET['q']??''));
    $ordem=(string)($_GET['ordem']??'nome_asc');
    if(!in_array($ordem,['nome_asc','nome_desc','data_desc','data_asc'],true))$ordem='nome_asc';
    $pagina=max(1,(int)($_GET['pagina']??1));$porPagina=20;
    $where='1=1';$params=[];
    if($q!==''){
        $where.=' AND (nome_fantasia LIKE :q_nome OR razao_social LIKE :q_razao OR cnpj LIKE :q_cnpj)';
        $termo='%'.$q.'%';$params=[':q_nome'=>$termo,':q_razao'=>$termo,':q_cnpj'=>$termo];
    }
    $ordens=['nome_asc'=>'nome_fantasia ASC','nome_desc'=>'nome_fantasia DESC','data_desc'=>'criado_em DESC','data_asc'=>'criado_em ASC'];
    $stmt=db_inscricao()->prepare("SELECT COUNT(*) FROM adesoes WHERE {$where}");$stmt->execute($params);$total=(int)$stmt->fetchColumn();
    $paginas=max(1,(int)ceil($total/$porPagina));$pagina=min($pagina,$paginas);$offset=($pagina-1)*$porPagina;
    $stmt=db_inscricao()->prepare("SELECT id,nome_fantasia,razao_social,cnpj,criado_em,ativo,ct FROM adesoes WHERE {$where} ORDER BY {$ordens[$ordem]} LIMIT {$porPagina} OFFSET {$offset}");$stmt->execute($params);$empresas=$stmt->fetchAll();
}
?>
<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex,nofollow"><title>Adesões — Polo da Saúde</title><link rel="stylesheet" href="/styles/styles.css"></head>
<body class="page-adesoes"><header class="dash-topbar"><a href="<?=BASE_URL?>/dashboard.php"><img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130"></a><div class="topbar-right"><a href="<?=BASE_URL?>/dashboard.php" class="button-secondary">← Painel</a></div></header>
<main class="page-main">
<?php if($id>0):?><div class="page-header print-hide"><div><h1><?=htmlspecialchars($empresa['nome_fantasia'])?></h1><p>Visualização integral do cadastro, sem possibilidade de edição.</p></div><div class="page-actions"><a class="button-secondary" href="index.php">← Voltar</a><button type="button" class="button-primary" onclick="window.print()">Salvar em PDF</button></div></div>
<div class="adesao-detail-card"><h2>Dados da adesão</h2><dl class="adesao-detail-grid"><?php foreach($empresa as $campo=>$valor): ?><div><dt><?=htmlspecialchars(rotuloCampo($campo))?></dt><dd><?php if(strpos($campo,'arquivo')!==false && $valor):?><a href="/<?=ltrim(htmlspecialchars((string)$valor),'/')?>" target="_blank" rel="noopener">Abrir arquivo</a><?php else:?><?=nl2br(htmlspecialchars(valorCampo($campo,$valor)))?><?php endif;?></dd></div><?php endforeach;?></dl></div>
<?php else:?><div class="page-header"><div><h1>Adesões</h1><p>Consulte os cadastros completos das empresas em modo somente leitura.</p></div></div>
<form method="get" class="filters" data-busca-imediata><div class="filter-group adesoes-search"><label for="buscaAdesao">Buscar empresa</label><input type="search" id="buscaAdesao" name="q" value="<?=htmlspecialchars($q)?>" placeholder="Nome, razão social ou CNPJ" autocomplete="off"></div><div class="filter-group"><label for="ordemAdesao">Ordem</label><select id="ordemAdesao" name="ordem"><option value="nome_asc" <?=$ordem==='nome_asc'?'selected':''?>>Nome: A–Z</option><option value="nome_desc" <?=$ordem==='nome_desc'?'selected':''?>>Nome: Z–A</option><option value="data_desc" <?=$ordem==='data_desc'?'selected':''?>>Cadastro mais recente</option><option value="data_asc" <?=$ordem==='data_asc'?'selected':''?>>Cadastro mais antigo</option></select></div><button class="button-primary">Buscar</button></form>
<p class="results-summary"><?=$total?> empresa<?=$total===1?'':'s'?> encontrada<?=$total===1?'':'s'?>.</p><div class="table-wrap"><table><thead><tr><th>Empresa</th><th>CNPJ</th><th>Cadastro</th><th>Situação</th><th>Ação</th></tr></thead><tbody><?php if(!$empresas):?><tr><td colspan="5" class="table-empty">Nenhuma empresa encontrada.</td></tr><?php endif;?><?php foreach($empresas as $e):?><tr><td><strong><?=htmlspecialchars($e['nome_fantasia'])?></strong><br><small><?=htmlspecialchars((string)$e['razao_social'])?></small></td><td><?=htmlspecialchars((string)$e['cnpj'])?></td><td><?=date('d/m/Y H:i',strtotime($e['criado_em']))?></td><td><span class="status-badge <?=$e['ativo']?'status-completo':'status-pendente'?>"><?=$e['ativo']?'Ativa':'Inativa'?></span></td><td><a class="button-primary button-small" href="?id=<?=(int)$e['id']?>">Visualizar</a></td></tr><?php endforeach;?></tbody></table></div>
<?php if($paginas>1):?><nav class="pagination"><a class="<?=$pagina<=1?'disabled':''?>" href="<?=$pagina>1?htmlspecialchars(adesoesUrl(['pagina'=>1])):'#'?>">« Primeira</a><a class="<?=$pagina<=1?'disabled':''?>" href="<?=$pagina>1?htmlspecialchars(adesoesUrl(['pagina'=>$pagina-1])):'#'?>">‹ Anterior</a><?php for($p=max(1,$pagina-2);$p<=min($paginas,$pagina+2);$p++):?><a class="<?=$p===$pagina?'current':''?>" href="<?=htmlspecialchars(adesoesUrl(['pagina'=>$p]))?>"><?=$p?></a><?php endfor;?><span>Página <?=$pagina?> de <?=$paginas?></span><a class="<?=$pagina>=$paginas?'disabled':''?>" href="<?=$pagina<$paginas?htmlspecialchars(adesoesUrl(['pagina'=>$pagina+1])):'#'?>">Próxima ›</a><a class="<?=$pagina>=$paginas?'disabled':''?>" href="<?=$pagina<$paginas?htmlspecialchars(adesoesUrl(['pagina'=>$paginas])):'#'?>">Última »</a></nav><?php endif;?>
<?php endif;?></main><?php if($id===0):?><script src="<?=BASE_URL?>/assets/js/busca-imediata.js" defer></script><?php endif;?></body></html>
