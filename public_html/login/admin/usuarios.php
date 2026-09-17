<?php
require_once __DIR__ . '/../auth/guard.php';

if (!$usuario_logado['is_master']) {
    http_response_code(403);
    exit('Acesso não autorizado.');
}

try {
    $grupos = db()->query(
        "SELECT id, nome
         FROM auth_grupos
         WHERE ativo = 1
         ORDER BY nome"
    )->fetchAll();

    $usuarios = db()->query(
        "SELECT
            u.id,
            u.nome,
            u.email,
            u.ativo,
            u.primeiro_acesso,
            u.criado_em,
            u.google_id,
            u.is_master
         FROM auth_usuarios u
         ORDER BY u.criado_em DESC"
    )->fetchAll();

    $vinculos = db()->query(
        "SELECT ug.usuario_id, g.id, g.nome
         FROM auth_usuarios_grupos ug
         JOIN auth_grupos g ON g.id = ug.grupo_id
         ORDER BY g.nome"
    )->fetchAll();
} catch (Throwable $e) {
    error_log('Usuários: ' . $e->getMessage());
    $grupos = [];
    $usuarios = [];
    $vinculos = [];
}

$gruposPorUsuario = [];

foreach ($vinculos as $vinculo) {
    $gruposPorUsuario[(int)$vinculo['usuario_id']][] = [
        'id' => (int)$vinculo['id'],
        'nome' => (string)$vinculo['nome'],
    ];
}

foreach ($usuarios as &$usuario) {
    $usuario['grupos'] = $gruposPorUsuario[(int)$usuario['id']] ?? [];
}
unset($usuario);
?>
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <meta name="robots" content="noindex,nofollow">
  <title>Usuários — Polo da Saúde</title>
  <link rel="stylesheet" href="/styles/styles.css">
  <link rel="stylesheet" href="/styles/grupos-acesso.css">
</head>
<body class="page-admin">
<header class="dash-topbar">
  <a href="<?= BASE_URL ?>/dashboard.php">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde">
  </a>

  <div class="topbar-right">
    <a href="<?= BASE_URL ?>/dashboard.php" class="button-secondary">← Painel</a>
    <a href="<?= BASE_URL ?>/logout.php" class="button-secondary">Sair</a>
  </div>
</header>

<main class="page-main">
  <div class="page-header">
    <div>
      <h1>Usuários</h1>
      <p>Cada usuário pode participar de vários grupos.</p>
    </div>

    <button type="button" class="button-primary" id="novoUsuario">
      + Novo usuário
    </button>
  </div>

  <div class="table-wrap">
    <div class="table-toolbar">
      <input type="search" id="busca" placeholder="Buscar nome, e-mail ou grupo…">
    </div>

    <div class="table-wrapper">
      <table id="tabelaUsuarios">
        <thead>
          <tr>
            <th>Usuário</th>
            <th>Grupos</th>
            <th>Cadastro</th>
            <th>Status</th>
            <th>Ações</th>
          </tr>
        </thead>

        <tbody>
        <?php foreach ($usuarios as $usuario): ?>
          <?php
          $isMaster = !empty($usuario['is_master']);
          $nomesGrupos = array_column($usuario['grupos'], 'nome');
          $search = implode(' ', [
              $usuario['nome'],
              $usuario['email'],
              implode(' ', $nomesGrupos),
          ]);
          ?>
          <tr data-search="<?= htmlspecialchars(mb_strtolower($search, 'UTF-8')) ?>">
            <td>
              <strong><?= htmlspecialchars($usuario['nome']) ?></strong>
              <small><?= htmlspecialchars($usuario['email']) ?></small>
            </td>

            <td>
              <?php if ($isMaster): ?>
                <span class="access-chip is-master">Master</span>
              <?php elseif (!$nomesGrupos): ?>
                <span class="access-chip is-warning">Sem grupo</span>
              <?php else: ?>
                <div class="access-chip-list">
                  <?php foreach ($nomesGrupos as $nomeGrupo): ?>
                    <span class="access-chip">
                      <?= htmlspecialchars($nomeGrupo) ?>
                    </span>
                  <?php endforeach; ?>
                </div>
              <?php endif; ?>
            </td>

            <td>
              <?= htmlspecialchars(
                  $usuario['criado_em']
                      ? date('d/m/Y', strtotime($usuario['criado_em']))
                      : '—'
              ) ?>
            </td>

            <td>
              <?php if ($isMaster): ?>
                <span class="template-status is-active">
                  <span class="template-status-dot"></span>Master
                </span>
              <?php elseif (!$usuario['ativo']): ?>
                <span class="template-status is-inactive">
                  <span class="template-status-dot"></span>Inativo
                </span>
              <?php elseif ($usuario['primeiro_acesso']): ?>
                <span class="access-chip is-warning">Primeiro acesso</span>
              <?php else: ?>
                <span class="template-status is-active">
                  <span class="template-status-dot"></span>Ativo
                </span>
              <?php endif; ?>
            </td>

            <td>
              <?php if (!$isMaster): ?>
                <div class="row-actions">
                  <button
                    type="button"
                    class="button-secondary button-small editarUsuario"
                    data-usuario='<?= htmlspecialchars(
                        json_encode(
                            $usuario,
                            JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES
                        ),
                        ENT_QUOTES,
                        'UTF-8'
                    ) ?>'
                  >
                    Editar
                  </button>

                  <?php if ($usuario['primeiro_acesso'] && $usuario['ativo']): ?>
                    <button
                      type="button"
                      class="button-secondary button-small reenviarConvite"
                      data-id="<?= (int)$usuario['id'] ?>"
                    >
                      Reenviar convite
                    </button>
                  <?php endif; ?>

                  <button
                    type="button"
                    class="button-danger button-small excluirUsuario"
                    data-id="<?= (int)$usuario['id'] ?>"
                  >
                    Excluir
                  </button>
                </div>
              <?php endif; ?>
            </td>
          </tr>
        <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  </div>
</main>

<div class="modal-overlay" id="modalUsuario">
  <div class="modal-card access-user-modal">
    <div class="modal-header">
      <h2 id="modalTitulo">Novo usuário</h2>
      <button type="button" class="modal-close" id="fecharModal">×</button>
    </div>

    <form id="formUsuario">
      <input type="hidden" id="usuarioId" name="id">

      <div class="form-group">
        <label for="nome">Nome completo *</label>
        <input type="text" id="nome" name="nome" required>
      </div>

      <div class="form-group">
        <label for="email">E-mail *</label>
        <input type="email" id="email" name="email" required>
      </div>

      <div class="form-group">
        <label>Grupos *</label>
        <p class="field-help">
          Os módulos disponíveis e os e-mails recebidos serão determinados por
          estes grupos.
        </p>

        <div class="access-group-grid">
          <?php foreach ($grupos as $grupo): ?>
            <label class="access-group-option">
              <input
                type="checkbox"
                name="grupos_ids[]"
                value="<?= (int)$grupo['id'] ?>"
              >
              <span><?= htmlspecialchars($grupo['nome']) ?></span>
            </label>
          <?php endforeach; ?>
        </div>
      </div>

      <div id="feedback" class="feedback"></div>

      <div class="form-actions">
        <button type="button" class="button-secondary" id="cancelarModal">
          Cancelar
        </button>
        <button type="submit" class="button-primary">Salvar usuário</button>
      </div>
    </form>
  </div>
</div>

<script src="<?= BASE_URL ?>/assets/js/usuarios-grupos.js"></script>
</body>
</html>
