<?php
require_once __DIR__ . '/config.php';
iniciar_sessao();

// Se já está logado, vai direto ao dashboard
if (!empty($_SESSION['usuario_id'])) {
    redir(BASE_URL . '/dashboard.php');
}

// Mensagens de motivo de redirecionamento
$motivos = [
    'expirado'             => 'Sua sessão expirou. Faça login novamente.',
    'sem_sessao'           => 'Você precisa estar logado para acessar esta área.',
    'sessao_invalida'      => 'Sessão inválida. Faça login novamente.',
    'desativado'           => 'Seu acesso foi desativado. Entre em contato com o suporte.',
    'erro_db'              => 'Erro interno. Tente novamente.',
    'logout'               => 'Você saiu com sucesso.',
    'google_cancelado'     => 'Login com Google cancelado. Tente novamente.',
    'google_erro'          => 'Ocorreu um erro no login com Google. Tente novamente.',
    'google_nao_cadastrado'=> 'Este e-mail Google não está cadastrado no sistema. Entre em contato com o administrador.',
];
$motivo = $_GET['motivo'] ?? '';
$msg_aviso = $motivos[$motivo] ?? '';
$tipo_aviso = ($motivo === 'logout') ? 'success' : 'error';
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Acesso Restrito — Polo da Saúde</title>

  <!-- Preconnect + Google Fonts -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

  <!-- reCAPTCHA v3 -->
  <script src="https://www.google.com/recaptcha/api.js?render=<?= htmlspecialchars(RECAPTCHA_SITE_KEY) ?>"></script>

  <!-- CSS global -->
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body class="page-login">

  <!-- Barra superior -->
  <header class="login-topbar">
    <a href="/">
      <img src="/assets/logo3color.webp" alt="Polo da Saúde" width="160" height="48">
    </a>
    <a href="<?= HOME_URL ?>" class="button-secondary button-compact">
      ← Página inicial
    </a>
  </header>

  <!-- Centro -->
  <main class="login-center">
    <div class="login-card">

      <!-- Banner de motivo de redirecionamento -->
      <?php if ($msg_aviso): ?>
        <div class="redir-banner <?= $tipo_aviso ?>">
          <?= htmlspecialchars($msg_aviso) ?>
        </div>
      <?php endif; ?>

      <!-- ════════════════════════════════════════
           PAINEL 1 — LOGIN
           ════════════════════════════════════════ -->
      <div id="painel-login" class="login-panel active">
        <h1>Área restrita</h1>
        <p class="subtitle">Faça login para acessar o painel.</p>

        <!-- Erro de login -->
        <div id="login-error" class="login-error" role="alert">
          <span id="login-error-msg">E-mail ou senha incorretos.</span>
          <div class="error-links">
            <button class="btn-link" onclick="mostrarPainel('painel-recuperar')">Esqueci minha senha</button>
            <button class="btn-link" onclick="mostrarPainel('painel-suporte')">Suporte</button>
          </div>
        </div>

        <form id="form-login" novalidate>
          <div class="field-group">
            <div class="field-wrap">
              <label for="email">E-mail</label>
              <input type="email" id="email" name="email"
                     placeholder="seu@email.com.br"
                     autocomplete="email" required>
            </div>
            <div class="field-wrap">
              <label for="senha">Senha</label>
              <div class="pw-wrap">
                <input type="password" id="senha" name="senha"
                       placeholder="••••••••"
                       autocomplete="current-password" required>
                <button type="button" class="pw-toggle" onclick="toggleSenha('senha', this)" aria-label="Mostrar senha">
                  👁
                </button>
              </div>
            </div>
          </div>

          <button type="submit" id="btn-login" class="button-primary btn-full">
            <span id="btn-login-txt">Entrar</span>
            <span id="btn-login-sp"  class="is-hidden"></span>
          </button>

          <div class="login-actions-row">
            <button type="button" class="btn-link" onclick="mostrarPainel('painel-recuperar')">
              Esqueci minha senha
            </button>
            <button type="button" class="btn-link" onclick="mostrarPainel('painel-suporte')">
              Suporte
            </button>
          </div>
        </form>
