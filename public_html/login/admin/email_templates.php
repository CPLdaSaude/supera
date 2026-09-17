<?php
require_once __DIR__ . '/../auth/guard.php';
require_once __DIR__ . '/../lib/Auditoria.php';
require_once __DIR__ . '/../lib/EmailEventos.php';

if (!$usuario_logado['is_master']) {
    http_response_code(403);
    exit('Acesso negado.');
}

$eventos = EmailEventos::catalogo();
$grupos = db()->query(
    "SELECT id, nome FROM auth_grupos WHERE ativo=1 ORDER BY nome"
)->fetchAll();

$templates = db()->query(
    "SELECT
            t.*,
            e.nome AS evento_nome,
            e.descricao AS evento_descricao,
            e.destinatario_automatico_nome,
            e.destinatario_automatico_descricao,
            e.variaveis_json
     FROM email_templates t
     LEFT JOIN email_eventos e ON e.codigo=t.tipo_gatilho
     ORDER BY COALESCE(e.nome,t.tipo_gatilho), t.nome"
)->fetchAll();

$templateGrupos = [];
try {
    $vinculos = db()->query(
        "SELECT etg.template_id, g.id, g.nome
         FROM email_template_grupos etg
         JOIN auth_grupos g ON g.id = etg.grupo_id
         ORDER BY g.nome"
    )->fetchAll();

    foreach ($vinculos as $vinculo) {
        $templateGrupos[(int)$vinculo['template_id']][] = [
            'id' => (int)$vinculo['id'],
            'nome' => (string)$vinculo['nome'],
        ];
    }
} catch (Throwable $e) {
    error_log('Falha ao carregar grupos dos templates: ' . $e->getMessage());
}

foreach ($templates as &$template) {
    $template['grupos_vinculados'] =
        $templateGrupos[(int)$template['id']] ?? [];
}
unset($template);

$historico = db()->query(
    "SELECT h.*, t.nome AS template_nome, e.nome AS evento_nome
     FROM email_envios_historico h
     LEFT JOIN email_templates t ON t.id=h.template_id
     LEFT JOIN email_eventos e ON e.codigo=h.evento_codigo
     ORDER BY h.id DESC
     LIMIT 100"
)->fetchAll();

Auditoria::registrar(
    (int)$usuario_logado['id'],
    'acesso_email_templates',
    'email_templates',
    'Acessou a central de eventos de e-mail'
);
?>
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <meta name="robots" content="noindex,nofollow">
  <title>Eventos e e-mails — Polo da Saúde</title>
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body class="page-admin">
<header class="dash-topbar">
  <a href="<?= BASE_URL ?>/dashboard.php">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde">
  </a>
  <a class="button-secondary" href="<?= BASE_URL ?>/dashboard.php">← Dashboard</a>
</header>

<main class="page-main email-center-page">
  <div class="page-header">
    <div>
      <h1>Eventos e e-mails</h1>
      <p>Configure quando enviar, para quem enviar e qual mensagem utilizar.</p>
    </div>
    <button type="button" class="button-primary" id="novoTemplate">+ Novo template</button>
  </div>

  <section class="email-event-help">
    <h2>Como funciona</h2>
    <p>Cada evento real do sistema procura templates ativos. O template define o assunto, a mensagem e os destinatários. Cada tentativa fica registrada no histórico.</p>
  </section>

  <section class="admin-card">
    <h2>Templates configurados</h2>
    <div class="table-wrapper">
      <table class="admin-table">
        <thead>
          <tr>
            <th>Evento</th>
            <th>Template</th>
            <th>Destinatários</th>
            <th>Status</th>
            <th>Ação</th>
          </tr>
        </thead>
        <tbody>
        <?php foreach ($templates as $template): ?>
          <?php
          $gruposVinculados = $template['grupos_vinculados'] ?? [];
          $nomesGrupos = array_column($gruposVinculados, 'nome');
          $destinos = [];

          if (!empty($template['enviar_destinatario_automatico'])) {
              $destinos[] =
                  'Automático: '
                  . (
                      $template['destinatario_automatico_nome']
                      ?: 'destinatário definido pelo evento'
                  );
          }

          if (!empty($template['enviar_masters'])) {
              $destinos[] = 'Todos os usuários Master';
          }

          if ($nomesGrupos) {
              $destinos[] = 'Grupos: ' . implode(', ', $nomesGrupos);
          }

          $destinoTexto = implode(' · ', $destinos);
          ?>
          <tr>
            <td>
              <strong><?= htmlspecialchars($template['evento_nome'] ?: $template['tipo_gatilho']) ?></strong>
              <small><?= htmlspecialchars($template['evento_descricao'] ?? '') ?></small>
            </td>
            <td><?= htmlspecialchars($template['nome']) ?></td>
            <td><?= htmlspecialchars($destinoTexto ?: 'Nenhum destinatário configurado') ?></td>
            <td>
              <span class="template-status <?= $template['ativo'] ? 'is-active' : 'is-inactive' ?>">
                <span class="template-status-dot" aria-hidden="true"></span>
                <?= $template['ativo'] ? 'Ativo' : 'Inativo' ?>
              </span>
            </td>
            <td class="actions">
              <button
                type="button"
                class="button-secondary button-small editar-template"
                data-template='<?= htmlspecialchars(json_encode($template, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES), ENT_QUOTES, 'UTF-8') ?>'
              >Editar</button>
              <button
                type="button"
                class="button-secondary button-small alternar-template"
                data-id="<?= (int)$template['id'] ?>"
                data-ativo="<?= $template['ativo'] ? 0 : 1 ?>"
              ><?= $template['ativo'] ? 'Desativar' : 'Ativar' ?></button>
            </td>
          </tr>
        <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  </section>

  <section class="admin-card">
    <h2>Últimas 100 tentativas</h2>
    <div class="table-wrapper">
      <table class="admin-table">
        <thead>
          <tr>
            <th>Data</th>
            <th>Evento</th>
            <th>Template</th>
            <th>Status</th>
            <th>Assunto / erro</th>
          </tr>
        </thead>
        <tbody>
        <?php foreach ($historico as $item): ?>
          <tr>
            <td><?= htmlspecialchars(date('d/m/Y H:i', strtotime($item['criado_em']))) ?></td>
            <td><?= htmlspecialchars($item['evento_nome'] ?: $item['evento_codigo']) ?></td>
            <td><?= htmlspecialchars($item['template_nome'] ?: '—') ?></td>
            <td>
              <span class="status-pill status-email-<?= htmlspecialchars($item['status']) ?>">
                <?= htmlspecialchars(ucfirst($item['status'])) ?>
              </span>
            </td>
            <td>
              <?= htmlspecialchars($item['assunto'] ?: '—') ?>
              <?php if ($item['erro']): ?><small class="text-error"><?= htmlspecialchars($item['erro']) ?></small><?php endif; ?>
            </td>
          </tr>
        <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  </section>
