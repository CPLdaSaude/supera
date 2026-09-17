<?php
require_once __DIR__ . '/../../../auth/guard.php';
require_once __DIR__ . '/../../../lib/Auditoria.php';
require_once __DIR__ . '/../../../lib/EmailEventos.php';
guard_permissao('juridico', true);
try {
 $empresaId=(int)($_POST['empresa_id']??0); if(!$empresaId) throw new RuntimeException('Empresa inválida.');
 $numero=trim((string)($_POST['numero_contrato']??'')); $data=trim((string)($_POST['data_contrato']??'')); $processo=trim((string)($_POST['numero_processo']??'')); $status=trim((string)($_POST['status']??'rascunho')); $obs=trim((string)($_POST['observacoes']??''));
 if($numero===''||$data==='') throw new RuntimeException('Informe o número e a data do contrato.');
 $permitidos=['aguardando_juridico','rascunho','gerado','enviado_solar','assinado','concluido','cancelado']; if(!in_array($status,$permitidos,true)) throw new RuntimeException('Status inválido.');
 $stmt=db_inscricao()->prepare("SELECT nome_fantasia FROM adesoes WHERE id=:id AND supera_vinculo='nao'");$stmt->execute([':id'=>$empresaId]);$empresa=$stmt->fetch();if(!$empresa)throw new RuntimeException('Empresa não encontrada.');
 $arquivo=null;
 if(isset($_FILES['arquivo_assinado'])&&$_FILES['arquivo_assinado']['error']!==UPLOAD_ERR_NO_FILE){
  if($_FILES['arquivo_assinado']['error']!==UPLOAD_ERR_OK)throw new RuntimeException('Falha no envio do PDF.');
  if($_FILES['arquivo_assinado']['size']>15*1024*1024)throw new RuntimeException('O PDF deve ter no máximo 15 MB.');
  $finfo=new finfo(FILEINFO_MIME_TYPE);if($finfo->file($_FILES['arquivo_assinado']['tmp_name'])!=='application/pdf')throw new RuntimeException('Envie um arquivo PDF válido.');
  $dir=dirname(__DIR__,3).'/uploads/juridico';if(!is_dir($dir)&&!mkdir($dir,0755,true))throw new RuntimeException('Não foi possível criar a pasta de contratos.');
  $nome='contrato_'.$empresaId.'_'.date('Ymd_His').'.pdf';if(!move_uploaded_file($_FILES['arquivo_assinado']['tmp_name'],$dir.'/'.$nome))throw new RuntimeException('Não foi possível armazenar o PDF.');
  $arquivo=BASE_URL.'/uploads/juridico/'.$nome; $status='assinado';
 }
 $pdo=db();$pdo->beginTransaction();
 $stmt=$pdo->prepare('SELECT id,arquivo_pdf FROM juridico_contratos WHERE empresa_id=:id FOR UPDATE');$stmt->execute([':id'=>$empresaId]);$atual=$stmt->fetch();
 if($atual){$sql='UPDATE juridico_contratos SET numero_contrato=:n,numero_processo=:p,data_contrato=:d,status=:s,observacoes=:o,atualizado_por=:u'.($arquivo?',arquivo_pdf=:a,data_assinatura_empresa=CURDATE()':'').' WHERE empresa_id=:id';$pa=[':n'=>$numero,':p'=>$processo?:null,':d'=>$data,':s'=>$status,':o'=>$obs?:null,':u'=>$usuario_logado['id'],':id'=>$empresaId];if($arquivo)$pa[':a']=$arquivo;$pdo->prepare($sql)->execute($pa);}else{$pdo->prepare('INSERT INTO juridico_contratos(empresa_id,numero_contrato,numero_processo,data_contrato,status,observacoes,arquivo_pdf,criado_por,atualizado_por) VALUES(:id,:n,:p,:d,:s,:o,:a,:u,:u)')->execute([':id'=>$empresaId,':n'=>$numero,':p'=>$processo?:null,':d'=>$data,':s'=>$status,':o'=>$obs?:null,':a'=>$arquivo,':u'=>$usuario_logado['id']]);}
 if(in_array($status,['assinado','concluido'],true)) db_inscricao()->prepare('UPDATE adesoes SET contrato_gerado=1 WHERE id=:id')->execute([':id'=>$empresaId]);
 $pdo->commit();Auditoria::registrar((int)$usuario_logado['id'],'juridico_contrato_salvo','juridico',"Atualizou contrato da empresa #{$empresaId}");
 if($arquivo)EmailEventos::disparar('juridico_contrato_assinado',['empresa'=>$empresa['nome_fantasia'],'numero_contrato'=>$numero,'link'=>BASE_URL.'/modulos/juridico/contrato.php?empresa_id='.$empresaId]);
 json_out(true,'Andamento jurídico salvo com sucesso.');
} catch(Throwable $e){if(isset($pdo)&&$pdo->inTransaction())$pdo->rollBack();error_log($e->getMessage());json_out(false,$e->getMessage());}