<?php /* TEMPORARIAMENTE DESATIVADO */ ?>
<?php /*
        <div class="separator">ou</div>


        <a href="auth/google.php" class="btn-google">
          <!-- SVG logo Google -->
          <svg viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
            <path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>
            <path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z"/>
            <path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z"/>
            <path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.18 1.48-4.97 2.36-8.16 2.36-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z"/>
            <path fill="none" d="M0 0h48v48H0z"/>
          </svg>
          Entrar com Google
        </a>
*/ ?>

      </div>

      <!-- ════════════════════════════════════════
           PAINEL 2 — RECUPERAR SENHA
           ════════════════════════════════════════ -->
      <div id="painel-recuperar" class="login-panel">
        <button class="btn-back" onclick="mostrarPainel('painel-login')">← Voltar</button>
        <h1>Recuperar senha</h1>
        <p class="subtitle">Digite seu e-mail para receber o link de redefinição.</p>

        <div id="recuperar-success" class="status-banner success is-hidden" >
          Se o e-mail estiver cadastrado, você receberá as instruções.
        </div>

        <form id="form-recuperar" novalidate>
          <div class="field-group">
            <div class="field-wrap">
              <label for="rec-email">E-mail</label>
              <input type="email" id="rec-email" name="email"
                     placeholder="seu@email.com.br"
                     autocomplete="email" required>
            </div>
          </div>
          <button type="submit" id="btn-recuperar" class="button-primary btn-full">
            <span id="btn-recuperar-txt">Enviar link</span>
            <span id="btn-recuperar-sp"  class="is-hidden"></span>
          </button>
        </form>
      </div>

      <!-- ════════════════════════════════════════
           PAINEL 3 — SUPORTE
           ════════════════════════════════════════ -->
      <div id="painel-suporte" class="login-panel">
        <button class="btn-back" onclick="mostrarPainel('painel-login')">← Voltar</button>
        <h1>Suporte</h1>
        <p class="subtitle">Descreva sua dificuldade e entraremos em contato.</p>

        <div id="suporte-success" class="status-banner success is-hidden" >
          Mensagem enviada! Em breve retornaremos.
        </div>

        <div id="suporte-error" class="status-banner error is-hidden" >
          Não foi possível enviar. Tente novamente.
        </div>

        <form id="form-suporte" novalidate>
          <div class="field-group">
            <div class="field-wrap">
              <label for="sup-email">E-mail</label>
              <input type="email" id="sup-email" name="email"
                     placeholder="seu@email.com.br"
                     autocomplete="email" required>
            </div>
            <div class="field-wrap">
              <label for="sup-celular">Celular</label>
              <input type="tel" id="sup-celular" name="celular"
                     placeholder="(00) 00000-0000"
                     autocomplete="tel" required>
            </div>
            <div class="field-wrap">
              <label for="sup-mensagem">Mensagem</label>
              <textarea id="sup-mensagem" name="mensagem"
                        rows="4" placeholder="Descreva sua dificuldade..."
                        required class="textarea-resizable"></textarea>
            </div>
          </div>
          <button type="submit" id="btn-suporte" class="button-primary btn-full">
            <span id="btn-suporte-txt">Enviar mensagem</span>
            <span id="btn-suporte-sp"  class="is-hidden"></span>
          </button>
          <p class="suporte-info">Protegido por reCAPTCHA · Google</p>
        </form>
      </div>

    </div><!-- /.login-card -->
  </main>

<script>
// ── Troca de painéis ──────────────────────────────────────
function mostrarPainel(id) {
  document.querySelectorAll('.login-panel').forEach(p => p.classList.remove('active'));
  document.getElementById(id).classList.add('active');
}

// ── Toggle de senha ────────────────────────────────────────
function toggleSenha(inputId, btn) {
  const input = document.getElementById(inputId);
  if (input.type === 'password') {
    input.type = 'text';
    btn.textContent = '🙈';
  } else {
    input.type = 'password';
    btn.textContent = '👁';
  }
}

// ── Máscara de celular ─────────────────────────────────────
document.getElementById('sup-celular').addEventListener('input', function () {
  let v = this.value.replace(/\D/g, '').slice(0, 11);
  if (v.length > 6) v = '(' + v.slice(0,2) + ') ' + v.slice(2,7) + '-' + v.slice(7);
  else if (v.length > 2) v = '(' + v.slice(0,2) + ') ' + v.slice(2);
  else if (v.length > 0) v = '(' + v;
  this.value = v;
});

