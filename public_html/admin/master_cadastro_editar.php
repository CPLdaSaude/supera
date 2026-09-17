<?php
// ============================================================
//  ADMIN/MASTER_CADASTRO.PHP — Gerenciamento de Cadastros
//  Caminho: public_html/login/admin/master_cadastro.php
// ============================================================

require_once __DIR__ . '/../auth/guard.php';
require_once __DIR__ . '/../lib/Auditoria.php';
require_once __DIR__ . '/../lib/EmailEventos.php';

// Verifica se é Master
if (!$usuario_logado['is_master']) {
    http_response_code(403);
    exit('Acesso negado. Apenas Masters podem acessar esta página.');
}

function db_adesoes(): PDO { return db_inscricao(); }

// Função para formatar CNPJ
function formatarCNPJ($cnpj) {
    $cnpj = preg_replace('/\D/', '', $cnpj);
    if (strlen($cnpj) !== 14) return $cnpj;
    return substr($cnpj, 0, 2) . '.' . substr($cnpj, 2, 3) . '.' . substr($cnpj, 5, 3) . '/' . substr($cnpj, 8, 4) . '-' . substr($cnpj, 12, 2);
}

$adesao_id = (int)($_GET['id'] ?? 0);
$adesao = null;
$erro = '';
$sucesso = false;
$avisoEmail = '';

// Carrega dados da adesão
if ($adesao_id > 0) {
    try {
        $stmt = db_adesoes()->prepare("SELECT * FROM adesoes WHERE id = :id LIMIT 1");
        $stmt->execute([':id' => (int)$adesao_id]);
        $adesao = $stmt->fetch();
        if (!$adesao) {
            $erro = 'Adesão não encontrada.';
        }
    } catch (PDOException $e) {
        $erro = 'Erro ao carregar adesão.';
    }
}

// Processa POST para salvar alterações
if ($_SERVER['REQUEST_METHOD'] === 'POST' && $adesao_id > 0) {
    try {
        $campos = [
            'nome_fantasia', 'sem_cnpj', 'cnpj', 'razao_social', 'endereco', 'numero', 'complemento',
            'bairro', 'cidade', 'estado', 'cep', 'rep_nome', 'rep_estado_civil', 'rep_cargo', 'rep_rg',
            'rep_cpf', 'rep_celular', 'rep_email', 'adm_nome', 'adm_email', 'adm_celular', 'fin_nome',
            'fin_email', 'fin_celular', 'supera_vinculo', 'ativo', 'ct', 'plano', 'dados_conferidos',
            'contrato_gerado', 'val_cnpj', 'motivo_rejeicao'
        ];

        $dadosConferidosAntes = !empty($adesao['dados_conferidos']);
        $updates = [];
        $params = [':id' => (int)$adesao_id];
        foreach (['sem_cnpj','ativo','ct','dados_conferidos','contrato_gerado'] as $booleano) {
            $_POST[$booleano] = isset($_POST[$booleano]) ? 1 : 0;
        }

        foreach ($campos as $campo) {
            if (isset($_POST[$campo])) {
                $valor = $_POST[$campo];
                
                // Tratamento especial para campos booleanos
                if (in_array($campo, ['sem_cnpj', 'ativo', 'ct', 'dados_conferidos', 'contrato_gerado'], true)) {
                    $valor = $valor ? 1 : 0;
                }
                
                // Tratamento para campos vazios
                if ($valor === '' && in_array($campo, ['cnpj', 'razao_social', 'complemento', 'plano'])) {
                    $valor = null;
                }
                
                $updates[] = "$campo = :$campo";
                $params[":$campo"] = $valor;
            }
        }

        if (!empty($updates)) {
            $sql = "UPDATE adesoes SET " . implode(', ', $updates) . " WHERE id = :id";
            $stmt = db_adesoes()->prepare($sql);
            $stmt->execute($params);

            if (!empty($_POST['dados_conferidos'])) {
                db_adesoes()->prepare("UPDATE adesoes SET data_conferencia = COALESCE(data_conferencia, NOW()) WHERE id = :id")->execute([':id'=>(int)$adesao_id]);
            }

            Auditoria::registrar($_SESSION['usuario_id'], 'master_cadastro_editado', 'master_cadastro',
                "Master editou cadastro da adesão #$adesao_id");

            $sucesso = true;

            $dadosConferidosDepois = !empty($_POST['dados_conferidos']);
            if (!$dadosConferidosAntes && $dadosConferidosDepois) {
                $gatilho = (($_POST['supera_vinculo'] ?? $adesao['supera_vinculo']) === 'sim')
                    ? 'master_conferencia_aprovada_supera'
                    : 'master_conferencia_aprovada_juridico';
                $resultadoEmail = EmailEventos::disparar($gatilho, [
                    'empresa' => (string)($_POST['nome_fantasia'] ?? $adesao['nome_fantasia']),
                    'razao_social' => (string)($_POST['razao_social'] ?? $adesao['razao_social'] ?? ''),
                    'cnpj' => (string)($_POST['cnpj'] ?? $adesao['cnpj'] ?? ''),
                    'usuario' => (string)$usuario_logado['nome'],
                    'data_hora' => date('d/m/Y H:i'),
                    'link' => $gatilho === 'master_conferencia_aprovada_supera'
                        ? BASE_URL . '/modulos/conferencia/'
                        : BASE_URL . '/modulos/juridico/'
                ]);
                if (!empty($resultadoEmail['falhas'])) {
                    $avisoEmail = 'Os dados foram salvos, mas houve falha em uma ou mais comunicações por e-mail.';
                }
            }
            
            // Recarrega os dados
            $stmt = db_adesoes()->prepare("SELECT * FROM adesoes WHERE id = :id LIMIT 1");
            $stmt->execute([':id' => (int)$adesao_id]);
            $adesao = $stmt->fetch();
        }
    } catch (PDOException $e) {
        $erro = 'Erro ao salvar alterações: ' . $e->getMessage();
    }
}

