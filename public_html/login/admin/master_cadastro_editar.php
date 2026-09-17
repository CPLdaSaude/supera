<?php
// ============================================================
//  ADMIN/MASTER_CADASTRO.PHP — Gerenciamento de Cadastros
//  Caminho: public_html/login/admin/master_cadastro.php
// ============================================================

require_once __DIR__ . '/../auth/guard.php';
require_once __DIR__ . '/../lib/Auditoria.php';
require_once __DIR__ . '/../lib/EmailEventos.php';

// Verifica se é Master
if (!$usuario_logado['is_master']) {
    http_response_code(403);
    exit('Acesso negado. Apenas Masters podem acessar esta página.');
}

function db_adesoes(): PDO { return db_inscricao(); }

// Função para formatar CNPJ
function formatarCNPJ($cnpj) {
    $cnpj = preg_replace('/\D/', '', $cnpj);
    if (strlen($cnpj) !== 14) return $cnpj;
    return substr($cnpj, 0, 2) . '.' . substr($cnpj, 2, 3) . '.' . substr($cnpj, 5, 3) . '/' . substr($cnpj, 8, 4) . '-' . substr($cnpj, 12, 2);
}

$adesao_id = (int)($_GET['id'] ?? 0);
$adesao = null;
$erro = '';
$sucesso = false;
$avisoEmail = '';

// Carrega dados da adesão
if ($adesao_id > 0) {
    try {
        $stmt = db_adesoes()->prepare("SELECT * FROM adesoes WHERE id = :id LIMIT 1");
        $stmt->execute([':id' => (int)$adesao_id]);
        $adesao = $stmt->fetch();
        if (!$adesao) {
            $erro = 'Adesão não encontrada.';
        }
    } catch (PDOException $e) {
        $erro = 'Erro ao carregar adesão.';
    }
}

