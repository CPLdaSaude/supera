<?php
require_once __DIR__ . '/auth/guard.php';

try {
    if ($usuario_logado['is_master']) {
        $stmt = db()->query(
            "SELECT id, slug, nome, icone, rota
             FROM auth_modulos
             WHERE ativo = 1
             ORDER BY ordem, nome"
        );
    } else {
        $stmt = db()->prepare(
            "SELECT DISTINCT
                m.id,
                m.slug,
                m.nome,
                m.icone,
                m.rota,
                m.ordem
             FROM auth_modulos m
             JOIN auth_grupo_permissoes gp
               ON gp.modulo_id = m.id
             JOIN auth_grupos g
               ON g.id = gp.grupo_id
             JOIN auth_usuarios_grupos ug
               ON ug.grupo_id = g.id
             WHERE ug.usuario_id = :usuario_id
               AND m.ativo = 1
               AND g.ativo = 1
               AND g.usar_em_permissoes = 1
               AND gp.pode_ver = 1
             ORDER BY m.ordem, m.nome"
        );
        $stmt->execute([':usuario_id' => $usuario_logado['id']]);
    }

    $modulos = $stmt->fetchAll();
} catch (Throwable $e) {
    error_log('Dashboard módulos: ' . $e->getMessage());
    $modulos = [];
}

$perfilNome = 'Master';

if (!$usuario_logado['is_master']) {
    $nomes = array_column($usuario_logado['grupos'], 'nome');
    $perfilNome = $nomes ? implode(' · ', $nomes) : 'Sem grupo';
}

$avatarLetra = mb_strtoupper(
    mb_substr($usuario_logado['nome'], 0, 1, 'UTF-8'),
    'UTF-8'
);
?>
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <meta name="robots" content="noindex,nofollow">
  <title>Painel — Polo da Saúde</title>
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body class="page-dashboard">
<header class="dash-topbar">
  <a href="<?= BASE_URL ?>/dashboard.php">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130" height="40">
  </a>

  <div class="topbar-right">
    <div class="user-pill" id="user-pill" aria-haspopup="true">
      <div class="user-avatar"><?= htmlspecialchars($avatarLetra) ?></div>

      <div class="user-info">
        <span class="u-nome">
          <?= htmlspecialchars($usuario_logado['nome']) ?>
        </span>
        <span class="u-tipo">
          <?= htmlspecialchars($perfilNome) ?>
        </span>
      </div>

      <svg width="12" height="12" viewBox="0 0 12 12"
           fill="none" class="icon-chevron">
        <path d="M2 4l4 4 4-4" stroke="currentColor"
              stroke-width="1.6" stroke-linecap="round"
              stroke-linejoin="round"/>
      </svg>

      <div class="user-dropdown" id="user-dropdown">
        <button
          type="button"
          class="dropdown-item"
          data-href="<?= BASE_URL ?>/admin/perfil.php"
        >
          👤 Meu perfil
        </button>

        <div class="dropdown-divider"></div>

        <button type="button" class="dropdown-item danger" id="btn-logout">
          🚪 Sair
        </button>
      </div>
    </div>
  </div>
</header>

<main class="dash-main">
  <div class="dash-greeting">
    <h1>
      Olá, <?= htmlspecialchars(explode(' ', $usuario_logado['nome'])[0]) ?>!

      <?php if ($usuario_logado['is_master']): ?>
        <span class="badge-master">⭐ Master</span>
      <?php endif; ?>
    </h1>

    <p>Selecione um módulo para começar.</p>
  </div>

  <p class="modulos-label">Módulos disponíveis</p>

  <div class="modulos-grid">
    <?php if (!$modulos): ?>
      <div class="modulos-empty">
        <span>🔒</span>
        <p>Nenhum módulo disponível para seus grupos.</p>
        <p class="modulos-empty-help">
          Entre em contato com o administrador.
        </p>
      </div>
    <?php else: ?>
      <?php foreach ($modulos as $modulo): ?>
        <a
          href="<?= htmlspecialchars($modulo['rota']) ?>"
          class="modulo-card"
        >
          <div class="modulo-icone">
            <?= htmlspecialchars($modulo['icone'] ?: '📄') ?>
          </div>

          <span class="modulo-nome">
            <?= htmlspecialchars(
                $modulo['slug'] === 'conferencia'
                    ? 'Conferência SUPERA'
                    : $modulo['nome']
            ) ?>
          </span>
        </a>
      <?php endforeach; ?>
    <?php endif; ?>
  </div>
</main>

<div id="overlay-logout" class="overlay-modal"
     role="dialog" aria-modal="true">
  <div class="confirm-dialog">
    <p class="confirm-dialog-icon">🚪</p>
    <h3>Sair do painel?</h3>
    <p>Você precisará fazer login novamente para acessar.</p>

    <div class="confirm-dialog-actions">
      <button type="button" class="button-secondary" id="cancelar-logout">
        Cancelar
      </button>
      <a href="<?= BASE_URL ?>/logout.php" class="button-primary">Sair</a>
    </div>
  </div>
</div>

<script src="<?= BASE_URL ?>/assets/js/dashboard.js"></script>
</body>
</html>
