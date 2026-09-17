<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';
require_once __DIR__ . '/../../lib/EmailEventos.php';

guard_permissao('centro_tecnologia');

$usuario_id = (int)($usuario_id ?? $_SESSION['usuario_id'] ?? 0);
if ($usuario_id <= 0) {
    http_response_code(401);
    exit('Usuário não identificado. Faça login novamente.');
}

function moeda_para_float(string $valor): float {
    $valor = trim($valor);
    if ($valor === '') return 0.0;
    if (str_contains($valor, ',')) {
        $valor = str_replace('.', '', $valor);
        $valor = str_replace(',', '.', $valor);
    }
    return is_numeric($valor) ? round((float)$valor, 2) : 0.0;
}

$empresa_id = (int)($_GET['empresa_id'] ?? $_POST['empresa_id'] ?? 0);
if ($empresa_id <= 0) {
    http_response_code(400);
    exit('Empresa inválida.');
}

try {
    $stmt = db_inscricao()->prepare("SELECT id, nome_fantasia, cnpj FROM adesoes WHERE id = :id AND ct = 1 AND ativo = 1 LIMIT 1");
    $stmt->execute([':id' => $empresa_id]);
    $empresa = $stmt->fetch();
    if (!$empresa) {
        http_response_code(404);
        exit('Empresa não encontrada ou inativa.');
    }

    $stmt = db_inscricao()->query("SELECT id, nome FROM ct_tipos_servico WHERE ativo = 1 ORDER BY ordem ASC, nome ASC");
    $tipos_servico = $stmt->fetchAll();
} catch (PDOException $e) {
    http_response_code(500);
    exit('Erro ao carregar os dados do formulário.');
}