// Processa POST para salvar alterações
if ($_SERVER['REQUEST_METHOD'] === 'POST' && $adesao_id > 0) {
    try {
        $campos = [
            'nome_fantasia', 'sem_cnpj', 'cnpj', 'razao_social', 'cnae_principal', 'cnaes_secundarios', 'endereco', 'numero', 'complemento',
            'bairro', 'cidade', 'estado', 'cep', 'rep_nome', 'rep_estado_civil', 'rep_cargo', 'rep_rg',
            'rep_cpf', 'rep_celular', 'rep_email', 'adm_nome', 'adm_email', 'adm_celular', 'fin_nome',
            'fin_email', 'fin_celular', 'supera_vinculo', 'ativo', 'ct', 'plano', 'dados_conferidos',
            'contrato_gerado', 'val_cnpj', 'incluido_agenda_grupo', 'filiacao_concluida', 'motivo_rejeicao'
        ];

        $dadosConferidosAntes = !empty($adesao['dados_conferidos']);
        $ctAntes = !empty($adesao['ct']);
        $ativoAntes = !empty($adesao['ativo']);
        $valCnpjAntes = (int)($adesao['val_cnpj'] ?? 0);
        $motivoAntes = trim((string)($adesao['motivo_rejeicao'] ?? ''));
        $updates = [];
        $params = [':id' => (int)$adesao_id];
        foreach (['sem_cnpj','ativo','ct','incluido_agenda_grupo','dados_conferidos','filiacao_concluida','contrato_gerado'] as $booleano) {
            $_POST[$booleano] = !empty($_POST[$booleano]) ? 1 : 0;
        }

        foreach ($campos as $campo) {
            if (isset($_POST[$campo])) {
                $valor = $_POST[$campo];
                
                // Tratamento especial para campos booleanos
                if (in_array($campo, ['sem_cnpj', 'ativo', 'ct', 'incluido_agenda_grupo', 'dados_conferidos', 'filiacao_concluida', 'contrato_gerado'], true)) {
                    $valor = $valor ? 1 : 0;
                }
                
                // Tratamento para campos vazios
                if ($valor === '' && in_array($campo, ['cnpj', 'razao_social', 'cnae_principal', 'cnaes_secundarios', 'complemento', 'plano'])) {
                    $valor = null;
                }
                
                $updates[] = "$campo = :$campo";
                $params[":$campo"] = $valor;
            }
        }

        $podeConcluirFiliacao =
            (!empty($_POST['sem_cnpj']) || (int)($_POST['val_cnpj'] ?? 0) === 1)
            && !empty($_POST['ct'])
            && !empty($_POST['incluido_agenda_grupo'])
            && !empty($_POST['dados_conferidos']);

        if (!empty($_POST['filiacao_concluida']) && !$podeConcluirFiliacao) {
            $_POST['filiacao_concluida'] = 0;
            $params[':filiacao_concluida'] = 0;
        }

        if (!empty($updates)) {
            $sql = "UPDATE adesoes SET " . implode(', ', $updates) . " WHERE id = :id";
            $stmt = db_adesoes()->prepare($sql);
            $stmt->execute($params);

            if (!empty($_POST['dados_conferidos'])) {
                db_adesoes()->prepare("UPDATE adesoes SET data_conferencia = COALESCE(data_conferencia, NOW()) WHERE id = :id")->execute([':id'=>(int)$adesao_id]);
            }

            Auditoria::registrar($_SESSION['usuario_id'], 'master_cadastro_editado', 'master_cadastro',
                "Master editou cadastro da adesão #$adesao_id");

            $sucesso = true;

            $dadosConferidosDepois = !empty($_POST['dados_conferidos']);
            if (!$dadosConferidosAntes && $dadosConferidosDepois) {
                $gatilho = (($_POST['supera_vinculo'] ?? $adesao['supera_vinculo']) === 'sim')
                    ? 'master_conferencia_aprovada_supera'
                    : 'master_conferencia_aprovada_juridico';
                $resultadoEmail = EmailEventos::disparar($gatilho, [
                    'empresa' => (string)($_POST['nome_fantasia'] ?? $adesao['nome_fantasia']),
                    'razao_social' => (string)($_POST['razao_social'] ?? $adesao['razao_social'] ?? ''),
                    'cnpj' => (string)($_POST['cnpj'] ?? $adesao['cnpj'] ?? ''),
                    'usuario' => (string)$usuario_logado['nome'],
                    'data_hora' => date('d/m/Y H:i'),
                    'link' => $gatilho === 'master_conferencia_aprovada_supera'
                        ? BASE_URL . '/modulos/conferencia/'
                        : BASE_URL . '/modulos/juridico/'
                ]);
                if (!empty($resultadoEmail['falhas'])) {
                    $avisoEmail = 'Os dados foram salvos, mas houve falha em uma ou mais comunicações por e-mail.';
                }
            }
            
            $ctDepois = !empty($_POST['ct']);
            $ativoDepois = !empty($_POST['ativo']);
            $valCnpjDepois = (int)($_POST['val_cnpj'] ?? 0);
            $motivoDepois = trim((string)($_POST['motivo_rejeicao'] ?? ''));

            $dadosEvento = [
                'empresa' => (string)($_POST['nome_fantasia'] ?? $adesao['nome_fantasia']),
                'razao_social' => (string)($_POST['razao_social'] ?? $adesao['razao_social'] ?? ''),
                'cnpj' => (string)($_POST['cnpj'] ?? $adesao['cnpj'] ?? ''),
                'usuario' => (string)$usuario_logado['nome'],
                'data_hora' => date('d/m/Y H:i'),
                'link' => BASE_URL . '/admin/master_cadastro_editar.php?id=' . $adesao_id,
            ];

            if (!$ctAntes && $ctDepois) {
                EmailEventos::disparar('ct_empresa_habilitada', $dadosEvento);
            } elseif ($ctAntes && !$ctDepois) {
                EmailEventos::disparar('ct_empresa_desabilitada', $dadosEvento);
            }

            if (!$ativoAntes && $ativoDepois) {
                EmailEventos::disparar('empresa_ativada', $dadosEvento);
            } elseif ($ativoAntes && !$ativoDepois) {
                EmailEventos::disparar('empresa_desativada', $dadosEvento);
            }

            $entrouPendencia =
                ($valCnpjAntes !== 2 && $valCnpjDepois === 2)
                || ($motivoAntes === '' && $motivoDepois !== '');

            if ($entrouPendencia) {
                $dadosEvento['motivo'] = $motivoDepois !== ''
                    ? $motivoDepois
                    : 'O CNPJ foi marcado como não conferente.';
                EmailEventos::disparar('master_conferencia_irregular', $dadosEvento);
            }

            // Recarrega os dados
            $stmt = db_adesoes()->prepare("SELECT * FROM adesoes WHERE id = :id LIMIT 1");
            $stmt->execute([':id' => (int)$adesao_id]);
            $adesao = $stmt->fetch();
        }
    } catch (Throwable $e) {
        $erro = 'Erro ao salvar alterações: ' . $e->getMessage();
    }
}

