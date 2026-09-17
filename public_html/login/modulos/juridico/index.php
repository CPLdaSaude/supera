<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';
guard_permissao('juridico');

$q = trim((string)($_GET['q'] ?? ''));
$status = trim((string)($_GET['status'] ?? ''));
$pagina = max(1, (int)($_GET['pagina'] ?? 1));
$porPagina = 20;
$erroModulo = '';
$itens = [];
$total = 0;
$paginas = 1;

try {
    $where = ["LOWER(TRIM(COALESCE(supera_vinculo, ''))) IN ('nao', 'não')", "(dados_conferidos = 1 OR data_conferencia IS NOT NULL)"];
    $params = [];
    if ($q !== '') {
        $where[] = '(nome_fantasia LIKE :q_nome OR razao_social LIKE :q_razao OR cnpj LIKE :q_cnpj)';
        $termoQ = "%{$q}%";
        $params[':q_nome'] = $termoQ;
        $params[':q_razao'] = $termoQ;
        $params[':q_cnpj'] = $termoQ;
    }
    $whereSql = implode(' AND ', $where);

    $stmt = db_inscricao()->prepare("SELECT id,nome_fantasia,razao_social,cnpj,rep_nome,rep_email,criado_em,ativo FROM adesoes WHERE {$whereSql} ORDER BY criado_em ASC");
    $stmt->execute($params);
    $empresas = $stmt->fetchAll();

    $contratosPorEmpresa = [];
    if ($empresas) {
        $ids = array_map(static fn(array $e): int => (int)$e['id'], $empresas);
        $marcadores = implode(',', array_fill(0, count($ids), '?'));
        $stmtJ = db()->prepare("SELECT id,empresa_id,numero_contrato,numero_processo,data_contrato,status,arquivo_pdf,atualizado_em FROM juridico_contratos WHERE empresa_id IN ({$marcadores})");
        $stmtJ->execute($ids);
        foreach ($stmtJ->fetchAll() as $contrato) {
            $contratosPorEmpresa[(int)$contrato['empresa_id']] = $contrato;
        }
    }

    foreach ($empresas as $empresa) {
        $contrato = $contratosPorEmpresa[(int)$empresa['id']] ?? [];
        $registro = array_merge($empresa, [
            'contrato_id' => $contrato['id'] ?? null,
            'numero_contrato' => $contrato['numero_contrato'] ?? null,
            'numero_processo' => $contrato['numero_processo'] ?? null,
            'data_contrato' => $contrato['data_contrato'] ?? null,
            'status' => $contrato['status'] ?? 'aguardando_juridico',
            'arquivo_pdf' => $contrato['arquivo_pdf'] ?? null,
            'atualizado_em' => $contrato['atualizado_em'] ?? null,
        ]);
        if ($status === '' || $registro['status'] === $status) {
            $itens[] = $registro;
        }
    }

    $total = count($itens);
    $paginas = max(1, (int)ceil($total / $porPagina));
    $pagina = min($pagina, $paginas);
    $itens = array_slice($itens, ($pagina - 1) * $porPagina, $porPagina);

    Auditoria::registrar((int)$usuario_logado['id'], 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico');
} catch (Throwable $e) {
    error_log('Erro no módulo Jurídico: ' . $e->getMessage());
    $erroModulo = 'Não foi possível carregar os contratos neste momento.';
}

function qs(array $c=[]): string { return http_build_query(array_merge($_GET,$c)); }
?>
<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex,nofollow"><title>Jurídico — Polo da Saúde</title><link rel="stylesheet" href="/styles/styles.css"></head>
<body class="page-juridico"><header class="dash-topbar"><a href="<?=BASE_URL?>/dashboard.php"><img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130"></a><div class="topbar-right"><a class="button-secondary" href="<?=BASE_URL?>/dashboard.php">← Voltar</a></div></header>
<main class="page-main"><div class="page-header"><div><h1>⚖️ Jurídico</h1><p>Contratos de empresas que não pertencem ao ecossistema SUPERA.</p></div></div>
<form class="filter-bar" method="get"><input type="search" name="q" value="<?=htmlspecialchars($q)?>" placeholder="Buscar empresa, razão social ou CNPJ"><select name="status"><option value="">Todos os status</option><?php foreach(['aguardando_juridico'=>'Aguardando Jurídico','rascunho'=>'Rascunho','gerado'=>'Gerado','enviado_solar'=>'Enviado ao Solar','assinado'=>'Contrato assinado','concluido'=>'Concluído'] as $v=>$l):?><option value="<?=$v?>" <?=$status===$v?'selected':''?>><?=$l?></option><?php endforeach;?></select><button class="button-primary">Buscar</button></form>
<?php if ($erroModulo): ?><div class="msg msg-erro"><?= htmlspecialchars($erroModulo) ?></div><?php endif; ?><div class="table-wrap"><table><thead><tr><th>Empresa</th><th>CNPJ</th><th>Contrato</th><th>Processo Solar</th><th>Status</th><th>Ação</th></tr></thead><tbody><?php if(!$itens):?><tr><td colspan="6" class="table-empty">Nenhuma empresa encontrada.</td></tr><?php endif;?><?php foreach($itens as $i): $st=$i['status']?:'aguardando_juridico';?><tr><td><strong><?=htmlspecialchars($i['nome_fantasia'])?></strong><br><small><?=htmlspecialchars((string)$i['razao_social'])?></small></td><td><?=htmlspecialchars((string)$i['cnpj'])?></td><td><?=htmlspecialchars((string)($i['numero_contrato']?:'—'))?></td><td><?=htmlspecialchars((string)($i['numero_processo']?:'—'))?></td><td><span class="badge"><?=htmlspecialchars(str_replace('_',' ',$st))?></span></td><td><a class="button-primary button-small" href="contrato.php?empresa_id=<?=(int)$i['id']?>">Abrir</a></td></tr><?php endforeach;?></tbody></table></div>
<div class="pagination"><span><?=$total?> registro(s) — página <?=$pagina?> de <?=$paginas?></span><div><?php if($pagina>1):?><a href="?<?=qs(['pagina'=>1])?>">Primeira</a><a href="?<?=qs(['pagina'=>$pagina-1])?>">Anterior</a><?php endif;?><?php for($p=max(1,$pagina-2);$p<=min($paginas,$pagina+2);$p++):?><a class="<?=$p===$pagina?'active':''?>" href="?<?=qs(['pagina'=>$p])?>"><?=$p?></a><?php endfor;?><?php if($pagina<$paginas):?><a href="?<?=qs(['pagina'=>$pagina+1])?>">Próxima</a><a href="?<?=qs(['pagina'=>$paginas])?>">Última</a><?php endif;?></div></div>
</main></body></html>
