<?php
declare(strict_types=1);
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';
require_once __DIR__ . '/helpers.php';
guard_permissao('juridico');

function juridico_formatar_documento(string $campo, mixed $valor): string
{
    $texto = trim((string)$valor);
    if ($texto === '') return '—';

    $digitos = preg_replace('/\D/', '', $texto) ?? '';

    if ($campo === 'cnpj' && strlen($digitos) === 14) {
        return preg_replace(
            '/(\d{2})(\d{3})(\d{3})(\d{4})(\d{2})/',
            '$1.$2.$3/$4-$5',
            $digitos
        );
    }

    if ($campo === 'rep_cpf' && strlen($digitos) === 11) {
        return preg_replace(
            '/(\d{3})(\d{3})(\d{3})(\d{2})/',
            '$1.$2.$3-$4',
            $digitos
        );
    }

    if (in_array($campo, ['rep_celular','adm_celular','fin_celular'], true)) {
        if (strlen($digitos) === 11) {
            return preg_replace(
                '/(\d{2})(\d{5})(\d{4})/',
                '($1) $2-$3',
                $digitos
            );
        }
        if (strlen($digitos) === 10) {
            return preg_replace(
                '/(\d{2})(\d{4})(\d{4})/',
                '($1) $2-$3',
                $digitos
            );
        }
    }

    return $texto;
}

$id=(int)($_GET['empresa_id']??0); if(!$id){http_response_code(400);exit('Empresa inválida.');}
$stmt=db_inscricao()->prepare("SELECT * FROM adesoes WHERE id=:id AND supera_vinculo='nao' LIMIT 1");$stmt->execute([':id'=>$id]);$a=$stmt->fetch();if(!$a){http_response_code(404);exit('Empresa não encontrada.');}
$stmt=db()->prepare('SELECT * FROM juridico_contratos WHERE empresa_id=:id LIMIT 1');$stmt->execute([':id'=>$id]);$j=$stmt->fetch()?:[];
$status=(string)($j['status']??'aguardando_juridico');
$gerado=!empty($j['arquivo_pdf']);
$processoInformado=trim((string)($j['numero_processo']??''))!=='';
$finalizado=!empty($j['arquivo_processo_solar']) || $status==='concluido';
$campos=[
'Dados da empresa'=>['Nome fantasia'=>'nome_fantasia','Razão social'=>'razao_social','CNPJ'=>'cnpj','Plano'=>'plano','Data da inscrição'=>'criado_em'],
'Endereço'=>['Logradouro'=>'endereco','Número'=>'numero','Complemento'=>'complemento','Bairro'=>'bairro','Cidade'=>'cidade','Estado'=>'estado','CEP'=>'cep'],
'Representante legal'=>['Nome'=>'rep_nome','Estado civil'=>'rep_estado_civil','Cargo'=>'rep_cargo','RG'=>'rep_rg','CPF'=>'rep_cpf','Celular'=>'rep_celular','E-mail'=>'rep_email'],
'Contato administrativo'=>['Nome'=>'adm_nome','E-mail'=>'adm_email','Celular'=>'adm_celular'],
'Contato financeiro'=>['Nome'=>'fin_nome','E-mail'=>'fin_email','Celular'=>'fin_celular']];
Auditoria::registrar((int)$usuario_logado['id'],'acesso_contrato_juridico','juridico',"Acessou contrato da empresa #{$id}");
?>
<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex,nofollow"><title>Contrato — <?=htmlspecialchars($a['nome_fantasia'])?></title><link rel="stylesheet" href="/styles/styles.css"></head>
<body class="page-juridico"><header class="dash-topbar"><a href="index.php" class="button-secondary">← Jurídico</a></header><main class="page-main juridico-processo-page">
<div class="page-header"><div><h1><?=htmlspecialchars($a['nome_fantasia'])?></h1><p>Processo contratual e Solar</p></div><span class="status-badge status-<?=htmlspecialchars($status)?>"><?=htmlspecialchars(ucfirst(str_replace('_',' ',$status)))?></span></div>
<div id="feedback" class="feedback"></div>
<section class="juridico-card"><h2>Dados para geração do contrato</h2><form id="formGerar"><input type="hidden" name="empresa_id" value="<?=$id?>"><div class="form-grid"><label>Número do contrato<input name="numero_contrato" value="<?=htmlspecialchars((string)($j['numero_contrato']??''))?>" required <?=$gerado?'readonly':''?>></label><label>Data do contrato<input type="date" name="data_contrato" value="<?=htmlspecialchars((string)($j['data_contrato']??''))?>" required <?=$gerado?'readonly':''?>></label></div><?php if(!$gerado):?><div class="form-actions"><button class="button-primary" type="submit">📄 Gerar contrato em PDF</button></div><?php else:?><div class="document-actions"><a class="button-secondary" target="_blank" href="<?=htmlspecialchars((string)$j['arquivo_pdf'])?>">👁 Visualizar contrato gerado</a><a class="button-secondary" download href="<?=htmlspecialchars((string)$j['arquivo_pdf'])?>">⬇ Baixar contrato</a></div><?php endif;?></form></section>

