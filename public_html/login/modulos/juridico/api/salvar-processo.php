<?php
declare(strict_types=1);
require_once __DIR__ . '/../../../auth/guard.php';
require_once __DIR__ . '/../../../lib/Auditoria.php';
require_once __DIR__ . '/../../../lib/EmailEventos.php';
guard_permissao('juridico', true);
try{
 $empresaId=(int)($_POST['empresa_id']??0);$numero=trim((string)($_POST['numero_processo']??''));if(!$empresaId||$numero==='')throw new RuntimeException('Informe o número do processo FIPASE/Solar.');
 $stmt=db()->prepare('SELECT * FROM juridico_contratos WHERE empresa_id=:id LIMIT 1');$stmt->execute([':id'=>$empresaId]);$j=$stmt->fetch();if(!$j||empty($j['arquivo_pdf']))throw new RuntimeException('O contrato precisa ser gerado antes do andamento Solar.');
 $arquivo=null;if(isset($_FILES['arquivo_processo_solar'])&&$_FILES['arquivo_processo_solar']['error']!==UPLOAD_ERR_NO_FILE){if($_FILES['arquivo_processo_solar']['error']!==UPLOAD_ERR_OK)throw new RuntimeException('Falha no envio do PDF.');if($_FILES['arquivo_processo_solar']['size']>20*1024*1024)throw new RuntimeException('O PDF deve ter no máximo 20 MB.');$finfo=new finfo(FILEINFO_MIME_TYPE);if($finfo->file($_FILES['arquivo_processo_solar']['tmp_name'])!=='application/pdf')throw new RuntimeException('Envie um PDF válido.');$dir=dirname(__DIR__,3).'/uploads/juridico';if(!is_dir($dir)&&!mkdir($dir,0755,true))throw new RuntimeException('Pasta indisponível.');$nome='Processo_Solar_'.$empresaId.'_'.date('Ymd_His').'.pdf';if(!move_uploaded_file($_FILES['arquivo_processo_solar']['tmp_name'],$dir.'/'.$nome))throw new RuntimeException('Não foi possível armazenar o PDF.');$arquivo=BASE_URL.'/uploads/juridico/'.$nome;}
 if($arquivo){db()->prepare("UPDATE juridico_contratos SET numero_processo=:p,status='concluido',arquivo_processo_solar=:a,data_conclusao=NOW(),atualizado_por=:u WHERE empresa_id=:id")->execute([':p'=>$numero,':a'=>$arquivo,':u'=>$usuario_logado['id'],':id'=>$empresaId]);$acao='juridico_processo_concluido';$msg='Processo Solar finalizado e contrato concluído.';}else{db()->prepare("UPDATE juridico_contratos SET numero_processo=:p,status='enviado_solar',data_envio_solar=COALESCE(data_envio_solar,NOW()),atualizado_por=:u WHERE empresa_id=:id")->execute([':p'=>$numero,':u'=>$usuario_logado['id'],':id'=>$empresaId]);$acao='juridico_enviado_solar';$msg='Número do processo salvo. Andamento alterado para Enviado ao Solar.';}
 Auditoria::registrar((int)$usuario_logado['id'],$acao,'juridico',"Atualizou processo Solar da empresa #{$empresaId}");

 $empresaStmt = db_inscricao()->prepare("SELECT nome_fantasia,cnpj FROM adesoes WHERE id=:id LIMIT 1");
 $empresaStmt->execute([':id'=>$empresaId]);
 $empresa = $empresaStmt->fetch() ?: [];

 $evento = $arquivo ? 'juridico_processo_finalizado' : 'juridico_enviado_solar';
 EmailEventos::disparar($evento,[
   'empresa'=>(string)($empresa['nome_fantasia']??''),
   'cnpj'=>(string)($empresa['cnpj']??''),
   'numero_contrato'=>(string)($j['numero_contrato']??''),
   'numero_processo'=>$numero,
   'usuario'=>(string)$usuario_logado['nome'],
   'data_hora'=>date('d/m/Y H:i'),
   'link'=>BASE_URL.'/modulos/juridico/contrato.php?empresa_id='.$empresaId,
 ]);

 json_out(true,$msg);
}catch(Throwable $e){error_log('Salvar processo Solar: '.$e->getMessage());json_out(false,$e->getMessage());}
