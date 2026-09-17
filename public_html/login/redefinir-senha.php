<?php
require_once __DIR__ . '/config.php';
iniciar_sessao();

// Se já está logado, vai ao dashboard
if (!empty($_SESSION['usuario_id'])) {
    redir(BASE_URL . '/dashboard.php');
}

$token    = trim($_GET['token'] ?? '');
$erro     = '';
$valido   = false;
$sucesso  = false;

// ── Valida o token ─────────────────────────────────────────
if (empty($token)) {
    $erro = 'Link inválido ou ausente.';
} else {
    try {
        $stmt = db()->prepare("
            SELECT t.id, t.usuario_id, t.expira_em, t.usado, u.email, u.nome
            FROM   auth_tokens_recuperacao t
            JOIN   auth_usuarios u ON u.id = t.usuario_id
            WHERE  t.token = :token
            LIMIT  1
        ");
        $stmt->execute([':token' => $token]);
        $registro = $stmt->fetch();

        if (!$registro) {
            $erro = 'Link inválido ou já utilizado.';
        } elseif ($registro['usado']) {
            $erro = 'Este link já foi utilizado. Solicite um novo.';
        } elseif (new DateTime() > new DateTime($registro['expira_em'])) {
            $erro = 'Este link expirou. Solicite um novo na tela de login.';
        } else {
            $valido = true;
        }
    } catch (PDOException $e) {
        $erro = 'Erro interno. Tente novamente.';
    }
}

// ── Processa POST (nova senha) ─────────────────────────────
if ($_SERVER['REQUEST_METHOD'] === 'POST' && $valido) {
    $nova_senha    = $_POST['nova_senha']    ?? '';
    $conf_senha    = $_POST['conf_senha']    ?? '';
    $token_post    = $_POST['token']         ?? '';
    $recap_token   = $_POST['recaptcha_token'] ?? '';

    $erros_form = [];

    if ($token_post !== $token) {
        $erros_form[] = 'Token inválido.';
    }

    if (strlen($nova_senha) < 8) {
        $erros_form[] = 'A senha deve ter pelo menos 8 caracteres.';
    }

    if (!preg_match('/[A-Z]/', $nova_senha)) {
        $erros_form[] = 'A senha deve conter pelo menos uma letra maiúscula.';
    }

    if (!preg_match('/[0-9]/', $nova_senha)) {
        $erros_form[] = 'A senha deve conter pelo menos um número.';
    }

    if ($nova_senha !== $conf_senha) {
        $erros_form[] = 'As senhas não conferem.';
    }

    if (!verificar_recaptcha($recap_token)) {
        $erros_form[] = 'Verificação de segurança falhou. Tente novamente.';
    }

    if (empty($erros_form)) {
        $hash = password_hash($nova_senha, PASSWORD_BCRYPT, ['cost' => 12]);

        try {
            // Atualiza senha e marca como não primeiro acesso
            db()->prepare("
                UPDATE auth_usuarios
                SET    senha_hash      = :hash,
                       primeiro_acesso = 0
                WHERE  id = :uid
            ")->execute([':hash' => $hash, ':uid' => $registro['usuario_id']]);

            // Invalida o token usado
            db()->prepare("
                UPDATE auth_tokens_recuperacao
                SET    usado = 1
                WHERE  token = :token
            ")->execute([':token' => $token]);

            // Destrói sessões ativas do usuário (segurança)
            db()->prepare("
                DELETE FROM auth_sessoes WHERE usuario_id = :uid
            ")->execute([':uid' => $registro['usuario_id']]);

            $sucesso = true;
        } catch (PDOException $e) {
            $erros_form[] = 'Erro ao salvar. Tente novamente.';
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
  <title>Redefinir Senha — Polo da Saúde</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

  <?php if ($valido && !$sucesso): ?>
  <script src="https://www.google.com/recaptcha/api.js?render=<?= htmlspecialchars(RECAPTCHA_SITE_KEY) ?>"></script>
  <?php endif; ?>

  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body class="page-access">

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
        <!-- ── Sucesso ── -->
        <div class="sucesso-box">
          <span class="sucesso-icon">✅</span>
          <h1>Senha redefinida!</h1>
          <p>Sua nova senha foi salva com sucesso. Agora você pode fazer login.</p>
          <a href="<?= BASE_URL ?>/index.php" class="button-primary btn-full">
            Ir para o login
          </a>
        </div>

      <?php elseif (!$valido): ?>
        <!-- ── Token inválido / expirado ── -->
        <h1>Link inválido</h1>
        <p class="subtitle"><?= htmlspecialchars($erro) ?></p>
        <a href="<?= BASE_URL ?>/index.php" class="button-primary btn-full">
          Voltar ao login
        </a>

      <?php else: ?>
        <!-- ── Formulário de nova senha ── -->
        <h1>Nova senha</h1>
        <p class="subtitle">
          Olá, <strong><?= htmlspecialchars($registro['nome']) ?></strong>. Defina sua nova senha abaixo.
        </p>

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

        <form id="form-redef" method="post" novalidate>
          <input type="hidden" name="token" value="<?= htmlspecialchars($token) ?>">

          <div class="field-group">
            <div class="field-wrap">
              <label for="nova_senha">Nova senha</label>
              <div class="pw-wrap">
                <input type="password" id="nova_senha" name="nova_senha"
                       placeholder="Mínimo 8 caracteres"
                       autocomplete="new-password" required>
                <button type="button" class="pw-toggle"
                        onclick="togglePw('nova_senha', this)"
                        aria-label="Mostrar senha">👁</button>
              </div>
              <!-- Barra de força -->
              <div class="pw-strength" id="pw-bars">
                <div class="pw-strength-bar" id="bar1"></div>
                <div class="pw-strength-bar" id="bar2"></div>
                <div class="pw-strength-bar" id="bar3"></div>
              </div>
              <span class="pw-strength-label" id="pw-label"></span>
              <span class="requisitos">
                Mínimo 8 caracteres, uma letra maiúscula e um número.
              </span>
            </div>

            <div class="field-wrap">
              <label for="conf_senha">Confirmar nova senha</label>
              <div class="pw-wrap">
                <input type="password" id="conf_senha" name="conf_senha"
                       placeholder="Repita a senha"
                       autocomplete="new-password" required>
                <button type="button" class="pw-toggle"
                        onclick="togglePw('conf_senha', this)"
                        aria-label="Mostrar senha">👁</button>
              </div>
              <div class="password-error is-hidden" id="conf-err" role="alert">As senhas não conferem.</div>
            </div>
          </div>

          <button type="submit" id="btn-redef" class="button-primary btn-full">
            <span id="btn-redef-txt">Salvar nova senha</span>
            <span id="btn-sp"  class="is-hidden"></span>
          </button>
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

// ── Medidor de força de senha ──────────────────────────────
document.getElementById('nova_senha').addEventListener('input', function () {
  const val   = this.value;
  const bars  = [document.getElementById('bar1'),
                 document.getElementById('bar2'),
                 document.getElementById('bar3')];
  const label = document.getElementById('pw-label');

  let score = 0;
  if (val.length >= 8)           score++;
  if (/[A-Z]/.test(val))         score++;
  if (/[0-9]/.test(val))         score++;
  if (/[^A-Za-z0-9]/.test(val)) score++;

  const classes = ['', 'weak', 'medium', 'medium', 'strong'];
  const labels  = ['', 'Fraca', 'Média', 'Boa', 'Forte'];

  bars.forEach(b => b.className = 'pw-strength-bar');

  if (score === 0) { label.textContent = ''; return; }

  const cls = score <= 1 ? 'weak' : score <= 3 ? 'medium' : 'strong';

  for (let i = 0; i < Math.min(score, 3); i++) {
    bars[i].classList.add(cls);
  }

  label.textContent = labels[Math.min(score, 4)];
  label.style.color = score <= 1 ? '#ef4444' : score <= 3 ? '#f59e0b' : '#22c55e';
});

// ── Validação de confirmação ────────────────────────────────
document.getElementById('conf_senha').addEventListener('blur', function () {
  const nov  = document.getElementById('nova_senha').value;
  const conf = this.value;
  const err  = document.getElementById('conf-err');
  if (conf && conf !== nov) {
    err.classList.remove('is-hidden');
    this.classList.add('err');
  } else {
    err.classList.add('is-hidden');
    this.classList.remove('err');
  }
});

// ── Submit ─────────────────────────────────────────────────
document.getElementById('form-redef').addEventListener('submit', async function (e) {
  e.preventDefault();

  const nova  = document.getElementById('nova_senha').value;
  const conf  = document.getElementById('conf_senha').value;
  const btn   = document.getElementById('btn-redef');
  const err   = document.getElementById('conf-err');

  if (nova !== conf) {
    err.classList.remove('is-hidden');
    document.getElementById('conf_senha').classList.add('err');
    return;
  }

  btn.disabled = true;
  document.getElementById('btn-redef-txt').style.display = 'none';
  document.getElementById('btn-sp').classList.remove('is-hidden');

  const siteKey = '<?= htmlspecialchars(RECAPTCHA_SITE_KEY) ?>';
  let recaptchaToken = '';
  if (siteKey) {
    await new Promise(resolve => {
      grecaptcha.ready(() => {
        grecaptcha.execute(siteKey, { action: 'redefinir_senha' }).then(t => {
          recaptchaToken = t;
          resolve();
        });
      });
    });
  }

  let hiddenRecaptcha = this.querySelector('input[name="recaptcha_token"]');
  if (!hiddenRecaptcha) {
    hiddenRecaptcha = document.createElement('input');
    hiddenRecaptcha.type = 'hidden';
    hiddenRecaptcha.name = 'recaptcha_token';
    this.appendChild(hiddenRecaptcha);
  }
  hiddenRecaptcha.value = recaptchaToken;

  // Envia o POST normalmente. Assim a resposta de sucesso é renderizada
  // na mesma requisição e o navegador não recarrega o token já consumido.
  HTMLFormElement.prototype.submit.call(this);
});
</script>
<?php endif; ?>

</body>
</html>