// ── Helper: spinner ────────────────────────────────────────
function btnLoading(btn, txtId, spId, loading) {
  btn.disabled = loading;
  document.getElementById(txtId).style.display = loading ? 'none' : 'inline';
  const sp = document.getElementById(spId);
  if (sp) sp.classList.toggle('is-hidden', !loading);
}

// ── Helper: token reCAPTCHA ────────────────────────────────
function getRecaptchaToken(action) {
  return new Promise((resolve) => {
    const siteKey = '<?= htmlspecialchars(RECAPTCHA_SITE_KEY) ?>';
    if (!siteKey) { resolve(''); return; }
    grecaptcha.ready(() => {
      grecaptcha.execute(siteKey, { action }).then(resolve);
    });
  });
}

// ── Formulário de LOGIN ────────────────────────────────────
document.getElementById('form-login').addEventListener('submit', async function (e) {
  e.preventDefault();
  const btn = document.getElementById('btn-login');
  const errBox = document.getElementById('login-error');
  errBox.classList.remove('visible');
  btnLoading(btn, 'btn-login-txt', 'btn-login-sp', true);

  const token = await getRecaptchaToken('login');

  const body = new FormData();
  body.append('email', document.getElementById('email').value.trim());
  body.append('senha', document.getElementById('senha').value);
  body.append('recaptcha_token', token);

  try {
    const res  = await fetch('auth/login.php', { method: 'POST', body });
    const data = await res.json();
    if (data.ok) {
      window.location.href = data.redirect;
    } else {
      document.getElementById('login-error-msg').textContent = data.msg || 'E-mail ou senha incorretos.';
      errBox.classList.add('visible');
      btnLoading(btn, 'btn-login-txt', 'btn-login-sp', false);
    }
  } catch {
    document.getElementById('login-error-msg').textContent = 'Erro de conexão. Tente novamente.';
    errBox.classList.add('visible');
    btnLoading(btn, 'btn-login-txt', 'btn-login-sp', false);
  }
});

// ── Formulário de RECUPERAR SENHA ─────────────────────────
document.getElementById('form-recuperar').addEventListener('submit', async function (e) {
  e.preventDefault();
  const btn = document.getElementById('btn-recuperar');
  btnLoading(btn, 'btn-recuperar-txt', 'btn-recuperar-sp', true);

  const token = await getRecaptchaToken('recuperar_senha');
  const body  = new FormData();
  body.append('email', document.getElementById('rec-email').value.trim());
  body.append('recaptcha_token', token);

  try {
    await fetch('auth/recuperar-senha.php', { method: 'POST', body });
    // Sempre mostra sucesso (não revela se e-mail existe)
    document.getElementById('recuperar-success').classList.remove('is-hidden');
    document.getElementById('form-recuperar').classList.add('is-hidden');
  } catch {
    document.getElementById('recuperar-success').classList.remove('is-hidden');
    document.getElementById('form-recuperar').classList.add('is-hidden');
  }
});

// ── Formulário de SUPORTE ──────────────────────────────────
document.getElementById('form-suporte').addEventListener('submit', async function (e) {
  e.preventDefault();
  const btn = document.getElementById('btn-suporte');
  document.getElementById('suporte-success').classList.add('is-hidden');
  document.getElementById('suporte-error').classList.add('is-hidden');
  btnLoading(btn, 'btn-suporte-txt', 'btn-suporte-sp', true);

  const token = await getRecaptchaToken('suporte');
  const body  = new FormData();
  body.append('email',    document.getElementById('sup-email').value.trim());
  body.append('celular',  document.getElementById('sup-celular').value.trim());
  body.append('mensagem', document.getElementById('sup-mensagem').value.trim());
  body.append('recaptcha_token', token);

  try {
    const res  = await fetch('auth/suporte.php', { method: 'POST', body });
    const data = await res.json();
    if (data.ok) {
      document.getElementById('suporte-success').classList.remove('is-hidden');
      document.getElementById('form-suporte').classList.add('is-hidden');
    } else {
      document.getElementById('suporte-error').classList.remove('is-hidden');
      btnLoading(btn, 'btn-suporte-txt', 'btn-suporte-sp', false);
    }
  } catch {
    document.getElementById('suporte-error').classList.remove('is-hidden');
    btnLoading(btn, 'btn-suporte-txt', 'btn-suporte-sp', false);
  }
});
</script>

</body>
</html>