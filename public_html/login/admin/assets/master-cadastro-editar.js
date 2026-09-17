(function () {
  'use strict';

  const byId = (id) => document.getElementById(id);
  const form = document.querySelector('form.form-card');

  const cnpjOriginal = byId('cnpj');
  const nomeOriginal = byId('nome_fantasia');
  const cnpjFinal = byId('workflow_cnpj');
  const nomeFinal = byId('workflow_nome_fantasia');
  const razaoSocial = byId('razao_social');
  const valCnpj = byId('val_cnpj');
  const cnaePrincipal = byId('cnae_principal');
  const cnaesSecundarios = byId('cnaes_secundarios');
  const cnaePrincipalVisual = byId('cnaePrincipalVisual');
  const semCnpj = byId('sem_cnpj');

  const ct = byId('ct');
  const agenda = byId('incluido_agenda_grupo');
  const dados = byId('dados_conferidos');
  const filiacao = byId('filiacao_concluida');
  const ativo = byId('ativo');
  const finalWarning = byId('workflowFinalWarning');
  const activeWarning = byId('workflowActiveWarning');
  const savedCnpjStatus = byId('cnpjSavedStatus');

  const ctInicial = ct ? ct.checked : false;

  function sincronizarCampos() {
    if (cnpjOriginal && cnpjFinal) {
      cnpjOriginal.value = cnpjFinal.value;
    }

    if (nomeOriginal && nomeFinal) {
      nomeOriginal.value = nomeFinal.value;
    }
  }

  if (cnpjOriginal && cnpjFinal) {
    cnpjOriginal.addEventListener('input', () => {
      cnpjFinal.value = cnpjOriginal.value;
    });

    cnpjFinal.addEventListener('input', () => {
      cnpjOriginal.value = cnpjFinal.value;

      if (valCnpj) {
        valCnpj.value = '';
      }

      if (cnaePrincipal) {
        cnaePrincipal.value = '';
      }

      if (cnaesSecundarios) {
        cnaesSecundarios.value = '';
      }

      if (cnaePrincipalVisual) {
        cnaePrincipalVisual.textContent = 'Aguardando nova consulta';
      }

      if (savedCnpjStatus) {
        savedCnpjStatus.className = 'cnpj-saved-status is-pending';
        savedCnpjStatus.textContent = '○ CNPJ alterado. Faça uma nova validação.';
      }

      atualizarConclusao();
    });
  }

  if (nomeOriginal && nomeFinal) {
    nomeOriginal.addEventListener('input', () => {
      nomeFinal.value = nomeOriginal.value;
    });

    nomeFinal.addEventListener('input', () => {
      nomeOriginal.value = nomeFinal.value;
    });
  }

  const btnConsultar = byId('btnConsultarCnpjFinal');
  const statusConsulta = byId('cnpjApiStatusFinal');
  const resultadoConsulta = byId('cnpjAcoesFinal');
  const btnConfere = byId('btnCnpjConfere');
  const btnNaoConfere = byId('btnCnpjNaoConfere');

  let razaoRetornada = '';

  if (
    btnConsultar &&
    cnpjFinal &&
    statusConsulta &&
    resultadoConsulta &&
    razaoSocial
  ) {
    btnConsultar.addEventListener('click', async () => {
      const cnpj = (cnpjFinal.value || '').replace(/\D/g, '');

      if (cnpj.length !== 14) {
        statusConsulta.textContent = 'Informe um CNPJ com 14 dígitos.';
        statusConsulta.className = 'field-help is-error';
        resultadoConsulta.hidden = true;
        return;
      }

      const textoOriginal = btnConsultar.textContent;

      btnConsultar.disabled = true;
      btnConsultar.textContent = 'Consultando...';
      statusConsulta.textContent = 'Consultando a BrasilAPI...';
      statusConsulta.className = 'field-help';
      resultadoConsulta.hidden = true;

      try {
        const response = await fetch(
          'https://brasilapi.com.br/api/cnpj/v1/' +
            encodeURIComponent(cnpj),
          {
            headers: {
              Accept: 'application/json'
            }
          }
        );

        const data = await response.json();

        if (!response.ok || !data.razao_social) {
          throw new Error(
            data.message || 'Não foi possível localizar esse CNPJ.'
          );
        }

        razaoRetornada = String(data.razao_social).trim();
        const codigoPrincipal = String(data.cnae_fiscal || '').trim();
        const descricaoPrincipal = String(data.cnae_fiscal_descricao || '').trim();
        const principalFinal = [codigoPrincipal, descricaoPrincipal]
          .filter(Boolean)
          .join(' - ');

        const secundarios = Array.isArray(data.cnaes_secundarios)
          ? data.cnaes_secundarios.map((item) => {
              const codigo = String(item.codigo || '').trim();
              const descricao = String(item.descricao || '').trim();
              return [codigo, descricao].filter(Boolean).join(' - ');
            }).filter(Boolean)
          : [];

        if (cnaePrincipal) cnaePrincipal.value = principalFinal;
        if (cnaesSecundarios) cnaesSecundarios.value = secundarios.join('\n');
        if (cnaePrincipalVisual) {
          cnaePrincipalVisual.textContent = principalFinal || 'Não informado pela API';
        }

        razaoSocial.value = razaoRetornada;
        resultadoConsulta.hidden = false;

        statusConsulta.textContent =
          'Consulta concluída. Compare os dados e confirme abaixo.';

        statusConsulta.className = 'field-help is-success';
      } catch (error) {
        razaoRetornada = '';
        resultadoConsulta.hidden = true;

        statusConsulta.textContent =
          'Erro na consulta: ' +
          (error && error.message
            ? error.message
            : 'não foi possível consultar o CNPJ.');

        statusConsulta.className = 'field-help is-error';
      } finally {
        btnConsultar.disabled = false;
        btnConsultar.textContent = textoOriginal;
      }
    });
  }

  if (btnConfere) {
    btnConfere.addEventListener('click', () => {
      if (!razaoSocial || !razaoSocial.value.trim()) {
        statusConsulta.textContent =
          'Informe a razão social final antes de confirmar.';

        statusConsulta.className = 'field-help is-error';
        return;
      }

      if (valCnpj) {
        valCnpj.value = '1';
      }

      statusConsulta.textContent =
        'CNPJ marcado como conferente. A razão social será salva.';

      statusConsulta.className = 'field-help is-success';

      if (savedCnpjStatus) {
        savedCnpjStatus.className = 'cnpj-saved-status is-success';
        savedCnpjStatus.textContent = '✓ CNPJ conferido pelo Master.';
      }

      atualizarConclusao();
    });
  }

  if (btnNaoConfere) {
    btnNaoConfere.addEventListener('click', () => {
      if (valCnpj) {
        valCnpj.value = '2';
      }

      statusConsulta.textContent =
        'CNPJ marcado como não conferente. Verifique os dados antes de prosseguir.';

      statusConsulta.className = 'field-help is-error';

      if (savedCnpjStatus) {
        savedCnpjStatus.className = 'cnpj-saved-status is-error';
        savedCnpjStatus.textContent = '✕ CNPJ marcado como não conferente. Corrija o CNPJ ou faça uma nova validação.';
      }

      atualizarConclusao();
    });
  }

  function atualizarBotao(botao, checkbox) {
    if (!botao || !checkbox) {
      return;
    }

    const ativoAgora = checkbox.checked;
    botao.classList.toggle('is-active', ativoAgora);
    botao.setAttribute('aria-pressed', ativoAgora ? 'true' : 'false');

    const icon = botao.querySelector('.workflow-status-icon');
    const label = botao.querySelector('.workflow-status-label');
    const checkboxId = checkbox.id;

    const textos = {
      ct: {
        off: 'Marcar como apta ao Centro de Tecnologia',
        on: 'Apta ao Centro de Tecnologia'
      },
      incluido_agenda_grupo: {
        off: 'Marcar como incluída na agenda e no grupo',
        on: 'Incluída na agenda e no grupo'
      },
      dados_conferidos: {
        off: 'Marcar dados como conferidos',
        on: 'Dados conferidos'
      },
      filiacao_concluida: {
        off: 'Marcar filiação como concluída',
        on: 'Filiação concluída'
      },
      ativo: {
        off: 'Marcar empresa como ativa',
        on: 'Empresa ativa'
      }
    };

    if (icon) {
      icon.textContent = ativoAgora ? '✓' : '○';
    }

    if (label && textos[checkboxId]) {
      label.textContent = ativoAgora
        ? textos[checkboxId].on
        : textos[checkboxId].off;
    }
  }

  function passosAnterioresConcluidos() {
    const cnpjOk =
      Boolean(semCnpj && semCnpj.checked) ||
      Boolean(valCnpj && valCnpj.value === '1');

    return Boolean(
      cnpjOk &&
      ct &&
      ct.checked &&
      agenda &&
      agenda.checked &&
      dados &&
      dados.checked
    );
  }

  function atualizarConclusao() {
    const passosOk = passosAnterioresConcluidos();

    const botaoFiliacao = document.querySelector(
      '[data-toggle-checkbox="filiacao_concluida"]'
    );

    if (filiacao && !passosOk && filiacao.checked) {
      filiacao.checked = false;
    }

    if (botaoFiliacao && filiacao) {
      botaoFiliacao.disabled = !passosOk;
      atualizarBotao(botaoFiliacao, filiacao);
    }

    if (finalWarning) {
      finalWarning.hidden = passosOk;
    }

    const botaoAtivo = document.querySelector(
      '[data-toggle-checkbox="ativo"]'
    );

    if (botaoAtivo && ativo) {
      botaoAtivo.disabled = false;
      atualizarBotao(botaoAtivo, ativo);
    }

    if (activeWarning) {
      activeWarning.hidden = true;
    }
  }

  document
    .querySelectorAll('[data-toggle-checkbox]')
    .forEach((botao) => {
      const checkbox = byId(
        botao.getAttribute('data-toggle-checkbox')
      );

      if (!checkbox) {
        return;
      }

      atualizarBotao(botao, checkbox);

      botao.addEventListener('click', () => {
        if (botao.disabled) {
          return;
        }

        checkbox.checked = !checkbox.checked;
        atualizarBotao(botao, checkbox);
        atualizarConclusao();
      });
    });

  [semCnpj, ct, agenda, dados, filiacao].forEach((campo) => {
    if (campo) {
      campo.addEventListener('change', atualizarConclusao);
    }
  });

  atualizarConclusao();

  if (form) {
    form.addEventListener('submit', (event) => {
      sincronizarCampos();

      if (ctInicial && ct && !ct.checked) {
        const confirmou = window.confirm(
          'A empresa deixará de aparecer para o Centro de Tecnologia. ' +
          'O histórico de serviços será preservado. Confirma a desativação?'
        );

        if (!confirmou) {
          event.preventDefault();
          return;
        }
      }

      if (filiacao && filiacao.checked && !passosAnterioresConcluidos()) {
        event.preventDefault();

        window.alert(
          'Conclua os passos 1 a 4 antes de marcar a filiação como concluída.'
        );
      }
    });
  }
})();
