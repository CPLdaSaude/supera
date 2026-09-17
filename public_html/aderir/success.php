<?php
require_once __DIR__ . '/../login/config.php';

?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Sucesso! — Polo da Saúde</title>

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

    .success-card {
      background: #fff;
      border-radius: var(--r-xl);
      padding: 40px;
      box-shadow: var(--shadow-1);
      text-align: center;
      max-width: 600px;
      width: 100%;
      animation: fadeSlideUp 400ms ease both;
    }

    .success-card .icon {
      font-size: 64px;
      color: #22c55e;
      margin-bottom: 20px;
    }

    .success-card h1 {
      font-size: clamp(24px, 3vw, 32px);
      margin-bottom: 16px;
    }

    .success-card p {
      color: var(--text-secondary);
      margin-bottom: 18px;
      line-height: 1.6;
    }

    .success-card .email-highlight {
      font-weight: 600;
      color: var(--text-primary);
      word-break: break-word;
    }

    .success-card .button-primary {
      width: 100%;
      margin-top: 12px;
    }
  </style>
</head>

<body>
  <div class="success-card">
    <div class="icon">✅</div>

    <h1>Cadastro enviado com sucesso!</h1>

    <p>
      Agradecemos o seu interesse em fazer parte do Polo da Saúde!
      Sua solicitação foi recebida e nossa equipe analisará as informações enviadas.
    </p>

    <p>
      Os próximos comunicados serão enviados pelo e-mail
      <span class="email-highlight">polo@polodasauderp.com.br</span>.
    </p>

    <p>
      Fique atento à sua caixa de entrada e, caso não localize nossas mensagens,
      verifique também as pastas de spam, lixo eletrônico ou promoções.
    </p>

    <p>
      Em breve entraremos em contato com as orientações para os próximos passos.
    </p>

    <a href="<?= HOME_URL ?>" class="button-primary">
      Voltar para a página inicial
    </a>
  </div>
</body>
</html>