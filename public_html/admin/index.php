<?php
if (session_status() === PHP_SESSION_NONE) session_start();
require_once 'config.php';

$erro = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $user = trim($_POST['usuario'] ?? '');
    $pass = trim($_POST['senha'] ?? '');

    if ($user === ADMIN_USER && $pass === ADMIN_PASS) {
        $_SESSION['admin_logado'] = true;
        $_SESSION['admin_user']   = $user;
        header('Location: painel.php');
        exit;
    } else {
        $erro = 'Usuário ou senha incorretos.';
    }
}

/* já logado */
if (!empty($_SESSION['admin_logado'])) {
    header('Location: painel.php');
    exit;
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Admin – Polo da Saúde</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    :root {
      --azul-claro: #23bbe7; --azul-medio: #13677f; --ciano: #26ceff;
      --azul-escuro: #093440; --principal: #22bae5; --branco: #ffffff;
      --fundo: #071e26; --card: #0d2d38; --borda: #1a4a5c;
      --erro: #ff6b6b; --texto-sec: #a8c8d4;
    }
    body {
      font-family: 'Inter', sans-serif;
      background: var(--fundo);
      color: var(--branco);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
    }
    .card-login {
      background: var(--card);
      border: 1px solid var(--borda);
      border-radius: 20px;
      padding: 48px 40px;
      width: 100%;
      max-width: 400px;
      text-align: center;
      animation: fadeUp .4s ease;
      position: relative;
      overflow: hidden;
    }
    .card-login::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 3px;
      background: linear-gradient(90deg, var(--principal), var(--ciano));
    }
    @keyframes fadeUp {
      from { opacity:0; transform:translateY(20px); }
      to   { opacity:1; transform:translateY(0); }
    }
    .card-login img {
      max-width: 200px;
      margin: 0 auto 28px;
      display: block;
      filter: drop-shadow(0 2px 10px rgba(34,186,229,.3));
    }
    h1 {
      font-size: 1.1rem;
      font-weight: 700;
      color: var(--azul-claro);
      margin-bottom: 6px;
    }
    .sub {
      font-size: .8rem;
      color: var(--texto-sec);
      margin-bottom: 32px;
    }
    .campo { text-align: left; margin-bottom: 16px; }
    label {
      display: block;
      font-size: .75rem;
      font-weight: 600;
      color: var(--texto-sec);
      text-transform: uppercase;
      letter-spacing: .05em;
      margin-bottom: 6px;
    }
    input[type="text"], input[type="password"] {
      width: 100%;
      background: rgba(9,52,64,.6);
      border: 1.5px solid var(--borda);
      border-radius: 10px;
      color: var(--branco);
      font-family: 'Inter', sans-serif;
      font-size: .92rem;
      padding: 12px 14px;
      outline: none;
      transition: all .25s;
    }
    input:focus {
      border-color: var(--principal);
      box-shadow: 0 0 0 3px rgba(34,186,229,.15);
    }
    input::placeholder { color: rgba(168,200,212,.4); }
    .msg-erro {
      background: rgba(255,107,107,.1);
      border: 1px solid rgba(255,107,107,.3);
      border-radius: 8px;
      color: var(--erro);
      font-size: .82rem;
      padding: 10px 14px;
      margin-bottom: 16px;
      text-align: center;
    }
    .btn {
      width: 100%;
      background: linear-gradient(135deg, var(--principal), var(--ciano));
      color: var(--azul-escuro);
      font-family: 'Inter', sans-serif;
      font-size: .95rem;
      font-weight: 700;
      border: none;
      border-radius: 10px;
      padding: 14px;
      cursor: pointer;
      transition: all .3s;
      margin-top: 8px;
      letter-spacing: .02em;
    }
    .btn:hover {
      transform: translateY(-1px);
      box-shadow: 0 6px 20px rgba(34,186,229,.4);
    }
    .rodape-login {
      margin-top: 24px;
      font-size: .73rem;
      color: var(--texto-sec);
    }
  </style>
</head>
<body>
<div class="card-login">
  <img src="../bv/logo.webp" alt="Polo da Saúde" />
  <h1>Painel Administrativo</h1>
  <p class="sub">Acesso restrito à equipe do Polo da Saúde</p>

  <?php if ($erro): ?>
    <div class="msg-erro">⚠ <?= htmlspecialchars($erro) ?></div>
  <?php endif; ?>

  <form method="POST" autocomplete="off">
    <div class="campo">
      <label for="usuario">Usuário</label>
      <input type="text" id="usuario" name="usuario" placeholder="Digite o usuário" autofocus />
    </div>
    <div class="campo">
      <label for="senha">Senha</label>
      <input type="password" id="senha" name="senha" placeholder="••••••••" />
    </div>
    <button type="submit" class="btn">Entrar →</button>
  </form>

  <p class="rodape-login">© <?= date('Y') ?> Polo da Saúde – Ribeirão Preto</p>
</div>
</body>
</html>