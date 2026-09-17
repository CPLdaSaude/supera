<?php
// ============================================================
//  ADMIN/MODULOS.PHP — Gerenciamento de módulos do sistema
//  Caminho: public_html/login/admin/modulos.php
// ============================================================

require_once __DIR__ . '/../auth/guard.php';

if (!$usuario_logado['is_master']) {
    http_response_code(403);
    exit('Acesso não autorizado.');
}

try {
    $modulos = db()->query("
        SELECT id, slug, nome, icone, rota, ordem, ativo
        FROM   auth_modulos
        ORDER  BY ordem ASC, nome ASC
    ")->fetchAll();
} catch (PDOException $e) {
    $modulos = [];
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Módulos — Painel Polo da Saúde</title>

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
    <a href="<?= BASE_URL ?>/dashboard.php" class="button-secondary"  data-css-class="u-517252cd">
      ← Painel
    </a>
    <a href="<?= BASE_URL ?>/logout.php" class="button-secondary"  data-css-class="u-517252cd">
      Sair
    </a>
  </div>
</header>

<!-- ── Conteúdo ────────────────────────────────────────────── -->
<main class="page-main">

  <div class="page-header">
    <div>
      <h1>🧩 Módulos</h1>
      <p>Gerencie as seções do painel e a ordem em que aparecem no menu.</p>
    </div>
    <button class="button-primary" onclick="abrirModalNovo()">+ Novo módulo</button>
  </div>

  <div class="info-box">
    💡 Cada módulo representa uma seção do painel. O <strong>slug</strong> é o identificador
    único usado no sistema. A <strong>rota</strong> é o caminho da página.
  </div>

  <div class="modulos-list" id="modulos-list">
    <?php if (empty($modulos)): ?>
      <div class="empty-state">
        <span>🧩</span>
        <p>Nenhum módulo cadastrado ainda.</p>
      </div>
    <?php else: ?>
      <?php foreach ($modulos as $i => $m): ?>
        <div class="modulo-row <?= !$m['ativo'] ? 'inativo' : '' ?>"
             data-id="<?= $m['id'] ?>"
             >
          <div class="ordem-badge"><?= $m['ordem'] ?: $i + 1 ?></div>
          <div class="mod-icon"><?= htmlspecialchars($m['icone'] ?: '📄') ?></div>
          <div class="mod-info">
            <div class="mod-nome">
              <?= htmlspecialchars($m['nome']) ?>
              <?php if ($m['ativo']): ?>
                <span class="badge badge-active">Ativo</span>
              <?php else: ?>
                <span class="badge badge-inactive">Inativo</span>
              <?php endif; ?>
            </div>
            <div class="mod-meta">
              slug: <?= htmlspecialchars($m['slug']) ?>
              &nbsp;·&nbsp;
              rota: <?= htmlspecialchars($m['rota']) ?>
            </div>
          </div>
          <div class="mod-actions">
            <button class="btn-icon" title="Editar"
                    onclick="abrirModalEditar(<?= htmlspecialchars(json_encode($m)); ?>)">✏️</button>
            <button class="btn-icon danger"
                    title="<?= $m['ativo'] ? 'Desativar' : 'Reativar' ?>"
                    onclick="toggleAtivo(<?= $m['id'] ?>, <?= $m['ativo'] ?>, this)">
              <?= $m['ativo'] ? '🔒' : '🔓' ?>
            </button>
          </div>
        </div>
      <?php endforeach; ?>
    <?php endif; ?>
  </div>

</main>

<!-- ── Modal ────────────────────────────────────────────────── -->
<div class="modal-overlay" id="modalModulo">
  <div class="modal">
    <button class="modal-close" onclick="fecharModal()">✕</button>

    <h2 id="modalTitulo">Novo módulo</h2>
    <p class="modal-sub">Preencha os dados do novo módulo do painel.</p>

    <div class="feedback" id="feedback"></div>

    <form id="formModulo" onsubmit="salvarModulo(event)">
      <input type="hidden" id="moduloId" name="id" value="">

      <div class="modal-field-group">
        <div class="modal-field">
          <label for="moduloNome">Nome *</label>
          <input type="text" id="moduloNome" name="nome" required>
        </div>

        <div class="modal-field">
          <label for="moduloSlug">Slug *</label>
          <input type="text" id="moduloSlug" name="slug" required>
        </div>

        <div class="modal-field">
          <label for="moduloIcone">Ícone</label>
          <input type="text" id="moduloIcone" name="icone" placeholder="Ex: 🧩">
        </div>

        <div class="modal-field">
          <label for="moduloRota">Rota *</label>
          <input type="text" id="moduloRota" name="rota" required>
        </div>

        <div class="modal-field">
          <label for="moduloOrdem">Ordem</label>
          <input type="number" id="moduloOrdem" name="ordem" min="1">
        </div>
      </div>

      <div class="modal-footer">
        <button type="button" class="button-secondary" onclick="fecharModal()">Cancelar</button>
        <button type="submit" class="button-primary">Salvar</button>
      </div>
    </form>
  </div>
</div>

<script>
  function abrirModalNovo() {
    document.getElementById('moduloId').value = '';
    document.getElementById('moduloNome').value = '';
    document.getElementById('moduloSlug').value = '';
    document.getElementById('moduloIcone').value = '';
    document.getElementById('moduloRota').value = '';
    document.getElementById('moduloOrdem').value = '';
    document.getElementById('modalTitulo').textContent = 'Novo módulo';
    document.getElementById('feedback').className = 'feedback';
    document.getElementById('feedback').textContent = '';
    document.getElementById('modalModulo').classList.add('open');
  }

  function abrirModalEditar(modulo) {
    document.getElementById('moduloId').value = modulo.id;
    document.getElementById('moduloNome').value = modulo.nome;
    document.getElementById('moduloSlug').value = modulo.slug;
    document.getElementById('moduloIcone').value = modulo.icone || '';
    document.getElementById('moduloRota').value = modulo.rota;
    document.getElementById('moduloOrdem').value = modulo.ordem || '';
    document.getElementById('modalTitulo').textContent = 'Editar módulo';
    document.getElementById('feedback').className = 'feedback';
    document.getElementById('feedback').textContent = '';
    document.getElementById('modalModulo').classList.add('open');
  }

  function fecharModal() {
    document.getElementById('modalModulo').classList.remove('open');
  }

  function salvarModulo(e) {
    e.preventDefault();

    const id = document.getElementById('moduloId').value;
    const nome = document.getElementById('moduloNome').value.trim();
    const slug = document.getElementById('moduloSlug').value.trim();
    const icone = document.getElementById('moduloIcone').value.trim();
    const rota = document.getElementById('moduloRota').value.trim();
    const ordem = document.getElementById('moduloOrdem').value || 0;

    if (!nome || !slug || !rota) {
      mostrarFeedback('Preencha todos os campos obrigatórios.', 'err');
      return;
    }

    const url = id ? 'api/modulo-editar.php' : 'api/modulo-criar.php';
    const dados = new FormData();
    if (id) dados.append('id', id);
    dados.append('nome', nome);
    dados.append('slug', slug);
    dados.append('icone', icone);
    dados.append('rota', rota);
    dados.append('ordem', ordem);

    fetch(url, { method: 'POST', body: dados })
      .then(r => r.json())
      .then(data => {
        if (data.ok) {
          mostrarFeedback('Módulo salvo com sucesso!', 'ok');
          setTimeout(() => location.reload(), 1000);
        } else {
          mostrarFeedback(data.msg || 'Erro ao salvar módulo.', 'err');
        }
      })
      .catch(err => {
        mostrarFeedback('Erro na requisição: ' + err, 'err');
      });
  }

  function toggleAtivo(id, ativo, btn) {
    if (!confirm('Tem certeza?')) return;

    const dados = new FormData();
    dados.append('id', id);
    dados.append('ativo', ativo ? 0 : 1);

    fetch('api/modulo-toggle.php', { method: 'POST', body: dados })
      .then(r => r.json())
      .then(data => {
        if (data.ok) {
          location.reload();
        } else {
          alert('Erro: ' + data.msg);
        }
      })
      .catch(err => alert('Erro: ' + err));
  }

  function mostrarFeedback(msg, tipo) {
    const el = document.getElementById('feedback');
    el.textContent = msg;
    el.className = 'feedback ' + tipo;
  }

  window.onclick = function(event) {
    const modal = document.getElementById('modalModulo');
    if (event.target === modal) fecharModal();
  }
</script>

</body>
</html>
