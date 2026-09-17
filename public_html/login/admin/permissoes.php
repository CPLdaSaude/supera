<?php
require_once __DIR__ . '/../auth/guard.php';

if (!$usuario_logado['is_master']) {
    http_response_code(403);
    exit('Acesso não autorizado.');
}

try {
    $grupos = db()->query(
        "SELECT id, nome, ativo
         FROM auth_grupos
         WHERE usar_em_permissoes = 1
         ORDER BY nome"
    )->fetchAll();

    $modulos = db()->query(
        "SELECT id, slug, nome, icone
         FROM auth_modulos
         WHERE ativo = 1
         ORDER BY ordem, nome"
    )->fetchAll();
} catch (Throwable $e) {
    error_log('Permissões: ' . $e->getMessage());
    $grupos = [];
    $modulos = [];
}

$grupoSelecionadoId = (int)(
    $_GET['grupo'] ?? ($grupos[0]['id'] ?? 0)
);

$permissoes = [];

if ($grupoSelecionadoId > 0) {
    try {
        $stmt = db()->prepare(
            "SELECT modulo_id, pode_ver, pode_editar
             FROM auth_grupo_permissoes
             WHERE grupo_id = :grupo_id"
        );
        $stmt->execute([':grupo_id' => $grupoSelecionadoId]);

        foreach ($stmt->fetchAll() as $permissao) {
            $permissoes[(int)$permissao['modulo_id']] = $permissao;
        }
    } catch (Throwable $e) {
        error_log('Permissões do grupo: ' . $e->getMessage());
    }
}

$grupoAtual = null;

foreach ($grupos as $grupo) {
    if ((int)$grupo['id'] === $grupoSelecionadoId) {
        $grupoAtual = $grupo;
        break;
    }
}
?>
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <meta name="robots" content="noindex,nofollow">
  <title>Permissões por grupo — Polo da Saúde</title>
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
      <h1>Permissões por grupo</h1>
      <p>O acesso do usuário é a soma das permissões de todos os seus grupos.</p>
    </div>
  </div>

  <div class="info-box">
    O Master mantém acesso total. Marcar “Editar” também libera
    automaticamente “Visualizar”.
  </div>

  <div class="perm-layout">
    <aside class="tipos-sidebar">
      <div class="sidebar-header">Grupos</div>

      <?php foreach ($grupos as $grupo): ?>
        <a
          href="?grupo=<?= (int)$grupo['id'] ?>"
          class="tipo-tab <?= (int)$grupo['id'] === $grupoSelecionadoId ? 'active' : '' ?>"
        >
          <div class="tipo-tab-icon">👫</div>
          <div class="tipo-tab-info">
            <span class="tipo-tab-nome">
              <?= htmlspecialchars($grupo['nome']) ?>
            </span>
            <span class="tipo-tab-status">
              <?= $grupo['ativo'] ? 'Ativo' : 'Inativo' ?>
            </span>
          </div>
        </a>
      <?php endforeach; ?>
    </aside>

    <section class="perm-panel">
      <?php if ($grupoAtual): ?>
        <div class="perm-card">
          <div class="perm-card-header">
            <div>
              <h2><?= htmlspecialchars($grupoAtual['nome']) ?></h2>
              <p>Defina os módulos disponíveis para este grupo.</p>
            </div>

            <div class="perm-quick-actions">
              <button type="button" class="button-secondary" id="liberarTudo">
                Liberar tudo
              </button>
              <button type="button" class="button-secondary" id="revogarTudo">
                Revogar tudo
              </button>
            </div>
          </div>

          <form id="formPermissoes">
            <input
              type="hidden"
              name="grupo_id"
              value="<?= $grupoSelecionadoId ?>"
            >

            <table class="perm-table">
              <thead>
                <tr>
                  <th>Módulo</th>
                  <th class="center">Visualizar</th>
                  <th class="center">Editar</th>
                </tr>
              </thead>

              <tbody>
              <?php foreach ($modulos as $modulo): ?>
                <?php
                $permissao = $permissoes[(int)$modulo['id']] ?? [
                    'pode_ver' => 0,
                    'pode_editar' => 0,
                ];
                ?>
                <tr>
                  <td>
                    <div class="mod-cell">
                      <div class="mod-cell-icon">
                        <?= htmlspecialchars($modulo['icone'] ?: '📄') ?>
                      </div>
                      <div>
                        <div class="mod-cell-nome">
                          <?= htmlspecialchars($modulo['nome']) ?>
                        </div>
                        <div class="mod-cell-slug">
                          <?= htmlspecialchars($modulo['slug']) ?>
                        </div>
                      </div>
                    </div>
                  </td>

                  <td class="center">
                    <label class="perm-toggle">
                      <input
                        type="checkbox"
                        class="cb-ver"
                        data-modulo="<?= (int)$modulo['id'] ?>"
                        <?= !empty($permissao['pode_ver']) ? 'checked' : '' ?>
                      >
                    </label>
                  </td>

                  <td class="center">
                    <label class="perm-toggle">
                      <input
                        type="checkbox"
                        class="cb-editar"
                        data-modulo="<?= (int)$modulo['id'] ?>"
                        <?= !empty($permissao['pode_editar']) ? 'checked' : '' ?>
                      >
                    </label>
                  </td>
                </tr>
              <?php endforeach; ?>
              </tbody>
            </table>

            <div class="permission-save-bar">
              <span id="statusSalvar"></span>
              <button type="submit" class="button-primary">
                Salvar permissões
              </button>
            </div>
          </form>
        </div>
      <?php endif; ?>
    </section>
  </div>
</main>

<script src="<?= BASE_URL ?>/assets/js/permissoes-grupos.js"></script>
</body>
</html>