$erro = '';
$sucesso = false;
$data_servico = $_POST['data_servico'] ?? date('Y-m-d');
$tipo_servico_id = (int)($_POST['tipo_servico_id'] ?? 0);
$descricao = trim($_POST['descricao'] ?? '');
$valor_tabela_texto = $_POST['valor_tabela'] ?? '';
$valor_cobrado_texto = $_POST['valor_cobrado'] ?? '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $valor_tabela = moeda_para_float($valor_tabela_texto);
    $valor_cobrado = moeda_para_float($valor_cobrado_texto);

    if (!$data_servico || !DateTime::createFromFormat('Y-m-d', $data_servico)) {
        $erro = 'Informe uma data válida.';
    } elseif ($tipo_servico_id <= 0) {
        $erro = 'Selecione o tipo de serviço.';
    } elseif ($valor_tabela <= 0) {
        $erro = 'Informe um valor de tabela válido.';
    } elseif ($valor_cobrado <= 0) {
        $erro = 'Informe um valor cobrado válido.';
    } elseif ($valor_cobrado > $valor_tabela) {
        $erro = 'O valor cobrado não pode ser maior que o valor de tabela.';
    }

    if (!$erro) {
        try {
            $stmt = db_inscricao()->prepare("SELECT id, nome FROM ct_tipos_servico WHERE id = :id AND ativo = 1 LIMIT 1");
            $stmt->execute([':id' => $tipo_servico_id]);
            $tipo = $stmt->fetch();
            if (!$tipo) {
                throw new RuntimeException('Tipo de serviço inválido.');
            }

            $valor_desconto = round($valor_tabela - $valor_cobrado, 2);
            $pdo = db_inscricao();
            $pdo->beginTransaction();

            $ins = $pdo->prepare("INSERT INTO ct_servicos
                (empresa_id, tipo_servico_id, data_servico, descricao, valor_tabela, valor_cobrado, valor_desconto, status, registrado_por)
                VALUES (:empresa, :tipo, :data, :descricao, :tabela, :cobrado, :desconto, 'A', :usuario)");
            $ins->execute([
                ':empresa' => $empresa_id,
                ':tipo' => $tipo_servico_id,
                ':data' => $data_servico,
                ':descricao' => $descricao !== '' ? $descricao : null,
                ':tabela' => $valor_tabela,
                ':cobrado' => $valor_cobrado,
                ':desconto' => $valor_desconto,
                ':usuario' => $usuario_id,
            ]);
            $servico_id = (int)$pdo->lastInsertId();

            $dados_novos = json_encode([
                'empresa_id' => $empresa_id,
                'tipo_servico_id' => $tipo_servico_id,
                'tipo_servico' => $tipo['nome'],
                'data_servico' => $data_servico,
                'descricao' => $descricao,
                'valor_tabela' => $valor_tabela,
                'valor_cobrado' => $valor_cobrado,
                'valor_desconto' => $valor_desconto,
                'status' => 'A',
            ], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);

            $hist = $pdo->prepare("INSERT INTO ct_servicos_historico
                (servico_id, empresa_id, usuario_id, acao, descricao_acao, dados_novos)
                VALUES (:servico, :empresa, :usuario, 'criacao', :descricao, :dados)");
            $hist->execute([
                ':servico' => $servico_id,
                ':empresa' => $empresa_id,
                ':usuario' => $usuario_id,
                ':descricao' => 'Serviço criado',
                ':dados' => $dados_novos,
            ]);

            $pdo->commit();
            Auditoria::registrar($usuario_id, 'ct_servico_registrado', 'centro_tecnologia', "Serviço #{$servico_id} registrado para {$empresa['nome_fantasia']}: {$tipo['nome']}");
            $sucesso = true;

            EmailEventos::disparar('ct_servico_registrado', [
                'empresa' => (string)$empresa['nome_fantasia'],
                'tipo_servico' => (string)$tipo['nome'],
                'data_servico' => date('d/m/Y', strtotime($data_servico)),
                'valor_tabela' => 'R$ ' . number_format($valor_tabela, 2, ',', '.'),
                'valor_cobrado' => 'R$ ' . number_format($valor_cobrado, 2, ',', '.'),
                'economia' => 'R$ ' . number_format($valor_desconto, 2, ',', '.'),
                'usuario' => (string)$usuario_logado['nome'],
                'data_hora' => date('d/m/Y H:i'),
                'link' => BASE_URL . '/modulos/centro_tecnologia/servicos.php?empresa_id=' . $empresa_id,
            ]);
        } catch (Throwable $e) {
            if (isset($pdo) && $pdo->inTransaction()) {
                $pdo->rollBack();
            }
            error_log('Centro Tecnologia - erro ao registrar serviço: ' . $e->getMessage());
            $erro = 'Erro ao registrar serviço.';
        }
    }
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Novo Serviço — Centro de Tecnologia</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body>
  <div class="dash-topbar">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde">
    <div class="topbar-right"><span><?= htmlspecialchars($usuario_logado['nome']) ?></span><a href="<?= BASE_URL ?>/logout.php">Sair</a></div>
  </div>
  <div class="container">
    <h1>💻 Novo Serviço</h1>
    <div class="info-box"><strong>Empresa:</strong> <?= htmlspecialchars($empresa['nome_fantasia']) ?> (CNPJ: <?= htmlspecialchars($empresa['cnpj']) ?>)</div>
    <?php if ($erro): ?><div class="msg msg-erro"><?= htmlspecialchars($erro) ?></div><?php endif; ?>
    <?php if ($sucesso): ?>
      <div class="msg msg-sucesso">✅ Serviço registrado com sucesso!</div>
      <div  class="u-5aefd32f"><a href="servicos.php?empresa_id=<?= $empresa_id ?>" class="btn btn-primary"  data-css-class="u-45a533ca">📋 Ver histórico</a></div>
    <?php else: ?>
      <form method="POST" class="form-card" id="form-servico">
        <input type="hidden" name="empresa_id" value="<?= $empresa_id ?>">
        <div class="form-group"><label for="data_servico">Data do Serviço *</label><input type="date" id="data_servico" name="data_servico" value="<?= htmlspecialchars($data_servico) ?>" required></div>
        <div class="form-group">
          <label for="tipo_servico_id">Tipo de Serviço *</label>
          <select id="tipo_servico_id" name="tipo_servico_id" required>
            <option value="">Selecione...</option>
            <?php foreach ($tipos_servico as $tipo): ?>
              <option value="<?= (int)$tipo['id'] ?>" <?= $tipo_servico_id === (int)$tipo['id'] ? 'selected' : '' ?>><?= htmlspecialchars($tipo['nome']) ?></option>
            <?php endforeach; ?>
          </select>
        </div>
        <div class="form-group"><label for="descricao">Descrição</label><textarea id="descricao" name="descricao" placeholder="Detalhes do serviço prestado"><?= htmlspecialchars($descricao) ?></textarea></div>
        <div class="form-group"><label for="valor_tabela">Valor de tabela (R$) *</label><input type="text" inputmode="decimal" id="valor_tabela" name="valor_tabela" value="<?= htmlspecialchars($valor_tabela_texto) ?>" placeholder="0,00" required><small class="ajuda">Digite o valor original de tabela.</small></div>
        <div class="form-group"><label for="valor_cobrado">Valor cobrado do cliente (R$) *</label><input type="text" inputmode="decimal" id="valor_cobrado" name="valor_cobrado" value="<?= htmlspecialchars($valor_cobrado_texto) ?>" placeholder="0,00" required><small class="ajuda">O desconto usual é de 10%, mas informe o valor realmente cobrado.</small></div>
        <div class="calculo"><p><strong>Desconto concedido:</strong> R$ <span id="valor_desconto">0,00</span></p><p><strong>Valor pago pela empresa:</strong> R$ <span id="valor_pago">0,00</span></p></div>
        <div class="form-footer"><a href="index.php" class="btn btn-secondary">← Voltar para a lista</a><button type="submit" class="btn btn-primary u-6ec9b2c5" >✓ Registrar Serviço</button></div>
      </form>
    <?php endif; ?>
  </div>
<script>
function numeroMoeda(valor) {
  valor = String(valor || '').trim();
  if (!valor) return 0;
  if (valor.includes(',')) valor = valor.replace(/\./g, '').replace(',', '.');
  const n = Number(valor);
  return Number.isFinite(n) ? n : 0;
}
function formatarMoeda(input) {
  const n = numeroMoeda(input.value);
  if (!input.value.trim() || n <= 0) return;
  input.value = n.toLocaleString('pt-BR', {minimumFractionDigits:2, maximumFractionDigits:2});
}
function calcularDesconto() {
  const tabela = numeroMoeda(document.getElementById('valor_tabela').value);
  const cobrado = numeroMoeda(document.getElementById('valor_cobrado').value);
  const desconto = Math.max(tabela - cobrado, 0);
  document.getElementById('valor_desconto').textContent = desconto.toLocaleString('pt-BR', {minimumFractionDigits:2, maximumFractionDigits:2});
  document.getElementById('valor_pago').textContent = cobrado.toLocaleString('pt-BR', {minimumFractionDigits:2, maximumFractionDigits:2});
}
['valor_tabela','valor_cobrado'].forEach(id => {
  const campo = document.getElementById(id);
  campo.addEventListener('input', calcularDesconto);
  campo.addEventListener('blur', () => { formatarMoeda(campo); calcularDesconto(); });
});
calcularDesconto();
</script>
</body>
</html>