</main>

<div class="modal-overlay email-template-overlay" id="modalTemplate">
  <div class="modal-card email-template-modal" role="dialog" aria-modal="true" aria-labelledby="modalTitulo">
    <div class="modal-header">
      <h2 id="modalTitulo">Novo template</h2>
      <button type="button" class="modal-close" id="fecharModal">×</button>
    </div>

    <form id="formTemplate">
      <input type="hidden" id="templateId">

      <div class="form-group">
        <label for="templateEvento">Evento *</label>
        <select id="templateEvento" required>
          <option value="">Selecione...</option>
          <?php foreach ($eventos as $codigo => $evento): ?>
            <option
              value="<?= htmlspecialchars($codigo) ?>"
              data-descricao="<?= htmlspecialchars($evento['descricao'], ENT_QUOTES) ?>"
              data-variaveis="<?= htmlspecialchars(implode(', ', $evento['variaveis']), ENT_QUOTES) ?>"
              data-destino="<?= htmlspecialchars($evento['destinatario_padrao']) ?>"
              data-automatico-nome="<?= htmlspecialchars(
                  (string)($evento['destinatario_automatico_nome'] ?? ''),
                  ENT_QUOTES
              ) ?>"
              data-automatico-descricao="<?= htmlspecialchars(
                  (string)($evento['destinatario_automatico_descricao'] ?? ''),
                  ENT_QUOTES
              ) ?>"
            ><?= htmlspecialchars($evento['nome']) ?></option>
          <?php endforeach; ?>
        </select>
      </div>

      <div id="eventoAjuda" class="event-template-help"></div>

      <div class="form-grid">
        <div class="form-group">
          <label for="templateNome">Nome do template *</label>
          <input id="templateNome" required>
        </div>
        <div class="form-group">
          <label>Destinatários *</label>
          <p class="field-help">
            Escolha uma ou mais opções. O sistema elimina endereços repetidos.
          </p>
        </div>
      </div>

      <div class="email-recipient-options">
        <label
          class="email-recipient-option"
          id="automaticoOption"
          for="enviarAutomatico"
        >
          <input type="checkbox" id="enviarAutomatico">
          <span>
            <strong>Destinatário automático deste evento</strong>
            <small id="automaticoExplicacao">
              Selecione um evento para saber quem receberá.
            </small>
          </span>
        </label>

        <label
          class="email-recipient-option"
          for="enviarMasters"
        >
          <input type="checkbox" id="enviarMasters">
          <span>
            <strong>Todos os usuários Master</strong>
            <small>
              Envia para todos os usuários ativos marcados como Master.
            </small>
          </span>
        </label>
      </div>

      <div class="form-group" id="gruposBloco">
        <label>Grupos adicionais</label>
        <p class="field-help">
          Opcional. Todos os usuários ativos dos grupos selecionados receberão.
        </p>
        <div class="checkbox-grid">
          <?php foreach ($grupos as $grupo): ?>
            <label class="check-option">
              <input type="checkbox" name="grupos[]" value="<?= (int)$grupo['id'] ?>">
              <span><?= htmlspecialchars($grupo['nome']) ?></span>
            </label>
          <?php endforeach; ?>
        </div>
      </div>

      <div class="form-group">
        <label for="templateDescricao">Descrição interna</label>
        <input id="templateDescricao">
      </div>

      <div class="form-group">
        <label for="templateAssunto">Assunto *</label>
        <input id="templateAssunto" required>
      </div>

      <div class="form-group">
        <label for="templateConteudo">Mensagem HTML *</label>
        <textarea id="templateConteudo" rows="12" required></textarea>
      </div>

      <div id="feedback" class="feedback"></div>

      <div class="form-actions">
        <button type="button" class="button-secondary" id="cancelarModal">Cancelar</button>
        <button type="submit" class="button-primary">Salvar template</button>
      </div>
    </form>
  </div>
</div>

<script src="<?= BASE_URL ?>/admin/assets/email-templates.js"></script>
</body>
</html>
