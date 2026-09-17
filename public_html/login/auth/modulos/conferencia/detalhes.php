<?php
// ============================================================
//  DETALHES.PHP — Módulo Conferência SUPERA (v4 - CORRIGIDO)
//  Caminho: public_html/login/modulos/conferencia/detalhes.php
// ============================================================

require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

// Função para formatar CNPJ
function formatarCNPJ($cnpj) {
    $cnpj = preg_replace('/\D/', '', $cnpj);
    if (strlen($cnpj) !== 14) return $cnpj;
    return substr($cnpj, 0, 2) . '.' . substr($cnpj, 2, 3) . '.' . substr($cnpj, 5, 3) . '/' . substr($cnpj, 8, 4) . '-' . substr($cnpj, 12, 2);
}

$adesao_id = $_GET['id'] ?? null;
$adesao = null;
$erro_carregamento = '';

if (!$adesao_id || !is_numeric($adesao_id)) {
    $erro_carregamento = 'ID da inscrição inválido.';
} else {
    try {
        $stmt = db_inscricao()->prepare("SELECT * FROM adesoes WHERE id = :id AND supera_vinculo = 'sim'");
        $stmt->execute([':id' => $adesao_id]);
        $adesao = $stmt->fetch();

        if (!$adesao) {
            $erro_carregamento = 'Inscrição não encontrada ou não é do tipo SUPERA.';
        }
    } catch (PDOException $e) {
        $erro_carregamento = 'Erro ao carregar inscrição.';
        error_log("Erro ao carregar adesão (ID: $adesao_id): " . $e->getMessage());
    }
}