<section class="juridico-card"><h2>Dados completos da empresa</h2><?php foreach($campos as $titulo=>$lista):?><h3><?=htmlspecialchars($titulo)?></h3><div class="readonly-data-grid"><?php foreach($lista as $rotulo=>$campo):?><div class="readonly-data-item"><span><?=htmlspecialchars($rotulo)?></span><strong><?=htmlspecialchars(juridico_formatar_documento($campo, $a[$campo] ?? null))?></strong></div><?php endforeach;?></div><?php endforeach;?></section>

<section class="juridico-card"><h2>Documentos do cadastro</h2><div class="document-list"><?php foreach(['contrato_social'=>'Contrato social','documento_responsavel'=>'Documento do responsável legal'] as $tipo=>$rotulo): $col=$tipo==='contrato_social'?'contrato_social_arquivo':'documento_identificacao_arquivo';?><div class="document-row"><strong><?=htmlspecialchars($rotulo)?></strong><?php if(juridico_documento_path($a[$col]??null)):?><div><a class="button-secondary button-small" target="_blank" href="<?=htmlspecialchars(juridico_documento_url($id,$tipo))?>">👁 Visualizar</a> <a class="button-secondary button-small" href="<?=htmlspecialchars(juridico_documento_url($id,$tipo,true))?>">⬇ Baixar</a></div><?php else:?><span>Não enviado</span><?php endif;?></div><?php endforeach;?></div></section>

<?php if($gerado):?><section class="juridico-card"><h2>Andamento no Solar</h2><form id="formSolar" enctype="multipart/form-data"><input type="hidden" name="empresa_id" value="<?=$id?>"><label>Número do processo FIPASE/Solar<input name="numero_processo" value="<?=htmlspecialchars((string)($j['numero_processo']??''))?>" required></label><?php if($processoInformado):?><label>Processo Solar finalizado (PDF)<input type="file" name="arquivo_processo_solar" accept="application/pdf" <?=$finalizado?'disabled':''?>></label><?php if(!empty($j['arquivo_processo_solar'])):?><p><a class="button-secondary" target="_blank" href="<?=htmlspecialchars((string)$j['arquivo_processo_solar'])?>">👁 Visualizar processo finalizado</a></p><?php endif;?><?php else:?><p class="field-help">Salve primeiro o número do processo. Depois, em novo acesso, será liberado o envio do PDF finalizado.</p><?php endif;?><div class="form-actions"><button class="button-primary" type="submit"><?=$processoInformado?'Salvar andamento':'Registrar envio ao Solar'?></button></div></form></section><?php endif;?>
</main>
<script>
async function enviar(form,url,mensagem){const f=document.getElementById('feedback');f.className='feedback';f.textContent=mensagem;try{const r=await fetch(url,{method:'POST',body:new FormData(form)});const t=await r.text();let d;try{d=JSON.parse(t)}catch(_){throw new Error(t||'Resposta vazia do servidor.')}f.className='feedback '+(d.ok?'ok':'err');f.textContent=d.msg;if(d.ok)setTimeout(()=>location.reload(),700)}catch(err){f.className='feedback err';f.textContent=err.message}}
const fg=document.getElementById('formGerar');if(fg&&!<?= $gerado?'true':'false' ?>)fg.addEventListener('submit',e=>{e.preventDefault();enviar(fg,'api/gerar.php','Gerando contrato e enviando os documentos ao Jurídico...')});
const fs=document.getElementById('formSolar');if(fs)fs.addEventListener('submit',e=>{e.preventDefault();enviar(fs,'api/salvar-processo.php','Salvando andamento...')});
</script></body></html>
