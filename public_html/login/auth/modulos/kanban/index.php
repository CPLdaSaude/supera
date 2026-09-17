<?php
require_once __DIR__ . '/../../auth/guard.php';
guard_permissao('kanban');

$cols=['nova'=>'Nova inscrição','analise_master'=>'Análise do Master','pendencia'=>'Pendência','conferencia_supera'=>'Conferência SUPERA','juridico'=>'Jurídico','assinatura'=>'Assinatura/documentação','concluida'=>'Concluída'];
$dados=array_fill_keys(array_keys($cols),[]);
$erroModulo='';

try {
    $itens=db_inscricao()->query("SELECT id,nome_fantasia,supera_vinculo,dados_conferidos,val_vinculo_supera,val_area_saude,motivo_rejeicao,contrato_gerado,ativo,ct,criado_em FROM adesoes ORDER BY criado_em DESC")->fetchAll();
    $contratos=[];
    if ($itens) {
        $ids=array_map(static fn(array $i): int => (int)$i['id'],$itens);
        $marcadores=implode(',',array_fill(0,count($ids),'?'));
        $stmt=db()->prepare("SELECT empresa_id,status FROM juridico_contratos WHERE empresa_id IN ({$marcadores})");
        $stmt->execute($ids);
        foreach($stmt->fetchAll() as $c){$contratos[(int)$c['empresa_id']]=$c['status'];}
    }
    foreach($itens as $i){
        $i['juridico_status']=$contratos[(int)$i['id']]??null;
        $supera=mb_strtolower(trim((string)$i['supera_vinculo']),'UTF-8');
        if((int)$i['ativo']===1)$c='concluida';
        elseif(trim((string)$i['motivo_rejeicao'])!=='')$c='pendencia';
        elseif((int)$i['dados_conferidos']!==1)$c='analise_master';
        elseif($supera==='sim'&&((int)$i['val_vinculo_supera']!==1||(int)$i['val_area_saude']!==1))$c='conferencia_supera';
        elseif(in_array($supera,['nao','não'],true)&&!in_array($i['juridico_status'],['assinado','concluido'],true))$c='juridico';
        elseif((int)$i['contrato_gerado']===1)$c='assinatura';
        else $c='nova';
        $dados[$c][]=$i;
    }
} catch(Throwable $e){
    error_log('Erro no Kanban: '.$e->getMessage());
    $erroModulo='Não foi possível carregar o fluxo de inscrições neste momento.';
}
?>
<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex,nofollow"><title>Kanban — Polo da Saúde</title><link rel="stylesheet" href="/styles/styles.css"></head><body><header class="dash-topbar"><a href="<?=BASE_URL?>/dashboard.php"><img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130"></a><a class="button-secondary" href="<?=BASE_URL?>/dashboard.php">← Voltar</a></header><main class="page-main"><div class="page-header"><div><h1>🗂️ Fluxo de inscrições</h1><p>Visão automática do estágio atual de cada empresa.</p></div></div><?php if ($erroModulo): ?><div class="msg msg-erro"><?= htmlspecialchars($erroModulo) ?></div><?php endif; ?><div class="kanban-board"><?php foreach($cols as $k=>$titulo):?><section class="kanban-column"><header><strong><?=$titulo?></strong><span><?=count($dados[$k])?></span></header><div><?php foreach($dados[$k] as $i):?><article class="kanban-card"><strong><?=htmlspecialchars($i['nome_fantasia'])?></strong><small><?=htmlspecialchars($i['supera_vinculo']==='sim'?'SUPERA':'Contrato jurídico')?></small><div class="kanban-tags"><?php if((int)$i['ct']===1):?><span>CT</span><?php endif;?></div><a href="<?=BASE_URL?>/admin/master_cadastro.php?id=<?=(int)$i['id']?>">Abrir cadastro</a></article><?php endforeach;?></div></section><?php endforeach;?></div></main></body></html>