Auditoria::registrar($_SESSION['usuario_id'], 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro');
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Editar cadastro — Polo da Saúde</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body>

<!-- ── Topbar ──────────────────────────────────────────────── -->
<header class="dash-topbar">
  <a href="<?= BASE_URL ?>/dashboard.php">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130" height="40">
  </a>
  <div class="topbar-right">
    <a href="<?= BASE_URL ?>/admin/master_cadastro.php" class="button-secondary"  data-css-class="u-517252cd">
      ← Cadastros
    </a>
    <a href="<?= BASE_URL ?>/logout.php" class="button-secondary"  data-css-class="u-517252cd">
      Sair
    </a>
  </div>
</header>

<!-- ── Container ────────────────────────────────────────────── -->
<div class="page-container master-cadastro-page">

  <!-- Conteúdo Principal -->
  <main class="page-main master-edit-main">

    <?php if ($adesao_id <= 0 || $erro): ?>
      <div class="empty-state">
        <p  class="u-02be1748">📋</p>
        <p><strong><?= $erro ?: 'Cadastro inválido.' ?></strong></p>
      </div>
    <?php else: ?>

      <div class="page-header">
        <h1>Master Cadastro</h1>
        <p>Edite todos os dados da empresa #<?= $adesao['id'] ?></p>
      </div>

      <?php if ($sucesso): ?>
        <div class="msg msg-sucesso">✓ Alterações salvas com sucesso!</div>
      <?php endif; ?>
      <?php if ($avisoEmail): ?>
        <div class="msg msg-aviso"><?= htmlspecialchars($avisoEmail) ?></div>
      <?php endif; ?>

      <form method="POST" class="form-card" enctype="multipart/form-data">
        <input type="hidden" name="ct" value="0"><input type="hidden" name="ativo" value="0">

        <!-- Dados da Empresa -->
        <div class="form-section">
          <div class="form-section-title">Dados da Empresa</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="nome_fantasia">Nome Fantasia *</label>
              <input type="text" id="nome_fantasia" name="nome_fantasia" value="<?= htmlspecialchars($adesao['nome_fantasia']) ?>" required>
            </div>
            <div class="form-group checkbox">
              <input type="checkbox" id="sem_cnpj" name="sem_cnpj" <?= $adesao['sem_cnpj'] ? 'checked' : '' ?>>
              <label for="sem_cnpj">Sem CNPJ</label>
            </div>
            <div class="form-group">
              <label for="cnpj">CNPJ</label>
              <div class="input-action-row">
                <input type="text" id="cnpj" name="cnpj" value="<?= htmlspecialchars($adesao['cnpj'] ?? '') ?>">
                <button type="button" class="button-secondary" id="btnConsultarCnpj">🔍 Validar CNPJ</button>
              </div>
              <small id="cnpjApiStatus" class="field-help">Consulte a Receita para comparar os dados.</small>
            </div>
            <div class="form-group">
              <label for="razao_social">Razão Social</label>
              <input type="text" id="razao_social" name="razao_social" value="<?= htmlspecialchars($adesao['razao_social'] ?? '') ?>">
              <div id="cnpjConfirmacao" class="cnpj-confirmacao" hidden>
                <strong>Razão social retornada:</strong> <span id="razaoSocialApi">—</span>
                <div class="cnpj-confirmacao-acoes">
                  <button type="button" class="button-primary" data-cnpj-valor="1">✓ Confere e usar razão social</button>
                  <button type="button" class="button-danger" data-cnpj-valor="2">✗ Não confere</button>
                </div>
              </div>
              <input type="hidden" id="val_cnpj" name="val_cnpj" value="<?= htmlspecialchars((string)($adesao['val_cnpj'] ?? '')) ?>">
            </div>
          </div>
        </div>

        <!-- Endereço -->
        <div class="form-section">
          <div class="form-section-title">Endereço</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="endereco">Endereço *</label>
              <input type="text" id="endereco" name="endereco" value="<?= htmlspecialchars($adesao['endereco']) ?>" required>
            </div>
            <div class="form-group">
              <label for="numero">Número *</label>
              <input type="text" id="numero" name="numero" value="<?= htmlspecialchars($adesao['numero']) ?>" required>
            </div>
            <div class="form-group">
              <label for="complemento">Complemento</label>
              <input type="text" id="complemento" name="complemento" value="<?= htmlspecialchars($adesao['complemento'] ?? '') ?>">
            </div>
            <div class="form-group">
              <label for="bairro">Bairro *</label>
              <input type="text" id="bairro" name="bairro" value="<?= htmlspecialchars($adesao['bairro']) ?>" required>
            </div>
            <div class="form-group">
              <label for="cidade">Cidade *</label>
              <input type="text" id="cidade" name="cidade" value="<?= htmlspecialchars($adesao['cidade']) ?>" required>
            </div>
            <div class="form-group">
              <label for="estado">Estado *</label>
              <input type="text" id="estado" name="estado" value="<?= htmlspecialchars($adesao['estado']) ?>" maxlength="2" required>
            </div>
            <div class="form-group">
              <label for="cep">CEP *</label>
              <input type="text" id="cep" name="cep" value="<?= htmlspecialchars($adesao['cep']) ?>" required>
            </div>
          </div>
        </div>

        <!-- Representante Legal -->
        <div class="form-section">
          <div class="form-section-title">Representante Legal</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="rep_nome">Nome *</label>
              <input type="text" id="rep_nome" name="rep_nome" value="<?= htmlspecialchars($adesao['rep_nome']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_estado_civil">Estado Civil *</label>
              <input type="text" id="rep_estado_civil" name="rep_estado_civil" value="<?= htmlspecialchars($adesao['rep_estado_civil']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_cargo">Cargo *</label>
              <input type="text" id="rep_cargo" name="rep_cargo" value="<?= htmlspecialchars($adesao['rep_cargo']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_rg">RG *</label>
              <input type="text" id="rep_rg" name="rep_rg" value="<?= htmlspecialchars($adesao['rep_rg']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_cpf">CPF *</label>
              <input type="text" id="rep_cpf" name="rep_cpf" value="<?= htmlspecialchars($adesao['rep_cpf']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_celular">Celular *</label>
              <input type="text" id="rep_celular" name="rep_celular" value="<?= htmlspecialchars($adesao['rep_celular']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_email">Email *</label>
              <input type="email" id="rep_email" name="rep_email" value="<?= htmlspecialchars($adesao['rep_email']) ?>" required>
            </div>
          </div>
        </div>

        <!-- Administrativo -->
        <div class="form-section">
          <div class="form-section-title">Contato Administrativo</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="adm_nome">Nome *</label>
              <input type="text" id="adm_nome" name="adm_nome" value="<?= htmlspecialchars($adesao['adm_nome']) ?>" required>
            </div>
            <div class="form-group">
              <label for="adm_email">Email *</label>
              <input type="email" id="adm_email" name="adm_email" value="<?= htmlspecialchars($adesao['adm_email']) ?>" required>
            </div>
            <div class="form-group">
              <label for="adm_celular">Celular *</label>
              <input type="text" id="adm_celular" name="adm_celular" value="<?= htmlspecialchars($adesao['adm_celular']) ?>" required>
            </div>
          </div>
        </div>

        <!-- Financeiro -->
        <div class="form-section">
          <div class="form-section-title">Contato Financeiro</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="fin_nome">Nome *</label>
              <input type="text" id="fin_nome" name="fin_nome" value="<?= htmlspecialchars($adesao['fin_nome']) ?>" required>
            </div>
            <div class="form-group">
              <label for="fin_email">Email *</label>
              <input type="email" id="fin_email" name="fin_email" value="<?= htmlspecialchars($adesao['fin_email']) ?>" required>
            </div>
            <div class="form-group">
              <label for="fin_celular">Celular *</label>
              <input type="text" id="fin_celular" name="fin_celular" value="<?= htmlspecialchars($adesao['fin_celular']) ?>" required>
            </div>
          </div>
        </div>

        <!-- Vínculo SUPERA e Status -->
        <div class="form-section">
          <div class="form-section-title">Vínculo e Status</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="supera_vinculo">Vínculo SUPERA *</label>
              <select id="supera_vinculo" name="supera_vinculo" required>
                <option value="sim" <?= $adesao['supera_vinculo'] === 'sim' ? 'selected' : '' ?>>Sim</option>
                <option value="nao" <?= $adesao['supera_vinculo'] === 'nao' ? 'selected' : '' ?>>Não</option>
              </select>
            </div>
            <div class="form-group checkbox status-highlight status-ct">
              <input type="checkbox" id="ct" name="ct" <?= !empty($adesao['ct']) ? 'checked' : '' ?>>
              <label for="ct"><strong>Apta ao Centro de Tecnologia</strong><br><small>Permite que a empresa apareça no módulo do CT e receba descontos.</small></label>
            </div>
            <div class="form-group checkbox status-highlight status-documental">
              <input type="checkbox" id="ativo" name="ativo" <?= !empty($adesao['ativo']) ? 'checked' : '' ?>>
              <label for="ativo"><strong>Filiação concluída — documentação final</strong><br><small>Marque somente depois de toda a documentação assinada estar arquivada.</small></label>
            </div>
            <div class="form-group">
              <label for="plano">Plano</label>
              <input type="text" id="plano" name="plano" value="<?= htmlspecialchars($adesao['plano'] ?? '') ?>">
            </div>
          </div>
        </div>

        <!-- Conferência e Contrato -->
        <div class="form-section">
          <div class="form-section-title">Conferência e Contrato</div>
          <div class="form-grid">
            <div class="form-group status-toggle-wrap">
              <input type="checkbox" id="dados_conferidos" name="dados_conferidos" <?= $adesao['dados_conferidos'] ? 'checked' : '' ?> hidden>
              <button type="button" id="btnDadosConferidos" class="status-toggle <?= $adesao['dados_conferidos'] ? 'is-active' : '' ?>" aria-pressed="<?= $adesao['dados_conferidos'] ? 'true' : 'false' ?>">
                <span class="status-toggle-icon"><?= $adesao['dados_conferidos'] ? '✓' : '○' ?></span>
                <span class="status-toggle-text"><?= $adesao['dados_conferidos'] ? 'Dados conferidos' : 'Marcar dados como conferidos' ?></span>
              </button>
              <small>Ao marcar pela primeira vez, o sistema avisa automaticamente o grupo SUPERA ou Jurídico conforme o vínculo.</small>
            </div>
            <div class="form-group checkbox">
              <input type="checkbox" id="contrato_gerado" name="contrato_gerado" <?= $adesao['contrato_gerado'] ? 'checked' : '' ?>>
              <label for="contrato_gerado">Contrato Gerado</label>
            </div>
          </div>
        </div>

        <!-- Motivo de Rejeição -->
        <div class="form-section">
          <div class="form-section-title">Motivo de Rejeição (se houver)</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="motivo_rejeicao">Motivo</label>
              <textarea id="motivo_rejeicao" name="motivo_rejeicao"><?= htmlspecialchars($adesao['motivo_rejeicao'] ?? '') ?></textarea>
            </div>
          </div>
        </div>

        <!-- Botões -->
        <div class="form-footer">
          <a href="<?= BASE_URL ?>/admin/master_cadastro.php" class="button-secondary">← Voltar à relação</a>
          <button type="submit" class="button-primary">💾 Salvar Alterações</button>
        </div>

      </form>

    <?php endif; ?>

  </main>

</div>

<script>
(function(){
  const form = document.querySelector('form.form-card');
  const ct = document.getElementById('ct');
  const ctInicial = <?= !empty($adesao['ct']) ? 'true' : 'false' ?>;

  const btnDados = document.getElementById('btnDadosConferidos');
  const dados = document.getElementById('dados_conferidos');
  if (btnDados && dados) {
    btnDados.addEventListener('click', function(){
      dados.checked = !dados.checked;
      btnDados.classList.toggle('is-active', dados.checked);
      btnDados.setAttribute('aria-pressed', dados.checked ? 'true' : 'false');
      btnDados.querySelector('.status-toggle-icon').textContent = dados.checked ? '✓' : '○';
      btnDados.querySelector('.status-toggle-text').textContent = dados.checked ? 'Dados conferidos' : 'Marcar dados como conferidos';
    });
  }

  const btnConsultar = document.getElementById('btnConsultarCnpj');
  const campoCnpj = document.getElementById('cnpj');
  const statusCnpj = document.getElementById('cnpjApiStatus');
  const confirmacao = document.getElementById('cnpjConfirmacao');
  const razaoApiEl = document.getElementById('razaoSocialApi');
  const razaoCampo = document.getElementById('razao_social');
  const valCnpj = document.getElementById('val_cnpj');
  let razaoApi = '';
  if (btnConsultar) {
    btnConsultar.addEventListener('click', async function(){
      const cnpj = (campoCnpj.value || '').replace(/\D/g, '');
      if (cnpj.length !== 14) { statusCnpj.textContent = 'Informe um CNPJ com 14 dígitos.'; statusCnpj.className='field-help is-error'; return; }
      btnConsultar.disabled = true; statusCnpj.textContent = 'Consultando...'; statusCnpj.className='field-help'; confirmacao.hidden = true;
      try {
        const response = await fetch('https://brasilapi.com.br/api/cnpj/v1/' + cnpj);
        const data = await response.json();
        if (!response.ok || !data.razao_social) throw new Error(data.message || 'CNPJ não encontrado.');
        razaoApi = data.razao_social; razaoApiEl.textContent = razaoApi; confirmacao.hidden = false; statusCnpj.textContent = 'Consulta concluída. Compare e marque o resultado.'; statusCnpj.className='field-help is-success';
      } catch (err) { statusCnpj.textContent = 'Erro na consulta: ' + err.message; statusCnpj.className='field-help is-error'; }
      finally { btnConsultar.disabled = false; }
    });
  }
  document.querySelectorAll('[data-cnpj-valor]').forEach(function(btn){
    btn.addEventListener('click', function(){
      const valor = this.getAttribute('data-cnpj-valor'); valCnpj.value = valor;
      if (valor === '1' && razaoApi) razaoCampo.value = razaoApi;
      statusCnpj.textContent = valor === '1' ? 'CNPJ marcado como conferente.' : 'CNPJ marcado como não conferente.';
      statusCnpj.className = 'field-help ' + (valor === '1' ? 'is-success' : 'is-error');
    });
  });

  if (form && ct) {
    form.addEventListener('submit', function(event) {
      if (ctInicial && !ct.checked) {
        const ok = confirm('A empresa deixará de aparecer para o Centro de Tecnologia. O histórico de serviços será preservado. Confirma a desativação?');
        if (!ok) event.preventDefault();
      }
    });
  }
})();
</script>
<script src="<?= BASE_URL ?>/assets/js/busca-imediata.js" defer></script>
</body>
</html>
