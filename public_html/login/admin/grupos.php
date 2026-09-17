<?php
require_once __DIR__ . '/../auth/guard.php';

if (!$usuario_logado['is_master']) {
    http_response_code(403);
    exit('Acesso não autorizado.');
}

try {
    $grupos = db()->query(
        "SELECT
            g.id,
            g.nome,
            g.descricao,
            g.ativo,
            g.criado_em,
            COUNT(ug.usuario_id) AS total_usuarios
         FROM auth_grupos g
         LEFT JOIN auth_usuarios_grupos ug
           ON ug.grupo_id = g.id
         GROUP BY
            g.id,
            g.nome,
            g.descricao,
            g.ativo,
            g.criado_em
         ORDER BY g.nome"
    )->fetchAll();
} catch (Throwable $e) {
    error_log('Falha ao carregar grupos: ' . $e->getMessage());
    $grupos = [];
}
?>
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <meta name="robots" content="noindex,nofollow">
  <title>Grupos — Polo da Saúde</title>
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body class="page-admin">

<header class="dash-topbar">
  <a href="<?= BASE_URL ?>/dashboard.php">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde">
  </a>

  <div class="topbar-right">
    <a href="<?= BASE_URL ?>/dashboard.php" class="button-secondary">
      ← Painel
    </a>
    <a href="<?= BASE_URL ?>/logout.php" class="button-secondary">
      Sair
    </a>
  </div>
</header>

<main class="page-main">
  <div class="page-header">
    <div>
      <h1>Grupos</h1>
      <p>Organize usuários para comunicações e responsabilidades.</p>
    </div>

    <button type="button" class="button-primary" id="novoGrupo">
      + Novo grupo
    </button>
  </div>

  <div class="table-wrap">
    <div class="table-wrapper">
      <table>
        <thead>
          <tr>
            <th>Nome</th>
            <th>Descrição</th>
            <th>Usuários</th>
            <th>Status</th>
            <th>Ações</th>
          </tr>
        </thead>

        <tbody>
        <?php if (!$grupos): ?>
          <tr>
            <td colspan="5" class="table-empty">Nenhum grupo cadastrado.</td>
          </tr>
        <?php endif; ?>

        <?php foreach ($grupos as $grupo): ?>
          <tr>
            <td><strong><?= htmlspecialchars($grupo['nome']) ?></strong></td>
            <td><?= htmlspecialchars($grupo['descricao'] ?: '—') ?></td>
            <td><?= (int)$grupo['total_usuarios'] ?></td>
            <td>
              <span class="template-status <?= $grupo['ativo'] ? 'is-active' : 'is-inactive' ?>">
                <span class="template-status-dot"></span>
                <?= $grupo['ativo'] ? 'Ativo' : 'Inativo' ?>
              </span>
            </td>
            <td>
              <div class="row-actions">
                <button
                  type="button"
                  class="button-secondary button-small editar-grupo"
                  data-grupo='<?= htmlspecialchars(
                      json_encode($grupo, JSON_UNESCAPED_UNICODE),
                      ENT_QUOTES,
                      'UTF-8'
                  ) ?>'
                >
                  Editar
                </button>

                <button
                  type="button"
                  class="button-secondary button-small usuarios-grupo"
                  data-id="<?= (int)$grupo['id'] ?>"
                  data-nome="<?= htmlspecialchars($grupo['nome'], ENT_QUOTES) ?>"
                >
                  Usuários
                </button>

                <button
                  type="button"
                  class="button-secondary button-small alternar-grupo"
                  data-id="<?= (int)$grupo['id'] ?>"
                  data-ativo="<?= $grupo['ativo'] ? 0 : 1 ?>"
                >
                  <?= $grupo['ativo'] ? 'Desativar' : 'Ativar' ?>
                </button>
              </div>
            </td>
          </tr>
        <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  </div>
</main>

<div class="modal-overlay" id="modalGrupo">
  <div class="modal-card group-edit-modal">
    <div class="modal-header">
      <h2 id="modalGrupoTitulo">Novo grupo</h2>
      <button type="button" class="modal-close" data-close="modalGrupo">×</button>
    </div>

    <form id="formGrupo">
      <input type="hidden" id="grupoId">

      <div class="form-group">
        <label for="grupoNome">Nome *</label>
        <input type="text" id="grupoNome" required>
      </div>

      <div class="form-group">
        <label for="grupoDescricao">Descrição</label>
        <textarea id="grupoDescricao" rows="4"></textarea>
      </div>

      <div id="feedbackGrupo" class="feedback"></div>

      <div class="form-actions">
        <button type="button" class="button-secondary" data-close="modalGrupo">
          Cancelar
        </button>
        <button type="submit" class="button-primary">Salvar grupo</button>
      </div>
    </form>
  </div>
</div>

<div class="modal-overlay" id="modalUsuarios">
  <div class="modal-card group-users-modal" role="dialog" aria-modal="true">
    <div class="modal-header">
      <div>
        <h2>Usuários do grupo</h2>
        <p id="nomeGrupoUsuarios" class="modal-sub"></p>
      </div>
      <button type="button" class="modal-close" data-close="modalUsuarios">×</button>
    </div>

    <p class="group-users-instruction">
      Faça todas as inclusões e exclusões necessárias. As mudanças só serão
      gravadas ao clicar em <strong>Salvar usuários</strong>.
    </p>

    <div id="feedbackUsuarios" class="feedback"></div>

    <div class="group-users-grid">
      <section class="group-users-column">
        <div class="group-users-column-header">
          <h3>No grupo</h3>
          <span id="totalNoGrupo" class="count-pill">0</span>
        </div>
        <div class="group-users-list" id="listaNoGrupo"></div>
      </section>

      <section class="group-users-column">
        <div class="group-users-column-header">
          <h3>Disponíveis</h3>
          <span id="totalDisponiveis" class="count-pill">0</span>
        </div>
        <div class="group-users-list" id="listaDisponiveis"></div>
      </section>
    </div>

    <div class="form-actions group-users-actions">
      <button type="button" class="button-secondary" data-close="modalUsuarios">
        Cancelar
      </button>
      <button type="button" class="button-primary" id="salvarUsuariosGrupo">
        Salvar usuários
      </button>
    </div>
  </div>
</div>

<script src="<?= BASE_URL ?>/admin/assets/grupos.js"></script>
</body>
</html>
