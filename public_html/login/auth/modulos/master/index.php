<?php
// ============================================================
//  LOGIN/MODULOS/MASTER/INDEX.PHP
//  Caminho: public_html/login/modulos/master/index.php
// ============================================================

require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

// Verifica permissão (este módulo usa o slug 'master')
guard_permissao('master');

// Registra acesso
Auditoria::registrar($usuario_logado['id'], 'acesso_modulo', 'master', 'Acessou módulo Master');
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Módulo Master — Polo da Saúde</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body>

<header class="dash-topbar">
  <a href="<?= BASE_URL ?>/dashboard.php">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde">
  </a>
  <div class="topbar-right">
    <a href="<?= BASE_URL ?>/dashboard.php" class="button-secondary"  data-css-class="u-251baf38">
      ← Painel
    </a>
    <a href="<?= BASE_URL ?>/logout.php" class="button-secondary"  data-css-class="u-251baf38">
      Sair
    </a>
  </div>
</header>

<main class="page-main">
  <div class="page-header">
    <div class="page-header-left">
      <a href="<?= BASE_URL ?>/dashboard.php" class="btn-voltar" title="Voltar">←</a>
      <div>
        <h1>⚙️ Módulo Master</h1>
        <p>Gerenciamento central do sistema, usuários e permissões.</p>
      </div>
    </div>
  </div>

  <div class="cards-grid">
    <a href="<?= BASE_URL ?>/admin/usuarios.php" class="card">
      <div class="card-icon">👥</div>
      <div class="card-title">Usuários</div>
      <div class="card-desc">Gerencie os usuários do sistema, convites e acessos.</div>
    </a>

    <a href="<?= BASE_URL ?>/admin/tipos.php" class="card">
      <div class="card-icon">🏷</div>
      <div class="card-title">Tipos</div>
      <div class="card-desc">Crie e edite os tipos de vínculo (perfis de acesso).</div>
    </a>

    <a href="<?= BASE_URL ?>/admin/modulos.php" class="card">
      <div class="card-icon">🧩</div>
      <div class="card-title">Módulos</div>
      <div class="card-desc">Cadastre novos módulos e ferramentas no sistema.</div>
    </a>

    <a href="<?= BASE_URL ?>/admin/permissoes.php" class="card">
      <div class="card-icon">🔐</div>
      <div class="card-title">Permissões</div>
      <div class="card-desc">Configure quem pode ver ou editar cada módulo.</div>
    </a>

    <a href="<?= BASE_URL ?>/admin/grupos.php" class="card">
      <div class="card-icon">👫</div>
      <div class="card-title">Grupos</div>
      <div class="card-desc">Agrupe usuários para envio de emails e organização.</div>
    </a>

    <a href="<?= BASE_URL ?>/admin/email_templates.php" class="card">
      <div class="card-icon">📧</div>
      <div class="card-title">Templates Email</div>
      <div class="card-desc">Gerencie os modelos de email enviados pelo sistema.</div>
    </a>

    <a href="<?= BASE_URL ?>/admin/auditoria.php" class="card">
      <div class="card-title u-b42c3350" ><span class="card-icon u-52b492b5" >📋</span> Auditoria</div>
      <div class="card-desc">Acompanhe o histórico de ações e acessos dos usuários.</div>
    </a>

    <a href="<?= BASE_URL ?>/admin/master_cadastro.php" class="card">
      <div class="card-title u-b42c3350" ><span class="card-icon u-52b492b5" >🏢</span> Master Cadastro</div>
      <div class="card-desc">Acesso direto ao banco completo de empresas cadastradas.</div>
    </a>
  </div>
</main>

</body>
</html>