Auditoria::registrar($_SESSION['usuario_id'], 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro');
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Editar cadastro — Polo da Saúde</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/styles/styles.css">
</head>
<body>

<!-- ── Topbar ──────────────────────────────────────────────── -->
<header class="dash-topbar">
  <a href="<?= BASE_URL ?>/dashboard.php">
    <img src="/assets/logo3color.webp" alt="Polo da Saúde" width="130" height="40">
  </a>
  <div class="topbar-right">
    <a href="<?= BASE_URL ?>/admin/master_cadastro.php" class="button-secondary"  data-css-class="u-517252cd">
      ← Cadastros
    </a>
    <a href="<?= BASE_URL ?>/logout.php" class="button-secondary"  data-css-class="u-517252cd">
      Sair
    </a>
  </div>
</header>

<!-- ── Container ────────────────────────────────────────────── -->
<div class="page-container master-cadastro-page">

  <!-- Conteúdo Principal -->
  <main class="page-main master-edit-main">

    <?php if ($adesao_id <= 0 || $erro): ?>
      <div class="empty-state">
        <p  class="u-02be1748">📋</p>
        <p><strong><?= $erro ?: 'Cadastro inválido.' ?></strong></p>
      </div>
    <?php else: ?>

      <div class="page-header">
        <h1>Master Cadastro</h1>
        <p>Edite todos os dados da empresa #<?= $adesao['id'] ?></p>
      </div>

      <?php if ($sucesso): ?>
        <div class="msg msg-sucesso">✓ Alterações salvas com sucesso!</div>
      <?php endif; ?>
      <?php if ($avisoEmail): ?>
        <div class="msg msg-aviso"><?= htmlspecialchars($avisoEmail) ?></div>
      <?php endif; ?>

      <form method="POST" class="form-card" enctype="multipart/form-data">
        <input type="hidden" name="ct" value="0"><input type="hidden" name="incluido_agenda_grupo" value="0"><input type="hidden" name="filiacao_concluida" value="0"><input type="hidden" name="ativo" value="0">

        <!-- Dados da Empresa -->
        <div class="form-section">
          <div class="form-section-title">Dados da Empresa</div>

          <div class="form-grid">
            <div class="form-group">
              <label for="nome_fantasia">Nome Fantasia *</label>
              <input
                type="text"
                id="nome_fantasia"
                name="nome_fantasia"
                value="<?= htmlspecialchars($adesao['nome_fantasia']) ?>"
                required
              >
            </div>

            <div class="form-group checkbox">
              <input
                type="checkbox"
                id="sem_cnpj"
                name="sem_cnpj"
                <?= $adesao['sem_cnpj'] ? 'checked' : '' ?>
              >
              <label for="sem_cnpj">Sem CNPJ</label>
            </div>

            <div class="form-group">
              <label for="cnpj">CNPJ</label>
              <input
                type="text"
                id="cnpj"
                name="cnpj"
                value="<?= htmlspecialchars($adesao['cnpj'] ?? '') ?>"
              >
            </div>
          </div>

          <input
            type="hidden"
            id="val_cnpj"
            name="val_cnpj"
            value="<?= htmlspecialchars((string)($adesao['val_cnpj'] ?? '')) ?>"
          >
        </div>

        <!-- Endereço -->
        <div class="form-section">
          <div class="form-section-title">Endereço</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="endereco">Endereço *</label>
              <input type="text" id="endereco" name="endereco" value="<?= htmlspecialchars($adesao['endereco']) ?>" required>
            </div>
            <div class="form-group">
              <label for="numero">Número *</label>
              <input type="text" id="numero" name="numero" value="<?= htmlspecialchars($adesao['numero']) ?>" required>
            </div>
            <div class="form-group">
              <label for="complemento">Complemento</label>
              <input type="text" id="complemento" name="complemento" value="<?= htmlspecialchars($adesao['complemento'] ?? '') ?>">
            </div>
            <div class="form-group">
              <label for="bairro">Bairro *</label>
              <input type="text" id="bairro" name="bairro" value="<?= htmlspecialchars($adesao['bairro']) ?>" required>
            </div>
            <div class="form-group">
              <label for="cidade">Cidade *</label>
              <input type="text" id="cidade" name="cidade" value="<?= htmlspecialchars($adesao['cidade']) ?>" required>
            </div>
            <div class="form-group">
              <label for="estado">Estado *</label>
              <input type="text" id="estado" name="estado" value="<?= htmlspecialchars($adesao['estado']) ?>" maxlength="2" required>
            </div>
            <div class="form-group">
              <label for="cep">CEP *</label>
              <input type="text" id="cep" name="cep" value="<?= htmlspecialchars($adesao['cep']) ?>" required>
            </div>
          </div>
        </div>

        <!-- Representante Legal -->
        <div class="form-section">
          <div class="form-section-title">Representante Legal</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="rep_nome">Nome *</label>
              <input type="text" id="rep_nome" name="rep_nome" value="<?= htmlspecialchars($adesao['rep_nome']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_estado_civil">Estado Civil *</label>
              <input type="text" id="rep_estado_civil" name="rep_estado_civil" value="<?= htmlspecialchars($adesao['rep_estado_civil']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_cargo">Cargo *</label>
              <input type="text" id="rep_cargo" name="rep_cargo" value="<?= htmlspecialchars($adesao['rep_cargo']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_rg">RG *</label>
              <input type="text" id="rep_rg" name="rep_rg" value="<?= htmlspecialchars($adesao['rep_rg']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_cpf">CPF *</label>
              <input type="text" id="rep_cpf" name="rep_cpf" value="<?= htmlspecialchars($adesao['rep_cpf']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_celular">Celular *</label>
              <input type="text" id="rep_celular" name="rep_celular" value="<?= htmlspecialchars($adesao['rep_celular']) ?>" required>
            </div>
            <div class="form-group">
              <label for="rep_email">Email *</label>
              <input type="email" id="rep_email" name="rep_email" value="<?= htmlspecialchars($adesao['rep_email']) ?>" required>
            </div>
          </div>
        </div>

        <!-- Administrativo -->
        <div class="form-section">
          <div class="form-section-title">Contato Administrativo</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="adm_nome">Nome *</label>
              <input type="text" id="adm_nome" name="adm_nome" value="<?= htmlspecialchars($adesao['adm_nome']) ?>" required>
            </div>
            <div class="form-group">
              <label for="adm_email">Email *</label>
              <input type="email" id="adm_email" name="adm_email" value="<?= htmlspecialchars($adesao['adm_email']) ?>" required>
            </div>
            <div class="form-group">
              <label for="adm_celular">Celular *</label>
              <input type="text" id="adm_celular" name="adm_celular" value="<?= htmlspecialchars($adesao['adm_celular']) ?>" required>
            </div>
          </div>
        </div>

        <!-- Financeiro -->
        <div class="form-section">
          <div class="form-section-title">Contato Financeiro</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="fin_nome">Nome *</label>
              <input type="text" id="fin_nome" name="fin_nome" value="<?= htmlspecialchars($adesao['fin_nome']) ?>" required>
            </div>
            <div class="form-group">
              <label for="fin_email">Email *</label>
              <input type="email" id="fin_email" name="fin_email" value="<?= htmlspecialchars($adesao['fin_email']) ?>" required>
            </div>
            <div class="form-group">
              <label for="fin_celular">Celular *</label>
              <input type="text" id="fin_celular" name="fin_celular" value="<?= htmlspecialchars($adesao['fin_celular']) ?>" required>
            </div>
          </div>
        </div>

        <!-- Vínculo SUPERA e Status -->
        <div class="form-section">
          <div class="form-section-title">Vínculo e Status</div>
          <div class="form-grid">
            <div class="form-group">
              <label for="supera_vinculo">Vínculo SUPERA *</label>
              <select id="supera_vinculo" name="supera_vinculo" required>
                <option value="sim" <?= $adesao['supera_vinculo'] === 'sim' ? 'selected' : '' ?>>Sim</option>
                <option value="nao" <?= $adesao['supera_vinculo'] === 'nao' ? 'selected' : '' ?>>Não</option>
              </select>
            </div>
            <div class="form-group">
              <label for="plano">Plano</label>
              <input type="text" id="plano" name="plano" value="<?= htmlspecialchars($adesao['plano'] ?? '') ?>">
            </div>
          </div>
        </div>

        <div class="master-workflow-divider" aria-hidden="true">
          <span></span>
          <strong>Conferência final e comandos operacionais</strong>
          <span></span>
        </div>

        <!-- Etapas operacionais -->
        <section class="master-workflow-panel" aria-labelledby="workflow-title">
          <div class="master-workflow-header">
            <p class="page-eyebrow">Conferência operacional</p>
            <h2 id="workflow-title">Etapas para concluir a filiação</h2>
            <p>
              Execute os passos abaixo na ordem indicada. A filiação só poderá
              ser concluída quando os passos 1 a 4 estiverem concluídos.
            </p>
          </div>

          <div class="master-workflow-step">
            <div class="workflow-step-number">1</div>

            <div class="workflow-step-content">
              <h3>Validar o CNPJ e os dados empresariais</h3>
              <p>
                Consulte o CNPJ, compare o nome fantasia e confirme a razão
                social retornada.
              </p>

              <div class="workflow-cnpj-stack">
                <div class="form-group">
                  <label for="workflow_cnpj">CNPJ</label>
                  <input
                    type="text"
                    id="workflow_cnpj"
                    value="<?= htmlspecialchars($adesao['cnpj'] ?? '') ?>"
                  >
                </div>

                <div class="form-group">
                  <label for="workflow_nome_fantasia">Nome fantasia</label>
                  <input
                    type="text"
                    id="workflow_nome_fantasia"
                    value="<?= htmlspecialchars($adesao['nome_fantasia'] ?? '') ?>"
                  >
                </div>

                <div class="workflow-cnpj-action">
                  <button
                    type="button"
                    class="button-primary"
                    id="btnConsultarCnpjFinal"
                  >
                    🔍 Validar CNPJ
                  </button>
                </div>

                <small id="cnpjApiStatusFinal" class="field-help">
                  Clique em “Validar CNPJ” para consultar os dados.
                </small>

                <div
                  id="cnpjSavedStatus"
                  class="cnpj-saved-status <?= (int)($adesao['val_cnpj'] ?? 0) === 1 ? 'is-success' : ((int)($adesao['val_cnpj'] ?? 0) === 2 ? 'is-error' : 'is-pending') ?>"
                  data-cnpj-status="<?= (int)($adesao['val_cnpj'] ?? 0) ?>"
                >
                  <?php if ((int)($adesao['val_cnpj'] ?? 0) === 1): ?>
                    ✓ CNPJ conferido pelo Master.
                  <?php elseif ((int)($adesao['val_cnpj'] ?? 0) === 2): ?>
                    ✕ CNPJ marcado como não conferente. Corrija o CNPJ ou faça uma nova validação.
                  <?php else: ?>
                    ○ CNPJ ainda não conferido.
                  <?php endif; ?>
                </div>

                <div id="cnpjResultadoFinal" class="workflow-cnpj-result">
                  <div class="form-group">
                    <label for="razao_social">Razão social retornada</label>
                    <input
                      type="text"
                      id="razao_social"
                      name="razao_social"
                      value="<?= htmlspecialchars($adesao['razao_social'] ?? '') ?>"
                    >
                  </div>

                  <div class="form-group">
                    <label>CNAE principal</label>
                    <div id="cnaePrincipalVisual" class="readonly-api-field">
                      <?= htmlspecialchars($adesao['cnae_principal'] ?? 'Ainda não consultado') ?>
                    </div>
                  </div>

                  <input
                    type="hidden"
                    id="cnae_principal"
                    name="cnae_principal"
                    value="<?= htmlspecialchars($adesao['cnae_principal'] ?? '') ?>"
                  >
                  <textarea
                    id="cnaes_secundarios"
                    name="cnaes_secundarios"
                    hidden
                  ><?= htmlspecialchars($adesao['cnaes_secundarios'] ?? '') ?></textarea>

                  <div id="cnpjAcoesFinal" class="workflow-cnpj-result-actions" hidden>
                    <button
                      type="button"
                      class="button-primary"
                      id="btnCnpjConfere"
                    >
                      ✓ Confere e usar razão social
                    </button>

                    <button
                      type="button"
                      class="button-danger"
                      id="btnCnpjNaoConfere"
                    >
                      ✗ Não confere
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <div class="master-workflow-step">
            <div class="workflow-step-number">2</div>

            <div class="workflow-step-content">
              <h3>Apta ao Centro de Tecnologia</h3>
              <p>
                Permite que a empresa apareça no módulo do Centro de Tecnologia
                e receba descontos.
              </p>

              <input
                type="checkbox"
                id="ct"
                name="ct"
                <?= !empty($adesao['ct']) ? 'checked' : '' ?>
                hidden
              >

              <button
                type="button"
                class="workflow-status-button <?= !empty($adesao['ct']) ? 'is-active' : '' ?>"
                data-toggle-checkbox="ct"
                aria-pressed="<?= !empty($adesao['ct']) ? 'true' : 'false' ?>"
              >
                <span class="workflow-status-icon">
                  <?= !empty($adesao['ct']) ? '✓' : '○' ?>
                </span>
                <span class="workflow-status-label">
                  <?= !empty($adesao['ct'])
                    ? 'Apta ao Centro de Tecnologia'
                    : 'Marcar como apta ao Centro de Tecnologia' ?>
                </span>
              </button>

              <small class="workflow-status-help">
                O histórico de serviços será preservado mesmo que a empresa
                seja desabilitada posteriormente.
              </small>
            </div>
          </div>

          <div class="master-workflow-step">
            <div class="workflow-step-number">3</div>

            <div class="workflow-step-content">
              <h3>Incluída na agenda e no grupo</h3>
              <p>
                Marque depois de salvar os contatos na agenda institucional e
                incluir os responsáveis no grupo de WhatsApp aplicável.
              </p>

              <input
                type="checkbox"
                id="incluido_agenda_grupo"
                name="incluido_agenda_grupo"
                <?= !empty($adesao['incluido_agenda_grupo']) ? 'checked' : '' ?>
                hidden
              >

              <button
                type="button"
                class="workflow-status-button <?= !empty($adesao['incluido_agenda_grupo']) ? 'is-active' : '' ?>"
                data-toggle-checkbox="incluido_agenda_grupo"
                aria-pressed="<?= !empty($adesao['incluido_agenda_grupo']) ? 'true' : 'false' ?>"
              >
                <span class="workflow-status-icon">
                  <?= !empty($adesao['incluido_agenda_grupo']) ? '✓' : '○' ?>
                </span>
                <span class="workflow-status-label">
                  <?= !empty($adesao['incluido_agenda_grupo'])
                    ? 'Incluída na agenda e no grupo'
                    : 'Marcar como incluída na agenda e no grupo' ?>
                </span>
              </button>

              <small class="workflow-status-help">
                Confirma que a etapa de integração dos contatos foi executada.
              </small>
            </div>
          </div>

          <div class="master-workflow-step">
            <div class="workflow-step-number">4</div>

            <div class="workflow-step-content">
              <h3>Marcar dados como conferidos</h3>
              <p>
                Ao marcar pela primeira vez, o sistema avisa automaticamente o
                grupo SUPERA ou Jurídico, conforme o vínculo informado.
              </p>

              <input
                type="checkbox"
                id="dados_conferidos"
                name="dados_conferidos"
                <?= !empty($adesao['dados_conferidos']) ? 'checked' : '' ?>
                hidden
              >

              <button
                type="button"
                class="workflow-status-button <?= !empty($adesao['dados_conferidos']) ? 'is-active' : '' ?>"
                data-toggle-checkbox="dados_conferidos"
                aria-pressed="<?= !empty($adesao['dados_conferidos']) ? 'true' : 'false' ?>"
              >
                <span class="workflow-status-icon">
                  <?= !empty($adesao['dados_conferidos']) ? '✓' : '○' ?>
                </span>
                <span class="workflow-status-label">
                  <?= !empty($adesao['dados_conferidos'])
                    ? 'Dados conferidos'
                    : 'Marcar dados como conferidos' ?>
                </span>
              </button>
            </div>
          </div>

          <div class="master-workflow-step">
            <div class="workflow-step-number">5</div>

            <div class="workflow-step-content">
              <h3>Filiação concluída</h3>
              <p>
                Marque depois que a documentação final assinada estiver incluída
                e as etapas anteriores estiverem concluídas.
              </p>

              <input
                type="checkbox"
                id="filiacao_concluida"
                name="filiacao_concluida"
                <?= !empty($adesao['filiacao_concluida']) ? 'checked' : '' ?>
                hidden
              >

              <button
                type="button"
                class="workflow-status-button workflow-status-button-final <?= !empty($adesao['filiacao_concluida']) ? 'is-active' : '' ?>"
                data-toggle-checkbox="filiacao_concluida"
                aria-pressed="<?= !empty($adesao['filiacao_concluida']) ? 'true' : 'false' ?>"
              >
                <span class="workflow-status-icon">
                  <?= !empty($adesao['filiacao_concluida']) ? '✓' : '○' ?>
                </span>
                <span class="workflow-status-label">
                  <?= !empty($adesao['filiacao_concluida'])
                    ? 'Filiação concluída'
                    : 'Marcar filiação como concluída' ?>
                </span>
              </button>

              <small class="workflow-status-help">
                Esta marcação movimentará a empresa para “Concluído” no Kanban.
              </small>

              <div id="workflowFinalWarning" class="workflow-warning" hidden>
                Conclua os passos 1 a 4 antes de marcar a filiação como concluída.
              </div>
            </div>
          </div>

          <div class="master-workflow-step">
            <div class="workflow-step-number">6</div>

            <div class="workflow-step-content">
              <h3>Empresa ativa</h3>
              <p>
                Controle a situação atual da empresa no Polo. Desmarque em caso
                de suspensão, como inadimplência, sem apagar o cadastro ou o histórico.
              </p>

              <input
                type="checkbox"
                id="ativo"
                name="ativo"
                <?= !empty($adesao['ativo']) ? 'checked' : '' ?>
                hidden
              >

              <button
                type="button"
                class="workflow-status-button <?= !empty($adesao['ativo']) ? 'is-active' : '' ?>"
                data-toggle-checkbox="ativo"
                aria-pressed="<?= !empty($adesao['ativo']) ? 'true' : 'false' ?>"
              >
                <span class="workflow-status-icon">
                  <?= !empty($adesao['ativo']) ? '✓' : '○' ?>
                </span>
                <span class="workflow-status-label">
                  <?= !empty($adesao['ativo'])
                    ? 'Empresa ativa'
                    : 'Marcar empresa como ativa' ?>
                </span>
              </button>

              <small class="workflow-status-help">
                Para aparecer no Centro de Tecnologia, a empresa precisa estar ativa e também apta ao CT.
              </small>
            </div>
          </div>
        </section>

        <!-- Motivo de Rejeição -->
        <div class="form-section master-rejection-final">
          <div class="form-section-title">Motivo de Rejeição (se houver)</div>

          <div class="form-group">
            <label for="motivo_rejeicao">Motivo</label>
            <textarea
              id="motivo_rejeicao"
              name="motivo_rejeicao"
              rows="4"
            ><?= htmlspecialchars($adesao['motivo_rejeicao'] ?? '') ?></textarea>
          </div>
        </div>

        <div class="form-footer master-final-actions">
          <a
            href="<?= BASE_URL ?>/admin/master_cadastro.php"
            class="button-secondary"
          >
            ← Voltar à relação
          </a>

          <button type="submit" class="button-primary">
            💾 Salvar alterações
          </button>
        </div>

      </form>

    <?php endif; ?>

  </main>

</div>

<script src="<?= BASE_URL ?>/admin/assets/master-cadastro-editar.js" defer></script>
<script src="<?= BASE_URL ?>/assets/js/busca-imediata.js" defer></script>
</body>
</html>
