<?php
// ============================================================
//  ADERIR/INDEX.PHP — Formulário de Adesão de Empresas (HTML principal)
//  Caminho: public_html/aderir/index.php
// ============================================================

require_once __DIR__ . '/config.php';
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>Formulário de Adesão — Polo da Saúde</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/styles/styles.css">
  <!-- O CSS específico para o formulário será adicionado ao styles.css principal ou em um arquivo separado se necessário -->
</head>
<body>

  <!-- Topbar -->
  <header class="aderir-topbar">
    <a href="<?= HOME_URL ?>">
      <img src="/assets/logo3color.webp" alt="Polo da Saúde" width="160" height="48">
    </a>
    <a href="<?= HOME_URL ?>" class="button-secondary" style="font-size:13px; padding:10px 18px;">
      ← Página inicial
    </a>
  </header>

  <main class="aderir-main">
    <div class="aderir-card">

      <h1>Formulário de Adesão</h1>
      <p class="subtitle">Polo da Saúde da Região Metropolitana de Ribeirão Preto</p>

      <div class="info-box" id="info-box-anexos" style="display: none;">
        💡 Antes de começar, tenha em mãos os arquivos em PDF do contrato social atualizado da empresa e dos documentos pessoais do representante legal da empresa, que terão que ser postados ao final deste cadastro.
      </div>

      <form id="form-adesao" novalidate>

        <!-- Bloco 1. VÍNCULO (MOVIDO PARA O INÍCIO) -->
        <div class="form-block">
          <h2>Vínculo com o Supera Parque</h2>
          <p class="help-text">Sua empresa já possui vínculo formal com o Supera Parque (incubação, loteamento ou residência)?</p>

          <div class="field-group radio-group vinculo-supera">
            <label class="radio-option">
              <input type="radio" name="supera_vinculo" value="sim" required>
              <span class="radio-dot"></span>
              <span class="radio-content">
                <span class="radio-title">Sim, somos vinculados ao Supera Parque</span>
              </span>
            </label>
            <label class="radio-option">
              <input type="radio" name="supera_vinculo" value="nao" required>
              <span class="radio-dot"></span>
              <span class="radio-content">
                <span class="radio-title">Não temos vínculo com o Supera Parque</span>
              </span>
            </label>
          </div>
          <span class="field-error-msg" data-for="supera_vinculo"></span>
        </div>

        <!-- Bloco 2. EMPRESA -->
        <div class="form-block">
          <h2>Sobre a Empresa</h2>
          <p class="help-text">Dados cadastrais da empresa que solicita adesão ao Polo da Saúde.</p>

          <div class="field-group">
            <div class="field-wrap">
              <label for="nome_fantasia">Nome fantasia</label>
              <input type="text" id="nome_fantasia" name="nome_fantasia"
                     placeholder="Nome pelo qual a empresa é conhecida" required>
              <span class="field-error-msg" data-for="nome_fantasia"></span>
            </div>

            <div class="field-wrap">
              <label for="cnpj">CNPJ</label>
              <input type="text" id="cnpj" name="cnpj"
                     placeholder="XX.XXX.XXX/XXXX-XX" required>
              <span class="field-error-msg" data-for="cnpj"></span>
              <label class="check-group" style="margin-top: 8px;">
                <input type="checkbox" id="sem_cnpj" name="sem_cnpj" value="1">
                <span class="check-box"></span>
                <span class="check-label">Empresa não possui CNPJ.</span>
              </label>
            </div>

            <div class="field-wrap">
              <label for="cep">CEP</label>
              <input type="text" id="cep" name="cep"
                     placeholder="XXXXX-XXX" required>
              <span class="field-error-msg" data-for="cep"></span>
            </div>

            <div class="field-wrap">
              <label for="endereco">Endereço</label>
              <input type="text" id="endereco" name="endereco"
                     placeholder="Rua, Avenida, etc." required>
              <span class="field-error-msg" data-for="endereco"></span>
            </div>

            <div class="field-row">
              <div class="field-wrap">
                <label for="numero">Número</label>
                <input type="text" id="numero" name="numero"
                       placeholder="Número" required>
                <span class="field-error-msg" data-for="numero"></span>
              </div>
              <div class="field-wrap">
                <label for="complemento">Complemento</label>
                <input type="text" id="complemento" name="complemento"
                       placeholder="Apto, Sala, Bloco (opcional)">
                <span class="field-error-msg" data-for="complemento"></span>
              </div>
            </div>

            <div class="field-wrap">
              <label for="bairro">Bairro</label>
              <input type="text" id="bairro" name="bairro"
                     placeholder="Bairro" required>
              <span class="field-error-msg" data-for="bairro"></span>
            </div>

            <div class="field-row">
              <div class="field-wrap">
                <label for="cidade">Cidade</label>
                <input type="text" id="cidade" name="cidade"
                       placeholder="Cidade" required>
                <span class="field-error-msg" data-for="cidade"></span>
              </div>
              <div class="field-wrap">
                <label for="estado">Estado</label>
                <input type="text" id="estado" name="estado"
                       placeholder="UF" maxlength="2" required>
                <span class="field-error-msg" data-for="estado"></span>
              </div>
            </div>

          </div>
        </div>

        <!-- Bloco 3. REPRESENTANTE -->
        <div class="form-block">
          <h2>Representante Legal da Empresa</h2>
          <p class="help-text">Esta é a pessoa que assina pela empresa.</p>

          <div class="field-group">
            <div class="field-wrap">
              <label for="rep_nome">Nome completo</label>
              <input type="text" id="rep_nome" name="rep_nome" required>
              <span class="field-error-msg" data-for="rep_nome"></span>
            </div>

            <div class="field-wrap">
              <label for="rep_estado_civil">Estado civil</label>
              <select id="rep_estado_civil" name="rep_estado_civil" required>
                <option value="">Selecione...</option>
                <option value="solteiro">Solteiro(a)</option>
                <option value="casado">Casado(a)</option>
                <option value="divorciado">Divorciado(a)</option>
                <option value="viuvo">Viúvo(a)</option>
                <option value="uniao_estavel">União Estável</option>
              </select>
              <span class="field-error-msg" data-for="rep_estado_civil"></span>
            </div>

            <div class="field-wrap">
              <label for="rep_cargo">Cargo</label>
              <input type="text" id="rep_cargo" name="rep_cargo" required>
              <span class="field-error-msg" data-for="rep_cargo"></span>
            </div>

            <div class="field-row">
              <div class="field-wrap">
                <label for="rep_rg">RG</label>
                <input type="text" id="rep_rg" name="rep_rg" required>
                <span class="field-error-msg" data-for="rep_rg"></span>
              </div>
              <div class="field-wrap">
                <label for="rep_cpf">CPF</label>
                <input type="text" id="rep_cpf" name="rep_cpf"
                       placeholder="XXX.XXX.XXX-XX" required>
                <span class="field-error-msg" data-for="rep_cpf"></span>
              </div>
            </div>

            <div class="field-wrap">
              <label for="rep_celular">Telefone celular</label>
              <input type="text" id="rep_celular" name="rep_celular"
                     placeholder="(XX) XXXXX-XXXX" required>
              <span class="field-error-msg" data-for="rep_celular"></span>
            </div>

            <div class="field-wrap">
              <label for="rep_email">E-mail</label>
              <input type="email" id="rep_email" name="rep_email" required>
              <span class="field-error-msg" data-for="rep_email"></span>
            </div>

            <label class="check-group">
              <input type="checkbox" id="representante_assembleia" name="representante_assembleia" value="1">
              <span class="check-box"></span>
              <span class="check-label">Autorizado a participar das assembleias representando a empresa.</span>
            </label>
            <p class="help-text" style="margin-top: -10px;">
              Mais de uma pessoa podem estar autorizadas, mas nas votações será permitida a participação de apenas uma delas.
            </p>
          </div>
        </div>

        <!-- Bloco 4. CONTATO ADMINISTRATIVO -->
        <div class="form-block">
          <h2>Contato Administrativo</h2>
          <p class="help-text">Este contato receberá notificações e avisos do Polo da Saúde, além de ser responsável por fornecer dados e documentos.</p>

          <div class="field-group">
            <label class="check-group">
              <input type="checkbox" id="adm_mesmo_rep" name="adm_mesmo_rep" value="1">
              <span class="check-box"></span>
              <span class="check-label">Mesmo que o Representante Legal.</span>
            </label>

            <div class="field-wrap">
              <label for="adm_nome">Nome completo</label>
              <input type="text" id="adm_nome" name="adm_nome" required>
              <span class="field-error-msg" data-for="adm_nome"></span>
            </div>

            <div class="field-wrap">
              <label for="adm_celular">Telefone celular</label>
              <input type="text" id="adm_celular" name="adm_celular"
                     placeholder="(XX) XXXXX-XXXX" required>
              <span class="field-error-msg" data-for="adm_celular"></span>
            </div>

            <div class="field-wrap">
              <label for="adm_email">E-mail</label>
              <input type="email" id="adm_email" name="adm_email" required>
              <span class="field-error-msg" data-for="adm_email"></span>
            </div>

            <label class="check-group">
              <input type="checkbox" id="administrativo_assembleia" name="administrativo_assembleia" value="1">
              <span class="check-box"></span>
              <span class="check-label">Autorizado a participar das assembleias representando a empresa.</span>
            </label>
            <p class="help-text" style="margin-top: -10px;">
              Mais de uma pessoa podem estar autorizadas, mas nas votações será permitida a participação de apenas uma delas.
            </p>
          </div>
        </div>

        <!-- Bloco 5. CONTATO FINANCEIRO -->
        <div class="form-block">
          <h2>Contato Financeiro</h2>
          <p class="help-text">Este contato receberá comunicados financeiros e cobranças do Polo da Saúde.</p>

          <div class="field-group">
            <label class="check-group">
              <input type="checkbox" id="fin_mesmo_rep" name="fin_mesmo_rep" value="1">
              <span class="check-box"></span>
              <span class="check-label">Mesmo que o Representante Legal.</span>
            </label>
            <label class="check-group">
              <input type="checkbox" id="fin_mesmo_adm" name="fin_mesmo_adm" value="1">
              <span class="check-box"></span>
              <span class="check-label">Mesmo que o Contato Administrativo.</span>
            </label>

            <div class="field-wrap">
              <label for="fin_nome">Nome completo</label>
              <input type="text" id="fin_nome" name="fin_nome" required>
              <span class="field-error-msg" data-for="fin_nome"></span>
            </div>

            <div class="field-wrap">
              <label for="fin_celular">Telefone celular</label>
              <input type="text" id="fin_celular" name="fin_celular"
                     placeholder="(XX) XXXXX-XXXX" required>
              <span class="field-error-msg" data-for="fin_celular"></span>
            </div>

            <div class="field-wrap">
              <label for="fin_email">E-mail</label>
              <input type="email" id="fin_email" name="fin_email" required>
              <span class="field-error-msg" data-for="fin_email"></span>
            </div>

            <label class="check-group">
              <input type="checkbox" id="financeiro_assembleia" name="financeiro_assembleia" value="1">
              <span class="check-box"></span>
              <span class="check-label">Autorizado a participar das assembleias representando a empresa.</span>
            </label>
            <p class="help-text" style="margin-top: -10px;">
              Mais de uma pessoa podem estar autorizadas, mas nas votações será permitida a participação de apenas uma delas.
            </p>
          </div>
        </div>

        <!-- Bloco 6. PLANO (inicialmente oculto) -->
        <div class="form-block" id="bloco-plano" style="display: none;">
          <h2>Plano Anual de Membership</h2>
          <p class="help-text">Escolha a forma de pagamento da anuidade do Polo da Saúde.</p>

          <div class="field-group radio-group planos">
            <label class="radio-option">
              <input type="radio" name="plano" value="12x_250">
              <span class="radio-dot"></span>
              <span class="radio-content">
                <span class="radio-title">12× de R$ 250,00</span>
                <span class="radio-desc">Parcelamento mensal — total R$ 3.000,00</span>
              </span>
            </label>
            <label class="radio-option">
              <input type="radio" name="plano" value="2x_1350">
              <span class="radio-dot"></span>
              <span class="radio-content">
                <span class="radio-title">2× de R$ 1.350,00</span>
                <span class="radio-desc">1ª parcela na adesão + 2ª em 30 dias — total R$ 2.700,00</span>
              </span>
            </label>
            <label class="radio-option">
              <input type="radio" name="plano" value="1x_2640">
              <span class="radio-dot"></span>
              <span class="radio-content">
                <span class="radio-title">1× de R$ 2.640,00</span>
                <span class="radio-desc">Pagamento à vista com desconto</span>
              </span>
            </label>
          </div>
          <span class="field-error-msg" data-for="plano"></span>
        </div>

        <!-- Bloco 7. ANEXOS (inicialmente oculto) -->
        <div class="form-block" id="bloco-anexos" style="display: none;">
          <h2>Anexos</h2>
          <p class="help-text">Por favor, anexe os documentos solicitados em formato PDF.</p>

          <div class="field-group">
            <div class="field-wrap">
              <label for="contrato_social_arquivo">Contrato Social Atualizado</label>
              <div class="upload-area" id="upload-contrato">
                <input type="file" id="contrato_social_arquivo" name="contrato_social_arquivo" accept="application/pdf">
                <span class="upload-icon">📄</span>
                <p class="upload-text">Arraste e solte o PDF aqui ou <strong>clique para selecionar</strong></p>
                <span class="upload-filename"></span>
              </div>
              <p class="help-text">Arquivo PDF do contrato social mais recente da empresa.</p>
              <span class="field-error-msg" data-for="contrato_social_arquivo"></span>
            </div>

            <div class="field-wrap">
              <label for="documento_identificacao_arquivo">Documento de Identificação do Representante Legal</label>
              <div class="upload-area" id="upload-doc-rep">
                <input type="file" id="documento_identificacao_arquivo" name="documento_identificacao_arquivo" accept="application/pdf">
                <span class="upload-icon">👤</span>
                <p class="upload-text">Arraste e solte o PDF aqui ou <strong>clique para selecionar</strong></p>
                <span class="upload-filename"></span>
              </div>
              <p class="help-text">Arquivo PDF do RG ou CNH do representante legal.</p>
              <span class="field-error-msg" data-for="documento_identificacao_arquivo"></span>
            </div>
          </div>
        </div>

        <!-- Botão de Envio -->
        <button type="submit" id="btn-enviar" class="button-primary btn-full">
          <span id="btn-txt">Enviar cadastro</span>
          <span id="btn-sp" style="display:none"></span>
        </button>

        <p class="lgpd-text">
          Ao enviar este formulário, você concorda com o tratamento de dados nos termos da LGPD.
          Seus dados serão utilizados exclusivamente para fins de adesão ao Polo da Saúde.
        </p>

      </form>

    </div>
  </main>

  <!-- Rodapé -->
  <footer style="text-align: center; padding: 20px; font-size: 12px; color: var(--text-tertiary);">
    © 2026 Polo da Saúde da Região Metropolitana de Ribeirão Preto | polodasauderp.com.br
  </footer>

  <!-- Link para o arquivo JavaScript externo -->
  <script src="/aderir/script.js"></script>

</body>
</html>
