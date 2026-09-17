<?php
// ============================================================
//  CONVITE.PHP — Primeiro acesso: usuário cria sua senha
//  Caminho: public_html/login/convite.php
// ============================================================

require_once __DIR__ . '/config.php';
iniciar_sessao();

// Se já está logado, vai ao dashboard
if (!empty($_SESSION['usuario_id'])) {
    redir(BASE_URL . '/dashboard.php');
}

$token   = trim($_GET['token'] ?? '');
$erro    = '';
$valido  = false;
$sucesso = false;
$registro = null;

// ── Valida o token de convite ──────────────────────────────
if (empty($token)) {
    $erro = 'Link de convite inválido ou ausente.';
} else {
    try {
        $stmt = db()->prepare("
            SELECT c.id, c.usuario_id, c.expira_em, c.usado,
                   u.nome, u.email, u.primeiro_acesso, u.ativo
            FROM   auth_convites c
            JOIN   auth_usuarios u ON u.id = c.usuario_id
            WHERE  c.token = :token
            LIMIT  1
        ");
        $stmt->execute([':token' => $token]);
        $registro = $stmt->fetch();

        if (!$registro) {
            $erro = 'Link de convite inválido ou já utilizado.';
        } elseif ($registro['usado']) {
            $erro = 'Este link de convite já foi utilizado. Caso precise de um novo, entre em contato com o administrador.';
        } elseif (new DateTime() > new DateTime($registro['expira_em'])) {
            $erro = 'Este link de convite expirou. Solicite um novo ao administrador.';
        } elseif (!$registro['ativo']) {
            $erro = 'Sua conta está inativa. Entre em contato com o administrador.';
        } elseif (!$registro['primeiro_acesso']) {
            $erro = 'Você já definiu sua senha. Acesse o sistema normalmente pelo login.';
        } else {
            $valido = true;
        }
    } catch (PDOException $e) {
        $erro = 'Erro interno. Tente novamente.';
    }
}

// ── Processa POST (definição da senha) ─────────────────────
$erros_form = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $valido) {
    $nova_senha  = $_POST['nova_senha']      ?? '';
    $conf_senha  = $_POST['conf_senha']      ?? '';
    $token_post  = $_POST['token']           ?? '';
    $recap_token = $_POST['recaptcha_token'] ?? '';

    if ($token_post !== $token)
        $erros_form[] = 'Token inválido.';

    if (strlen($nova_senha) < 8)
        $erros_form[] = 'A senha deve ter pelo menos 8 caracteres.';

    if (!preg_match('/[A-Z]/', $nova_senha))
        $erros_form[] = 'A senha deve conter pelo menos uma letra maiúscula.';

    if (!preg_match('/[0-9]/', $nova_senha))
        $erros_form[] = 'A senha deve conter pelo menos um número.';

    if ($nova_senha !== $conf_senha)
        $erros_form[] = 'As senhas não conferem.';

    if (!verificar_recaptcha($recap_token))
        $erros_form[] = 'Verificação de segurança falhou. Tente novamente.';

    if (empty($erros_form)) {
        $hash = password_hash($nova_senha, PASSWORD_BCRYPT, ['cost' => 12]);

        try {
            // Atualiza senha e marca primeiro acesso como concluído
            db()->prepare("
                UPDATE auth_usuarios
                SET    senha_hash      = :hash,
                       primeiro_acesso = 0
                WHERE  id              = :uid
            ")->execute([':hash' => $hash, ':uid' => $registro['usuario_id']]);

            // Invalida o convite usado
            db()->prepare("
                UPDATE auth_convites
                SET    usado = 1
                WHERE  token = :token
            ")->execute([':token' => $token]);

            $sucesso = true;
        } catch (PDOException $e) {
            $erros_form[] = 'Erro ao salvar sua senha. Tente novamente.';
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
  <title>Bem-vindo — Polo da Saúde</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

  <?php if ($valido && !$sucesso): ?>
  <script src="https://www.google.com/recaptcha/api.js?render=<?= htmlspecialchars(RECAPTCHA_SITE_KEY) ?>"></script>
  <?php endif; ?>

  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body class="page-access">

  <!-- Topbar -->
  <header class="login-topbar">
    <a href="/">
      <img src="/assets/logo3color.webp" alt="Polo da Saúde" width="160" height="48">
    </a>
    <a href="<?= HOME_URL ?>" class="button-secondary"  data-css-class="u-7ed9e9b9">
      ← Página inicial
    </a>
  </header>

  <main class="login-center">
    <div class="login-card">

      <?php if ($sucesso): ?>
      <!-- ════ SUCESSO ════ -->
      <div class="sucesso-box">
        <span class="sucesso-icon">🎉</span>
        <h1>Senha criada!</h1>
        <p>
          Tudo pronto, <strong><?= htmlspecialchars(explode(' ', $registro['nome'])[0]) ?></strong>.
          Sua senha foi definida e você já pode acessar o painel.
        </p>
        <a href="<?= BASE_URL ?>/index.php" class="button-primary btn-full">
          Ir para o login
        </a>
      </div>

      <?php elseif (!$valido): ?>
      <!-- ════ TOKEN INVÁLIDO ════ -->
      <div class="erro-token-box">
        <span class="erro-icon">🔗</span>
        <h1>Link inválido</h1>
        <p><?= htmlspecialchars($erro) ?></p>
        <a href="<?= BASE_URL ?>/index.php" class="button-secondary btn-full">
          Ir para o login
        </a>
      </div>

      <?php else: ?>
      <!-- ════ FORMULÁRIO ════ -->
      <div class="welcome-chip">👋 Primeiro acesso</div>
      <h1>Crie sua senha</h1>
      <p class="subtitle">
        Olá, <strong><?= htmlspecialchars($registro['nome']) ?></strong>!
        Você foi convidado para acessar o painel do Polo da Saúde.
        Defina sua senha abaixo para começar.
      </p>

      <div class="email-destaque">
        ✉️ <?= htmlspecialchars($registro['email']) ?>
      </div>

      <?php if (!empty($erros_form)): ?>
        <div class="erro-box">
          <?php if (count($erros_form) === 1): ?>
            <?= htmlspecialchars($erros_form[0]) ?>
          <?php else: ?>
            Corrija os erros abaixo:
            <ul>
              <?php foreach ($erros_form as $e): ?>
                <li><?= htmlspecialchars($e) ?></li>
              <?php endforeach; ?>
            </ul>
          <?php endif; ?>
        </div>
      <?php endif; ?>

      <form id="form-convite" novalidate>
        <input type="hidden" name="token" value="<?= htmlspecialchars($token) ?>">

        <div class="field-group">

          <!-- Nova senha -->
          <div class="field-wrap">
            <label for="nova_senha">Crie sua senha</label>
            <div class="pw-wrap">
              <input type="password" id="nova_senha" name="nova_senha"
                     placeholder="Mínimo 8 caracteres"
                     autocomplete="new-password" required>
              <button type="button" class="pw-toggle"
                      onclick="togglePw('nova_senha', this)"
                      aria-label="Mostrar senha">👁</button>
            </div>
            <!-- Barra de força -->
            <div class="pw-strength" id="pw-bars" aria-hidden="true">
              <div class="pw-strength-bar" id="bar1"></div>
              <div class="pw-strength-bar" id="bar2"></div>
              <div class="pw-strength-bar" id="bar3"></div>
            </div>
            <div class="pw-strength-label" id="pw-label"></div>
            <!-- Checklist de requisitos -->
            <ul class="req-list" id="req-list" aria-live="polite">
              <li id="req-len">Mínimo 8 caracteres</li>
              <li id="req-upper">Uma letra maiúscula</li>
              <li id="req-num">Um número</li>
            </ul>
          </div>

          <!-- Confirmar senha -->
          <div class="field-wrap">
            <label for="conf_senha">Confirme sua senha</label>
            <div class="pw-wrap">
              <input type="password" id="conf_senha" name="conf_senha"
                     placeholder="Repita a senha"
                     autocomplete="new-password" required>
              <button type="button" class="pw-toggle"
                      onclick="togglePw('conf_senha', this)"
                      aria-label="Mostrar confirmação">👁</button>
            </div>
            <span class="conf-err" id="conf-err">As senhas não conferem.</span>
          </div>

        </div>

        <button type="submit" id="btn-convite" class="button-primary btn-full">
          <span id="btn-txt">Criar senha e acessar</span>
          <span id="btn-sp"  class="u-97746cbd"></span>
        </button>

        <p class="termos-txt">
          Ao criar sua senha, você confirma que recebeu este convite
          de forma legítima. Protegido por reCAPTCHA · Google.
        </p>
      </form>

      <?php endif; ?>

    </div>
  </main>

<?php if ($valido && !$sucesso): ?>
<script>
// ── Toggle de senha ────────────────────────────────────────
function togglePw(id, btn) {
  const input = document.getElementById(id);
  input.type  = input.type === 'password' ? 'text' : 'password';
  btn.textContent = input.type === 'password' ? '👁' : '🙈';
}

// ── Checklist + medidor de força ───────────────────────────
const inputSenha = document.getElementById('nova_senha');

inputSenha.addEventListener('input', function () {
  const val = this.value;

  // Requisitos
  const okLen   = val.length >= 8;
  const okUpper = /[A-Z]/.test(val);
  const okNum   = /[0-9]/.test(val);

  setReq('req-len',   okLen);
  setReq('req-upper', okUpper);
  setReq('req-num',   okNum);

  // Score para barra de força
  let score = 0;
  if (okLen)                       score++;
  if (okUpper)                     score++;
  if (okNum)                       score++;
  if (/[^A-Za-z0-9]/.test(val))   score++;

  const bars  = [document.getElementById('bar1'),
                 document.getElementById('bar2'),
                 document.getElementById('bar3')];
  const label = document.getElementById('pw-label');

  bars.forEach(b => b.className = 'pw-strength-bar');
  label.textContent = '';

  if (!val.length) return;

  const cls   = score <= 1 ? 'weak' : score <= 3 ? 'medium' : 'strong';
  const labels = { weak: 'Fraca', medium: 'Boa', strong: 'Forte' };

  for (let i = 0; i < Math.min(score, 3); i++) {
    bars[i].classList.add(cls);
  }

  label.textContent = labels[cls];
  label.style.color = score <= 1 ? '#ef4444' : score <= 3 ? '#f59e0b' : '#22c55e';
});

function setReq(id, ok) {
  const el = document.getElementById(id);
  el.className = ok ? 'ok' : (document.getElementById('nova_senha').value ? 'fail' : '');
}

// ── Validação de confirmação ────────────────────────────────
document.getElementById('conf_senha').addEventListener('input', function () {
  const nov  = inputSenha.value;
  const conf = this.value;
  const err  = document.getElementById('conf-err');
  if (conf && conf !== nov) {
    err.classList.add('visible');
    this.classList.add('err');
  } else {
    err.classList.remove('visible');
    this.classList.remove('err');
  }
});

// ── Submit ─────────────────────────────────────────────────
document.getElementById('form-convite').addEventListener('submit', async function (e) {
  e.preventDefault();

  const nova = document.getElementById('nova_senha').value;
  const conf = document.getElementById('conf_senha').value;
  const btn  = document.getElementById('btn-convite');
  const err  = document.getElementById('conf-err');

  // Validação client-side básica
  if (nova.length < 8 || !/[A-Z]/.test(nova) || !/[0-9]/.test(nova)) {
    inputSenha.classList.add('err');
    inputSenha.focus();
    return;
  }

  if (nova !== conf) {
    err.classList.add('visible');
    document.getElementById('conf_senha').classList.add('err');
    return;
  }

  btn.disabled = true;
  document.getElementById('btn-txt').style.display = 'none';
  document.getElementById('btn-sp').style.display  = 'inline-block';

  // reCAPTCHA
  const siteKey = '<?= htmlspecialchars(RECAPTCHA_SITE_KEY) ?>';
  let recaptchaToken = '';
  if (siteKey) {
    await new Promise(resolve => {
      grecaptcha.ready(() => {
        grecaptcha.execute(siteKey, { action: 'convite' }).then(t => {
          recaptchaToken = t;
          resolve();
        });
      });
    });
  }

  const body = new FormData(this);
  body.append('recaptcha_token', recaptchaToken);

  try {
    const res  = await fetch('', { method: 'POST', body });
    const text = await res.text();
    // A página recarrega com estado $sucesso = true no PHP
    // Detectamos isso verificando se a resposta contém o marcador de sucesso
    if (text.includes('Senha criada!') || text.includes('sucesso-icon')) {
      // Substitui o documento inteiro
      document.open();
      document.write(text);
      document.close();
    } else {
      // Recarrega para exibir erros PHP
      document.open();
      document.write(text);
      document.close();
    }
  } catch {
    btn.disabled = false;
    document.getElementById('btn-txt').style.display = 'inline';
    document.getElementById('btn-sp').style.display  = 'none';
    alert('Erro de conexão. Tente novamente.');
  }
});
</script>
<?php endif; ?>

</body>
</html>