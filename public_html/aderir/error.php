<?php
require_once __DIR__ . '/../login/config.php';

?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Erro no Cadastro — Polo da Saúde</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/styles/styles.css">

  <style>
    body {
      display: flex;
      flex-direction: column;
      min-height: 100vh;
      justify-content: center;
      align-items: center;
      background: var(--surface);
      padding: 20px;
    }

    .error-card {
      background: #fff;
      border-radius: var(--r-xl);
      padding: 40px;
      box-shadow: var(--shadow-1);
      text-align: center;
      max-width: 600px;
      width: 100%;
      animation: fadeSlideUp 400ms ease both;
    }

    .error-card .icon {
      font-size: 64px;
      color: #dc2626;
      margin-bottom: 20px;
    }

    .error-card h1 {
      font-size: clamp(24px, 3vw, 32px);
      margin-bottom: 16px;
    }

    .error-card p {
      color: var(--text-secondary);
      margin-bottom: 18px;
      line-height: 1.6;
    }

    .error-card .email-highlight {
      font-weight: 600;
      color: var(--text-primary);
      word-break: break-word;
    }

    .error-card .button-primary {
      width: 100%;
      margin-top: 12px;
    }
  </style>
</head>

<body>
  <div class="error-card">
    <div class="icon">❌</div>

    <h1>Ocorreu um erro no envio!</h1>

    <p>
      Não foi possível processar sua solicitação de adesão neste momento.
    </p>

    <p>
      Por favor, tente novamente dentro de alguns minutos.
    </p>

    <p>
      Caso o problema persista, entre em contato com nossa equipe de suporte pelo e-mail
      <span class="email-highlight">polodasaude@superaparque.com.br</span>.
    </p>

    <a href="<?= HOME_URL ?>/aderir/" class="button-primary">
      Voltar ao formulário
    </a>
  </div>
</body>
</html>