if ($adesao) {
    Auditoria::registrar($_SESSION['usuario_id'], 'visualizacao_detalhes', 'conferencia_supera', 
        'Visualizou detalhes da inscrição SUPERA #' . $adesao['id']);
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Detalhes da Inscrição — Conferência SUPERA</title>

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
    <a href="<?= BASE_URL ?>/modulos/conferencia/index.php" class="button-secondary"  data-css-class="u-86649c22">
      ← Voltar
    </a>
    <a href="<?= BASE_URL ?>/logout.php" class="button-secondary"  data-css-class="u-86649c22">
      Sair
    </a>
  </div>
</header>

<!-- ── Conteúdo ────────────────────────────────────────────── -->
<main class="page-main">

  <?php if ($erro_carregamento): ?>
    <div class="error-box">
      <p>⚠️ <?= htmlspecialchars($erro_carregamento) ?></p>
      <a href="<?= BASE_URL ?>/modulos/conferencia/index.php" class="button-secondary"  data-css-class="u-cac005ba">
        ← Voltar à lista
      </a>
    </div>
  <?php else: ?>

    <div class="page-header">
      <div>
        <h1>Conferência SUPERA #<?= $adesao['id'] ?></h1>
      </div>
    </div>

    <!-- ── Dados da Empresa ── -->
    <div class="data-card">
      <h2>Dados da Inscrição</h2>
      <div class="data-grid">
        <div class="data-field">
          <span class="data-field-label">Nome Fantasia</span>
          <span class="data-field-value"><?= htmlspecialchars($adesao['nome_fantasia']) ?></span>
        </div>
        <div class="data-field">
          <span class="data-field-label">CNPJ</span>
          <span class="data-field-value"><?= htmlspecialchars($adesao['cnpj'] ? formatarCNPJ($adesao['cnpj']) : '—') ?></span>
        </div>
        <div class="data-field">
          <span class="data-field-label">Representante Legal</span>
          <span class="data-field-value"><?= htmlspecialchars($adesao['rep_nome']) ?></span>
        </div>
        <div class="data-field">
          <span class="data-field-label">Email</span>
          <span class="data-field-value"><?= htmlspecialchars($adesao['rep_email'] ?? '—') ?></span>
        </div>
        <div class="data-field">
          <span class="data-field-label">Telefone</span>
          <span class="data-field-value"><?= htmlspecialchars($adesao['rep_celular'] ?? '—') ?></span>
        </div>
        <div class="data-field">
          <span class="data-field-label">Criado em</span>
          <span class="data-field-value"><?= (new DateTime($adesao['criado_em']))->format('d/m/Y H:i') ?></span>
        </div>
      </div>
    </div>

    <!-- ── Fluxo de Validação ── -->
    <div class="validations-section">
      <h2>Fluxo de Validação</h2>

      <!-- Passo 1: Vínculo SUPERA -->
      <!-- CORRIGIDO: Agora verifica 1=completed, 2=rejected, null/0=active -->
      <div class="validation-step <?= $adesao['val_vinculo_supera'] === 1 ? 'completed' : ($adesao['val_vinculo_supera'] === 2 ? 'rejected' : 'active') ?>">
        <div class="validation-header">
          <div class="validation-title">
            <span>1️⃣</span>
            A empresa está vinculada ao SUPERA Parque?
          </div>
          <?php if ($adesao['val_vinculo_supera'] !== null): ?>
            <span class="validation-status <?= $adesao['val_vinculo_supera'] === 1 ? 'yes' : 'no' ?>">
              <?= $adesao['val_vinculo_supera'] === 1 ? '✓ Sim' : '✗ Não' ?>
            </span>
          <?php else: ?>
            <span class="validation-status pending">⏳ Pendente</span>
          <?php endif; ?>
        </div>

        <div class="validation-buttons">
          <?php if ($adesao['val_vinculo_supera'] === null): ?>
            <button class="btn-validation yes" onclick="validarVinculo(1)">✓ Sim</button>
            <button class="btn-validation no" onclick="validarVinculo(2)">✗ Não</button>
          <?php else: ?>
            <button class="btn-validation" onclick="resetarValidacao('val_vinculo_supera')">🔄 Revisar</button>
          <?php endif; ?>
        </div>
      </div>

      <!-- Passo 2: Validar CNPJ -->
      <!-- CORRIGIDO: Agora verifica 1=completed, 2=rejected, null/0=active -->
      <div class="validation-step <?= $adesao['val_cnpj'] === 1 ? 'completed' : ($adesao['val_cnpj'] === 2 ? 'rejected' : ($adesao['val_vinculo_supera'] === 1 ? 'active' : '')) ?>" id="step-cnpj">
        <div class="validation-header">
          <div class="validation-title">
            <span>2️⃣</span>
            Validar CNPJ
          </div>
          <?php if ($adesao['val_cnpj'] !== null): ?>
            <span class="validation-status <?= $adesao['val_cnpj'] === 1 ? 'yes' : 'no' ?>">
              <?= $adesao['val_cnpj'] === 1 ? '✓ Confere' : '✗ Não confere' ?>
            </span>
          <?php else: ?>
            <span class="validation-status pending">⏳ Pendente</span>
          <?php endif; ?>
        </div>

        <div class="validation-buttons">
          <?php if ($adesao['val_cnpj'] === null && $adesao['val_vinculo_supera'] === 1): ?>
            <button class="btn-validation" onclick="buscarCNPJ()">🔍 Buscar CNPJ</button>
          <?php elseif ($adesao['val_cnpj'] !== null): ?>
            <button class="btn-validation" onclick="resetarValidacao('val_cnpj')">🔄 Revisar</button>
          <?php endif; ?>
        </div>

        <div id="cnpj-result"  class="u-620f8d49">
          <div class="cnpj-info" id="cnpj-info">
            <strong>Razão Social na Receita Federal:</strong> <span id="razao-social-api">—</span><br>
            <strong>Nome da empresa informado no cadastro:</strong> <?= htmlspecialchars($adesao['nome_fantasia']) ?>
          </div>
          <div class="validation-buttons u-3eed154c" >
            <button class="btn-validation yes" onclick="validarCNPJ(1)">✓ Confere</button>
            <button class="btn-validation no" onclick="validarCNPJ(2)">✗ Não confere</button>
          </div>
        </div>
      </div>

      <!-- Passo 3: Área de Saúde -->
      <!-- CORRIGIDO: Agora verifica 1=completed, 2=rejected, null/0=active -->
      <div class="validation-step <?= $adesao['val_area_saude'] === 1 ? 'completed' : ($adesao['val_area_saude'] === 2 ? 'rejected' : ($adesao['val_cnpj'] === 1 ? 'active' : '')) ?>" id="step-saude">
        <div class="validation-header">
          <div class="validation-title">
            <span>3️⃣</span>
            A empresa se enquadra na área da saúde?
          </div>
          <?php if ($adesao['val_area_saude'] !== null): ?>
            <span class="validation-status <?= $adesao['val_area_saude'] === 1 ? 'yes' : 'no' ?>">
              <?= $adesao['val_area_saude'] === 1 ? '✓ Sim' : '✗ Não' ?>
            </span>
          <?php else: ?>
            <span class="validation-status pending">⏳ Pendente</span>
          <?php endif; ?>
        </div>

        <div class="validation-buttons">
          <?php if ($adesao['val_area_saude'] === null && $adesao['val_cnpj'] === 1): ?>
            <button class="btn-validation yes" onclick="validarAreaSaude(1)">✓ Sim</button>
            <button class="btn-validation no" onclick="validarAreaSaude(2)">✗ Não</button>
          <?php elseif ($adesao['val_area_saude'] !== null): ?>
            <button class="btn-validation" onclick="resetarValidacao('val_area_saude')">🔄 Revisar</button>
          <?php endif; ?>
        </div>
      </div>

      <!-- Ações Finais -->
      <?php if ($adesao['val_vinculo_supera'] !== null || $adesao['val_cnpj'] !== null || $adesao['val_area_saude'] !== null): ?>
        <div class="final-actions">
          <?php if ($adesao['val_vinculo_supera'] === 1 && $adesao['val_cnpj'] === 1 && $adesao['val_area_saude'] === 1): ?>
            <button class="button-primary" onclick="abrirModalConfirmacao('confirmar')">
              ✓ Confirmar e Enviar Termo
            </button>
            <button class="button-secondary" onclick="abrirModalConfirmacao('revisar')">
              🔄 Revisar Tudo
            </button>
          <?php elseif ($adesao['val_vinculo_supera'] === 2 || $adesao['val_cnpj'] === 2 || $adesao['val_area_saude'] === 2): ?>
            <button class="button-primary u-530ec271"  onclick="abrirModalConfirmacao('rejeitar')">
              ⚠️ Comunicar Irregularidade
            </button>
          <?php endif; ?>
        </div>
      <?php endif; ?>

    </div>

  <?php endif; ?>

</main>

<!-- ── Modal de Confirmação ────────────────────────────────── -->
<div class="modal-overlay" id="modalConfirmacao">
  <div class="modal">
    <button class="modal-close" onclick="fecharModal()">✕</button>

    <h2 id="modalTitulo">Confirmar Ação</h2>
    <p class="modal-sub" id="modalSubtitulo"></p>

    <div id="modalConteudo"></div>

    <div class="modal-footer">
      <button class="button-secondary" onclick="fecharModal()">Cancelar</button>
      <button class="button-primary" id="btnConfirmarFinal" onclick="executarAcaoFinal()">Confirmar</button>
    </div>
  </div>
</div>

<script>
  const adesaoId = <?= $adesao ? $adesao['id'] : 'null' ?>;
  const cnpjOriginal = '<?= $adesao ? htmlspecialchars($adesao['cnpj']) : '' ?>';
  const temCNPJ = cnpjOriginal.length > 0;
  let acaoFinal = null;
  let razaoSocialAPI = null;

  function validarVinculo(valor) {
    salvarValidacao('val_vinculo_supera', valor);
  }

function buscarCNPJ() {
  // Se não tem CNPJ informado, marca como "sem CNPJ"
  if (!temCNPJ || cnpjOriginal.trim() === '') {
    const cnpjInfo = document.getElementById('cnpj-info');
    cnpjInfo.classList.remove('loading', 'error');
    cnpjInfo.classList.add('info');
    document.getElementById('razao-social-api').textContent = 'Não foi informado CNPJ no cadastro';
    document.getElementById('cnpj-result').style.display = 'block';
    
    // Mostra botão para confirmar que não tem CNPJ
    const botoesDiv = document.querySelector('#cnpj-result .validation-buttons');
    botoesDiv.innerHTML = '<button class="btn-validation yes" onclick="validarCNPJ(1)">✓ Confirmar (Sem CNPJ)</button>';
    return;
  }

  // Limpeza rigorosa: mantém APENAS números
  const cnpjLimpo = cnpjOriginal.replace(/\D/g, '');
  
  if (cnpjLimpo.length !== 14) {
    alert('CNPJ inválido');
    return;
  }

  const cnpjInfo = document.getElementById('cnpj-info');
  cnpjInfo.classList.add('loading');
  document.getElementById('razao-social-api').textContent = 'Buscando...';

  fetch('https://brasilapi.com.br/api/cnpj/v1/' + cnpjLimpo)
    .then(async response => {
      const data = await response.json();
      
      // Aplicando a lógica do anexo: verifica se o status da requisição é 200 (sucesso)
      if (response.status === 200) {
        return data;
      } else {
        // Se não for 200, força o erro repassando a mensagem retornada pela API
        throw new Error(data.message || 'CNPJ não encontrado');
      }
    })
    .then(data => {
      if (data.razao_social) {
        razaoSocialAPI = data.razao_social;
        document.getElementById('razao-social-api').textContent = data.razao_social;
        cnpjInfo.classList.remove('loading');
        cnpjInfo.classList.remove('error');
        document.getElementById('cnpj-result').style.display = 'block';
      }
    })
    .catch(err => {
      cnpjInfo.classList.add('error');
      cnpjInfo.classList.remove('loading');
      document.getElementById('razao-social-api').textContent = '❌ Erro: ' + err.message;
      document.getElementById('cnpj-result').style.display = 'block';
    });
}

  function validarCNPJ(valor) {
    salvarValidacao('val_cnpj', valor);
  }

  function validarAreaSaude(valor) {
    salvarValidacao('val_area_saude', valor);
  }

  function resetarValidacao(campo) {
    if (confirm('Deseja revisar esta validação? Ela será resetada.')) {
      salvarValidacao(campo, null);
    }
  }

  function salvarValidacao(campo, valor) {
    const dados = new FormData();
    dados.append('adesao_id', adesaoId);
    dados.append('campo', campo);
    dados.append('valor', valor);
    
    // Se for CNPJ e valor for 1, salva a razão social também
    if (campo === 'val_cnpj' && valor === 1 && razaoSocialAPI) {
      dados.append('razao_social', razaoSocialAPI);
    }

    fetch('<?= BASE_URL ?>/modulos/conferencia/api/salvar-validacao.php', {
      method: 'POST',
      body: dados
    })
    .then(r => r.json())
    .then(data => {
      if (data.ok) {
        location.reload();
      } else {
        alert('Erro: ' + (data.msg || 'Erro desconhecido'));
      }
    })
    .catch(err => {
      const btnFinal = document.getElementById('btnConfirmarFinal');
      if (btnFinal) { btnFinal.disabled = false; btnFinal.textContent = 'Confirmar'; }
      alert('Erro: ' + err);
    });
  }

  function abrirModalConfirmacao(tipo) {
    acaoFinal = tipo;
    const modal = document.getElementById('modalConfirmacao');
    const titulo = document.getElementById('modalTitulo');
    const subtitulo = document.getElementById('modalSubtitulo');
    const conteudo = document.getElementById('modalConteudo');

    if (tipo === 'confirmar') {
      titulo.textContent = 'Confirmar e Enviar Termo';
      subtitulo.textContent = 'Você tem certeza que deseja confirmar a validação e enviar o termo para a empresa?';
      conteudo.innerHTML = '<p  class="u-0b8f864a">O termo será enviado para o email: <strong>' + '<?= htmlspecialchars($adesao['rep_email'] ?? '—') ?>' + '</strong></p>';
    } else if (tipo === 'revisar') {
      titulo.textContent = 'Revisar Todas as Validações';
      subtitulo.textContent = 'Você deseja revisar todas as validações realizadas?';
      conteudo.innerHTML = '<p  class="u-0b8f864a">Todas as respostas serão resetadas e você poderá refazê-las.</p>';
    } else {
      titulo.textContent = 'Comunicar Irregularidade';
      subtitulo.textContent = 'Descreva o motivo da irregularidade:';
      conteudo.innerHTML = '<textarea id="motivoIrregularidade"  class="u-1fabb1cc" placeholder="Explique o motivo..."></textarea>';
    }

    modal.classList.add('open');
  }

  function fecharModal() {
    document.getElementById('modalConfirmacao').classList.remove('open');
    acaoFinal = null;
  }

  function executarAcaoFinal() {
    if (acaoFinal === 'confirmar') {
      confirmarEEnviar();
    } else if (acaoFinal === 'revisar') {
      revisarTodas();
    } else if (acaoFinal === 'rejeitar') {
      comunicarIrregularidade();
    }
  }

  function confirmarEEnviar() {
    const btnFinal = document.getElementById('btnConfirmarFinal');
    if (btnFinal) { btnFinal.disabled = true; btnFinal.textContent = '⏳ Aguarde, gerando termo...'; }
    const dados = new FormData();
    dados.append('adesao_id', adesaoId);
    dados.append('acao', 'confirmar_e_enviar');

    fetch('<?= BASE_URL ?>/modulos/conferencia/api/processar-confirmacao.php', {
      method: 'POST',
      body: dados
    })
    .then(r => r.json())
    .then(data => {
      if (data.ok) {
        alert('✓ Termo enviado com sucesso!');
        location.href = '<?= BASE_URL ?>/modulos/conferencia/index.php';
      } else {
        const btnFinal2 = document.getElementById('btnConfirmarFinal');
        if (btnFinal2) { btnFinal2.disabled = false; btnFinal2.textContent = 'Confirmar'; }
        alert('Erro: ' + (data.msg || 'Erro ao enviar termo'));
      }
    })
    .catch(err => {
      const btnFinal = document.getElementById('btnConfirmarFinal');
      if (btnFinal) { btnFinal.disabled = false; btnFinal.textContent = 'Confirmar'; }
      alert('Erro: ' + err);
    });
  }

  function revisarTodas() {
    const dados = new FormData();
    dados.append('adesao_id', adesaoId);
    dados.append('acao', 'revisar_tudo');

    fetch('<?= BASE_URL ?>/modulos/conferencia/api/salvar-validacao.php', {
      method: 'POST',
      body: dados
    })
    .then(r => r.json())
    .then(data => {
      if (data.ok) {
        location.reload();
      } else {
        alert('Erro: ' + (data.msg || 'Erro ao revisar'));
      }
    })
    .catch(err => {
      const btnFinal = document.getElementById('btnConfirmarFinal');
      if (btnFinal) { btnFinal.disabled = false; btnFinal.textContent = 'Confirmar'; }
      alert('Erro: ' + err);
    });
  }

  function comunicarIrregularidade() {
    const motivo = document.getElementById('motivoIrregularidade').value.trim();
    if (!motivo) {
      alert('Por favor, descreva o motivo da irregularidade.');
      return;
    }

    const dados = new FormData();
    dados.append('adesao_id', adesaoId);
    dados.append('motivo', motivo);

    fetch('<?= BASE_URL ?>/modulos/conferencia/api/comunicar-irregularidade.php', {
      method: 'POST',
      body: dados
    })
    .then(r => r.json())
    .then(data => {
      if (data.ok) {
        alert('✓ Irregularidade comunicada com sucesso!');
        location.href = '<?= BASE_URL ?>/modulos/conferencia/index.php';
      } else {
        alert('Erro: ' + (data.msg || 'Erro ao comunicar irregularidade'));
      }
    })
    .catch(err => {
      const btnFinal = document.getElementById('btnConfirmarFinal');
      if (btnFinal) { btnFinal.disabled = false; btnFinal.textContent = 'Confirmar'; }
      alert('Erro: ' + err);
    });
  }

  window.onclick = function(event) {
    const modal = document.getElementById('modalConfirmacao');
    if (event.target === modal) fecharModal();
  }
</script>

</body>
</html>
