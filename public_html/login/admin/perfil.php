<?php
// ============================================================
//  ADMIN/PERFIL.PHP — Perfil do usuário logado
//  Caminho: public_html/login/admin/perfil.php
//  Acessível por qualquer usuário logado, não só master.
// ============================================================

require_once __DIR__ . '/../auth/guard.php';

// Busca dados completos do usuário logado
try {
    $stmt = db()->prepare("
        SELECT u.id, u.nome, u.email, u.senha_hash, u.google_id,
               u.criado_em, t.nome AS tipo_nome
        FROM   auth_usuarios u
        LEFT   JOIN auth_tipos t ON t.id = u.tipo_id
        WHERE  u.id = :id
        LIMIT  1
    ");
    $stmt->execute([':id' => $usuario_logado['id']]);
    $perfil = $stmt->fetch();
} catch (PDOException $e) {
    $perfil = null;
}

if (!$perfil) {
    redir(BASE_URL . '/logout.php');
}

$avatar_letra = mb_strtoupper(mb_substr($perfil['nome'], 0, 1, 'UTF-8'), 'UTF-8');
$data_br      = $perfil['criado_em']
              ? (new DateTime($perfil['criado_em']))->format('d/m/Y')
              : '—';
$tem_senha    = !empty($perfil['senha_hash']);
$tem_google   = !empty($perfil['google_id']);
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Meu Perfil — Painel Polo da Saúde</title>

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

<?php if ($usuario_logado['is_master']): ?>
<!-- ── Admin bar ───────────────────────────────────────────── -->
<div class="admin-bar">
  <span class="admin-bar-label">Admin</span>
  <a href="<?= BASE_URL ?>/admin/usuarios.php"   class="admin-link">👥 Usuários</a>
  <a href="<?= BASE_URL ?>/admin/tipos.php"      class="admin-link">🏷 Tipos</a>
  <a href="<?= BASE_URL ?>/admin/modulos.php"    class="admin-link">🧩 Módulos</a>
  <a href="<?= BASE_URL ?>/admin/permissoes.php" class="admin-link">🔐 Permissões</a>
</div>
<?php endif; ?>

<!-- ── Conteúdo ────────────────────────────────────────────── -->
<main class="page-main">

  <!-- Cabeçalho com avatar -->
  <div class="page-header">
    <div class="avatar-lg"><?= $avatar_letra ?></div>
    <div>
      <h1><?= htmlspecialchars($perfil['nome']) ?></h1>
      <p  class="u-3881413f">
        <?= $usuario_logado['is_master']
            ? '⭐ Master · Acesso total'
            : htmlspecialchars($perfil['tipo_nome'] ?? '—') ?>
        · Membro desde <?= $data_br ?>
      </p>
    </div>
  </div>

  <!-- ── Card 1: Informações da conta ── -->
  <div class="perfil-card">
    <div class="card-header">
      <div>
        <h2>👤 Informações da conta</h2>
        <p>Dados de identificação do seu perfil.</p>
      </div>
    </div>
    <div class="card-body">
      <div class="info-row">
        <span class="info-label">Nome</span>
        <span class="info-value"><?= htmlspecialchars($perfil['nome']) ?></span>
      </div>
      <div class="info-row">
        <span class="info-label">E-mail</span>
        <span class="info-value"><?= htmlspecialchars($perfil['email']) ?></span>
      </div>
      <div class="info-row">
        <span class="info-label">Tipo</span>
        <span class="info-value">
          <?php if ($usuario_logado['is_master']): ?>
            <span class="badge badge-master">⭐ Master</span>
          <?php else: ?>
            <span class="badge badge-active"><?= htmlspecialchars($perfil['tipo_nome'] ?? '—') ?></span>
          <?php endif; ?>
        </span>
      </div>
      <div class="info-row">
        <span class="info-label">Login Google</span>
        <span class="info-value">
          <?php if ($tem_google): ?>
            <span class="badge badge-google">🔗 Vinculado</span>
          <?php else: ?>
            <span  class="u-1550d160">Não vinculado</span>
          <?php endif; ?>
        </span>
      </div>
      <div class="info-row">
        <span class="info-label">Cadastro</span>
        <span class="info-value"><?= $data_br ?></span>
      </div>
    </div>
  </div>

  <!-- ── Card 2: Alterar nome ── -->
  <div class="perfil-card">
    <div class="card-header">
      <div>
        <h2>✏️ Alterar nome</h2>
        <p>Atualize como seu nome aparece no painel.</p>
      </div>
    </div>
    <div class="card-body">
      <div class="feedback" id="fb-nome"></div>
      <form id="form-nome" novalidate>
        <div class="field-group">
          <div class="field-wrap">
            <label for="novo-nome">Nome completo</label>
            <input type="text" id="novo-nome" name="nome"
                   value="<?= htmlspecialchars($perfil['nome']) ?>"
                   autocomplete="name" required>
          </div>
        </div>
      </form>
    </div>
    <div class="card-footer">
      <button type="submit" form="form-nome" id="btn-nome" class="button-primary">
        <span id="btn-nome-txt">Salvar nome</span>
        <span id="btn-nome-sp"  class="u-1dbfb523"></span>
      </button>
    </div>
  </div>

  <!-- ── Card 3: Alterar senha ── -->
  <div class="perfil-card">
    <div class="card-header">
      <div>
        <h2>🔑 Alterar senha</h2>
        <p>Defina uma nova senha de acesso ao painel.</p>
      </div>
    </div>
    <div class="card-body">

      <?php if (!$tem_senha && $tem_google): ?>
        <div class="section-note">
          Você acessa o painel via Google. Para criar uma senha adicional,
          preencha os campos abaixo — assim você poderá fazer login com e-mail e senha também.
        </div>
      <?php endif; ?>

      <div class="feedback" id="fb-senha"></div>

      <form id="form-senha" novalidate>
        <div class="field-group">

          <?php if ($tem_senha): ?>
          <!-- Senha atual (obrigatória se já tem senha definida) -->
          <div class="field-wrap">
            <label for="senha-atual">Senha atual</label>
            <div class="pw-wrap">
              <input type="password" id="senha-atual" name="senha_atual"
                     placeholder="Digite sua senha atual"
                     autocomplete="current-password" required>
              <button type="button" class="pw-toggle"
                      onclick="togglePw('senha-atual', this)"
                      aria-label="Mostrar senha">👁</button>
            </div>
          </div>
          <?php endif; ?>

          <!-- Nova senha -->
          <div class="field-wrap">
            <label for="nova-senha">Nova senha</label>
            <div class="pw-wrap">
              <input type="password" id="nova-senha" name="nova_senha"
                     placeholder="Mínimo 8 caracteres"
                     autocomplete="new-password" required>
              <button type="button" class="pw-toggle"
                      onclick="togglePw('nova-senha', this)"
                      aria-label="Mostrar nova senha">👁</button>
            </div>
            <div class="pw-strength" aria-hidden="true">
              <div class="pw-strength-bar" id="bar1"></div>
              <div class="pw-strength-bar" id="bar2"></div>
              <div class="pw-strength-bar" id="bar3"></div>
            </div>
            <div class="pw-strength-label" id="pw-label"></div>
            <ul class="req-list" aria-live="polite">
              <li id="req-len">Mínimo 8 caracteres</li>
              <li id="req-upper">Uma letra maiúscula</li>
              <li id="req-num">Um número</li>
            </ul>
          </div>

          <!-- Confirmação -->
          <div class="field-wrap">
            <label for="conf-senha">Confirmar nova senha</label>
            <div class="pw-wrap">
              <input type="password" id="conf-senha" name="conf_senha"
                     placeholder="Repita a nova senha"
                     autocomplete="new-password" required>
              <button type="button" class="pw-toggle"
                      onclick="togglePw('conf-senha', this)"
                      aria-label="Mostrar confirmação">👁</button>
            </div>
            <span class="conf-err" id="conf-err">As senhas não conferem.</span>
          </div>

        </div>
      </form>
    </div>
    <div class="card-footer">
      <button type="submit" form="form-senha" id="btn-senha" class="button-primary">
        <span id="btn-senha-txt">Salvar nova senha</span>
        <span id="btn-senha-sp"  class="u-1dbfb523"></span>
      </button>
    </div>
  </div>

</main>

<!-- Toast -->
<div class="toast" id="toast"></div>

<script>
// ── Toggle senha ───────────────────────────────────────────
function togglePw(id, btn) {
  const input = document.getElementById(id);
  input.type  = input.type === 'password' ? 'text' : 'password';
  btn.textContent = input.type === 'password' ? '👁' : '🙈';
}

// ── Medidor de força ───────────────────────────────────────
document.getElementById('nova-senha').addEventListener('input', function () {
  const val   = this.value;
  const okLen = val.length >= 8;
  const okUp  = /[A-Z]/.test(val);
  const okNum = /[0-9]/.test(val);

  setReq('req-len',   okLen,  val);
  setReq('req-upper', okUp,   val);
  setReq('req-num',   okNum,  val);

  let score = 0;
  if (okLen)                      score++;
  if (okUp)                       score++;
  if (okNum)                      score++;
  if (/[^A-Za-z0-9]/.test(val)) score++;

  const bars  = ['bar1','bar2','bar3'].map(id => document.getElementById(id));
  const label = document.getElementById('pw-label');
  bars.forEach(b => b.className = 'pw-strength-bar');
  label.textContent = '';

  if (!val.length) return;

  const cls    = score <= 1 ? 'weak' : score <= 3 ? 'medium' : 'strong';
  const labels = { weak: 'Fraca', medium: 'Boa', strong: 'Forte' };

  for (let i = 0; i < Math.min(score, 3); i++) bars[i].classList.add(cls);

  label.textContent  = labels[cls];
  label.style.color  = score <= 1 ? '#ef4444' : score <= 3 ? '#f59e0b' : '#22c55e';
});

function setReq(id, ok, val) {
  const el = document.getElementById(id);
  el.className = ok ? 'ok' : (val ? 'fail' : '');
}

// ── Validação de confirmação ───────────────────────────────
document.getElementById('conf-senha').addEventListener('input', function () {
  const nova = document.getElementById('nova-senha').value;
  const err  = document.getElementById('conf-err');
  if (this.value && this.value !== nova) {
    err.classList.add('visible');
    this.classList.add('err');
  } else {
    err.classList.remove('visible');
    this.classList.remove('err');
  }
});

// ── Toast ──────────────────────────────────────────────────
function showToast(msg, tipo) {
  const t = document.getElementById('toast');
  t.textContent = msg;
  t.className   = 'toast visible ' + tipo;
  clearTimeout(t._t);
  t._t = setTimeout(() => t.classList.remove('visible'), 3200);
}

// ── Feedback ───────────────────────────────────────────────
function setFeedback(id, tipo, msg) {
  const el = document.getElementById(id);
  el.className   = 'feedback';
  el.textContent = msg;
  if (tipo) el.classList.add(tipo);
}

// ── Spinner ────────────────────────────────────────────────
function btnLoad(btnId, txtId, spId, on) {
  document.getElementById(btnId).disabled = on;
  document.getElementById(txtId).style.display = on ? 'none'         : 'inline';
  document.getElementById(spId).style.display  = on ? 'inline-block' : 'none';
}

// ── POST helper ────────────────────────────────────────────
async function post(url, data) {
  const body = new FormData();
  Object.entries(data).forEach(([k, v]) => body.append(k, v ?? ''));
  const res = await fetch(url, { method: 'POST', body });
  return res.json();
}

// ── Alterar nome ───────────────────────────────────────────
document.getElementById('form-nome').addEventListener('submit', async function (e) {
  e.preventDefault();
  setFeedback('fb-nome', '', '');
  btnLoad('btn-nome', 'btn-nome-txt', 'btn-nome-sp', true);

  try {
    const data = await post('api/perfil-nome.php', {
      nome: document.getElementById('novo-nome').value.trim(),
    });

    if (data.ok) {
      setFeedback('fb-nome', 'ok', '✅ Nome atualizado com sucesso!');
      showToast('✅ Nome atualizado!', 'ok');
    } else {
      setFeedback('fb-nome', 'err', data.msg || 'Erro ao salvar nome.');
    }
  } catch {
    setFeedback('fb-nome', 'err', 'Erro de conexão. Tente novamente.');
  }

  btnLoad('btn-nome', 'btn-nome-txt', 'btn-nome-sp', false);
});

// ── Alterar senha ──────────────────────────────────────────
document.getElementById('form-senha').addEventListener('submit', async function (e) {
  e.preventDefault();
  setFeedback('fb-senha', '', '');

  const nova = document.getElementById('nova-senha').value;
  const conf = document.getElementById('conf-senha').value;
  const err  = document.getElementById('conf-err');

  if (nova !== conf) {
    err.classList.add('visible');
    document.getElementById('conf-senha').classList.add('err');
    return;
  }

  if (nova.length < 8 || !/[A-Z]/.test(nova) || !/[0-9]/.test(nova)) {
    setFeedback('fb-senha', 'err', 'A senha não atende aos requisitos mínimos.');
    return;
  }

  btnLoad('btn-senha', 'btn-senha-txt', 'btn-senha-sp', true);

  const senhaAtual = document.getElementById('senha-atual');

  try {
    const data = await post('api/perfil-senha.php', {
      senha_atual: senhaAtual ? senhaAtual.value : '',
      nova_senha:  nova,
      conf_senha:  conf,
    });

    if (data.ok) {
      setFeedback('fb-senha', 'ok', '✅ Senha alterada com sucesso!');
      showToast('✅ Senha atualizada!', 'ok');
      this.reset();
      ['bar1','bar2','bar3'].forEach(id => {
        document.getElementById(id).className = 'pw-strength-bar';
      });
      document.getElementById('pw-label').textContent = '';
      ['req-len','req-upper','req-num'].forEach(id => {
        document.getElementById(id).className = '';
      });
    } else {
      setFeedback('fb-senha', 'err', data.msg || 'Erro ao alterar senha.');
    }
  } catch {
    setFeedback('fb-senha', 'err', 'Erro de conexão. Tente novamente.');
  }

  btnLoad('btn-senha', 'btn-senha-txt', 'btn-senha-sp', false);
});
</script>

</body>
</html>