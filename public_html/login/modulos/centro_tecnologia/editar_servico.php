<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';
guard_permissao('centro_tecnologia');

function moeda_para_float(string $valor): float {
    $valor = trim($valor);
    if ($valor === '') return 0.0;
    if (str_contains($valor, ',')) $valor = str_replace(',', '.', str_replace('.', '', $valor));
    return is_numeric($valor) ? round((float)$valor, 2) : 0.0;
}

$servico_id = (int)($_GET['id'] ?? $_POST['id'] ?? 0);
if ($servico_id <= 0) { http_response_code(400); exit('Serviço inválido.'); }

try {
    $stmt = db_inscricao()->prepare("SELECT s.*, a.nome_fantasia, a.cnpj, t.nome AS tipo_nome
        FROM ct_servicos s
        JOIN adesoes a ON a.id = s.empresa_id
        JOIN ct_tipos_servico t ON t.id = s.tipo_servico_id
        WHERE s.id = :id LIMIT 1");
    $stmt->execute([':id' => $servico_id]);
    $servico = $stmt->fetch();
    if (!$servico) { http_response_code(404); exit('Serviço não encontrado.'); }
    if ($servico['status'] === 'C') { exit('Serviço cancelado não pode ser editado.'); }
    $tipos = db_inscricao()->query("SELECT id, nome FROM ct_tipos_servico WHERE ativo = 1 OR id = " . (int)$servico['tipo_servico_id'] . " ORDER BY ordem, nome")->fetchAll();
} catch (PDOException $e) { http_response_code(500); exit('Erro ao carregar o serviço.'); }

$erro = '';
$data_servico = $_POST['data_servico'] ?? $servico['data_servico'];
$tipo_servico_id = (int)($_POST['tipo_servico_id'] ?? $servico['tipo_servico_id']);
$descricao = $_POST['descricao'] ?? ($servico['descricao'] ?? '');
$valor_tabela_texto = $_POST['valor_tabela'] ?? number_format((float)$servico['valor_tabela'], 2, ',', '.');
$valor_cobrado_texto = $_POST['valor_cobrado'] ?? number_format((float)$servico['valor_cobrado'], 2, ',', '.');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $valor_tabela = moeda_para_float($valor_tabela_texto);
    $valor_cobrado = moeda_para_float($valor_cobrado_texto);
    if (!$data_servico || !DateTime::createFromFormat('Y-m-d', $data_servico)) $erro = 'Informe uma data válida.';
    elseif ($tipo_servico_id <= 0) $erro = 'Selecione o tipo de serviço.';
    elseif ($valor_tabela <= 0) $erro = 'Informe um valor de tabela válido.';
    elseif ($valor_cobrado <= 0) $erro = 'Informe um valor cobrado válido.';
    elseif ($valor_cobrado > $valor_tabela) $erro = 'O valor cobrado não pode ser maior que o valor de tabela.';

    if (!$erro) {
        try {
            $pdo = db_inscricao();
            $pdo->beginTransaction();
            $antes = json_encode($servico, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
            $valor_desconto = round($valor_tabela - $valor_cobrado, 2);
            $up = $pdo->prepare("UPDATE ct_servicos SET tipo_servico_id=:tipo, data_servico=:data, descricao=:descricao,
                valor_tabela=:tabela, valor_cobrado=:cobrado, valor_desconto=:desconto, atualizado_em=NOW() WHERE id=:id AND status='A'");
            $up->execute([
                ':tipo'=>$tipo_servico_id, ':data'=>$data_servico, ':descricao'=>trim($descricao) !== '' ? trim($descricao) : null,
                ':tabela'=>$valor_tabela, ':cobrado'=>$valor_cobrado, ':desconto'=>$valor_desconto, ':id'=>$servico_id
            ]);
            if ($up->rowCount() < 1) throw new RuntimeException('Nenhum registro atualizado.');
            $depois = json_encode([
                'tipo_servico_id'=>$tipo_servico_id, 'data_servico'=>$data_servico, 'descricao'=>trim($descricao),
                'valor_tabela'=>$valor_tabela, 'valor_cobrado'=>$valor_cobrado, 'valor_desconto'=>$valor_desconto, 'status'=>'A'
            ], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
            $hist = $pdo->prepare("INSERT INTO ct_servicos_historico
                (servico_id, empresa_id, usuario_id, acao, descricao_acao, dados_anteriores, dados_novos)
                VALUES (:servico,:empresa,:usuario,'edicao','Serviço editado',:antes,:depois)");
            $hist->execute([':servico'=>$servico_id, ':empresa'=>$servico['empresa_id'], ':usuario'=>$usuario_logado['id'], ':antes'=>$antes, ':depois'=>$depois]);
            $pdo->commit();
            Auditoria::registrar($usuario_logado['id'], 'ct_servico_editado', 'centro_tecnologia', "Serviço #{$servico_id} editado para {$servico['nome_fantasia']}");
            header('Location: servicos.php?empresa_id=' . (int)$servico['empresa_id'] . '&msg=editado');
            exit;
        } catch (Throwable $e) {
            if (isset($pdo) && $pdo->inTransaction()) $pdo->rollBack();
            $erro = 'Erro ao atualizar serviço.';
        }
    }
}
?>
<!DOCTYPE html>
<html lang="pt-BR"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><meta name="robots" content="noindex, nofollow"><title>Editar Serviço — Centro de Tecnologia</title>
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin><link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet"><link rel="stylesheet" href="/styles/styles.css">
</head><body>
<div class="dash-topbar"><img src="/assets/logo3color.webp" alt="Polo da Saúde"><div class="topbar-right"><span><?= htmlspecialchars($usuario_logado['nome']) ?></span><a href="<?= BASE_URL ?>/logout.php">Sair</a></div></div>
<div class="container"><h1>✏️ Editar Serviço</h1><div class="info-box"><strong>Empresa:</strong> <?= htmlspecialchars($servico['nome_fantasia']) ?> (CNPJ: <?= htmlspecialchars($servico['cnpj']) ?>)</div>
<?php if($erro):?><div class="msg msg-erro"><?= htmlspecialchars($erro) ?></div><?php endif;?>
<form method="POST" class="form-card"><input type="hidden" name="id" value="<?= $servico_id ?>">
<div class="form-group"><label for="data_servico">Data do Serviço *</label><input type="date" id="data_servico" name="data_servico" value="<?= htmlspecialchars($data_servico) ?>" required></div>
<div class="form-group"><label for="tipo_servico_id">Tipo de Serviço *</label><select id="tipo_servico_id" name="tipo_servico_id" required><option value="">Selecione...</option><?php foreach($tipos as $tipo):?><option value="<?= (int)$tipo['id'] ?>" <?= $tipo_servico_id===(int)$tipo['id']?'selected':'' ?>><?= htmlspecialchars($tipo['nome']) ?></option><?php endforeach;?></select></div>
<div class="form-group"><label for="descricao">Descrição</label><textarea id="descricao" name="descricao"><?= htmlspecialchars($descricao) ?></textarea></div>
<div class="form-group"><label for="valor_tabela">Valor de tabela (R$) *</label><input type="text" inputmode="decimal" id="valor_tabela" name="valor_tabela" value="<?= htmlspecialchars($valor_tabela_texto) ?>" required></div>
<div class="form-group"><label for="valor_cobrado">Valor cobrado do cliente (R$) *</label><input type="text" inputmode="decimal" id="valor_cobrado" name="valor_cobrado" value="<?= htmlspecialchars($valor_cobrado_texto) ?>" required><small class="ajuda">O desconto usual é de 10%, mas informe o valor realmente cobrado.</small></div>
<div class="calculo"><p><strong>Desconto concedido:</strong> R$ <span id="valor_desconto">0,00</span></p><p><strong>Valor pago:</strong> R$ <span id="valor_pago">0,00</span></p></div>
<div class="form-footer"><a class="btn btn-secondary" href="servicos.php?empresa_id=<?= (int)$servico['empresa_id'] ?>">Cancelar</a><button class="btn btn-primary" type="submit">Salvar alterações</button></div></form></div>
<script>
function numeroMoeda(v){v=String(v||'').trim();if(!v)return 0;if(v.includes(','))v=v.replace(/\./g,'').replace(',','.');const n=Number(v);return Number.isFinite(n)?n:0}function formatar(c){const n=numeroMoeda(c.value);if(c.value.trim()&&n>0)c.value=n.toLocaleString('pt-BR',{minimumFractionDigits:2,maximumFractionDigits:2})}function calc(){const t=numeroMoeda(document.getElementById('valor_tabela').value),c=numeroMoeda(document.getElementById('valor_cobrado').value);document.getElementById('valor_desconto').textContent=Math.max(t-c,0).toLocaleString('pt-BR',{minimumFractionDigits:2,maximumFractionDigits:2});document.getElementById('valor_pago').textContent=c.toLocaleString('pt-BR',{minimumFractionDigits:2,maximumFractionDigits:2})}['valor_tabela','valor_cobrado'].forEach(id=>{const c=document.getElementById(id);c.addEventListener('input',calc);c.addEventListener('blur',()=>{formatar(c);calc()})});calc();
</script></body></html>
