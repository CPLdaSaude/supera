(function () {
  'use strict';

  const byId = (id) => document.getElementById(id);
  const modal = byId('modalTemplate');
  const form = byId('formTemplate');
  const evento = byId('templateEvento');
  const gruposBloco = byId('gruposBloco');
  const enviarAutomatico = byId('enviarAutomatico');
  const enviarMasters = byId('enviarMasters');
  const automaticoOption = byId('automaticoOption');
  const automaticoExplicacao = byId('automaticoExplicacao');

  function atualizarEvento() {
    const option = evento.options[evento.selectedIndex];

    if (!option || !option.value) {
      byId('eventoAjuda').innerHTML = '';
      automaticoExplicacao.textContent =
        'Selecione um evento para saber quem receberá.';
      enviarAutomatico.checked = false;
      enviarAutomatico.disabled = true;
      automaticoOption.classList.add('is-disabled');
      return;
    }

    const nomeAutomatico =
      (option.dataset.automaticoNome || '').trim();

    const descricaoAutomatico =
      (option.dataset.automaticoDescricao || '').trim();

    let ajuda =
      '<strong>Quando dispara:</strong> ' +
      option.dataset.descricao +
      '<br><strong>Variáveis disponíveis:</strong> ' +
      option.dataset.variaveis;

    if (nomeAutomatico) {
      ajuda +=
        '<br><strong>Destinatário automático:</strong> ' +
        nomeAutomatico +
        (
          descricaoAutomatico
            ? ' — ' + descricaoAutomatico
            : ''
        );

      automaticoExplicacao.textContent =
        nomeAutomatico +
        (
          descricaoAutomatico
            ? ' — ' + descricaoAutomatico
            : ''
        );

      enviarAutomatico.disabled = false;
      automaticoOption.classList.remove('is-disabled');

      if (!byId('templateId').value) {
        enviarAutomatico.checked =
          option.dataset.destino === 'contexto' ||
          option.dataset.destino === 'grupos_contexto';
      }
    } else {
      ajuda +=
        '<br><strong>Destinatário automático:</strong> ' +
        'este evento não possui destinatário individual automático.';

      automaticoExplicacao.textContent =
        'Este evento não possui destinatário automático. ' +
        'Selecione usuários Master e/ou grupos adicionais.';

      enviarAutomatico.checked = false;
      enviarAutomatico.disabled = true;
      automaticoOption.classList.add('is-disabled');
    }

    byId('eventoAjuda').innerHTML = ajuda;
  }

  function abrir(template) {
    form.reset();

    document
      .querySelectorAll('input[name="grupos[]"]')
      .forEach((el) => {
        el.checked = false;
      });

    if (template) {
      byId('templateId').value = template.id;
      byId('templateEvento').value =
        template.tipo_gatilho || '';
      byId('templateNome').value = template.nome || '';
      byId('templateDescricao').value =
        template.descricao || '';
      byId('templateAssunto').value =
        template.assunto || '';
      byId('templateConteudo').value =
        template.conteudo_html || '';

      enviarAutomatico.checked =
        Number(template.enviar_destinatario_automatico) === 1;

      enviarMasters.checked =
        Number(template.enviar_masters) === 1;

      const grupos = Array.isArray(template.grupos_vinculados)
        ? template.grupos_vinculados
        : [];

      grupos.forEach((grupo) => {
        const el = document.querySelector(
          'input[name="grupos[]"][value="' +
          CSS.escape(String(grupo.id)) +
          '"]'
        );

        if (el) {
          el.checked = true;
        }
      });

      byId('modalTitulo').textContent = 'Editar template';
    } else {
      byId('templateId').value = '';
      byId('modalTitulo').textContent = 'Novo template';
      enviarAutomatico.checked = false;
      enviarMasters.checked = false;
    }

    atualizarEvento();

    byId('feedback').className = 'feedback';
    byId('feedback').textContent = '';
    modal.classList.add('open');
  }

  function fechar() {
    modal.classList.remove('open');
  }

  byId('novoTemplate').addEventListener(
    'click',
    () => abrir(null)
  );

  byId('fecharModal').addEventListener('click', fechar);
  byId('cancelarModal').addEventListener('click', fechar);
  evento.addEventListener('change', atualizarEvento);

  document
    .querySelectorAll('.editar-template')
    .forEach((btn) => {
      btn.addEventListener('click', () => {
        abrir(JSON.parse(btn.dataset.template));
      });
    });

  document
    .querySelectorAll('.alternar-template')
    .forEach((btn) => {
      btn.addEventListener('click', async () => {
        const fd = new FormData();
        fd.append('id', btn.dataset.id);
        fd.append('ativo', btn.dataset.ativo);

        const response = await fetch(
          'api/template-toggle.php',
          {
            method: 'POST',
            body: fd
          }
        );

        const data = await response.json();

        if (data.ok) {
          location.reload();
        } else {
          alert(data.msg || 'Erro ao atualizar.');
        }
      });
    });

  form.addEventListener('submit', async (e) => {
    e.preventDefault();

    const grupos = Array.from(
      document.querySelectorAll(
        'input[name="grupos[]"]:checked'
      )
    ).map((el) => el.value);

    const temAutomatico =
      enviarAutomatico.checked &&
      !enviarAutomatico.disabled;

    const temMasters = enviarMasters.checked;
    const temGrupos = grupos.length > 0;

    if (!temAutomatico && !temMasters && !temGrupos) {
      byId('feedback').className = 'feedback err';
      byId('feedback').textContent =
        'Selecione ao menos um destinatário: automático, Master ou grupo.';
      return;
    }

    const fd = new FormData();
    const id = byId('templateId').value;

    if (id) {
      fd.append('id', id);
    }

    fd.append('nome', byId('templateNome').value.trim());
    fd.append(
      'descricao',
      byId('templateDescricao').value.trim()
    );
    fd.append('tipo_gatilho', evento.value);
    fd.append(
      'enviar_destinatario_automatico',
      temAutomatico ? '1' : '0'
    );
    fd.append(
      'enviar_masters',
      temMasters ? '1' : '0'
    );
    fd.append(
      'assunto',
      byId('templateAssunto').value.trim()
    );
    fd.append(
      'conteudo_html',
      byId('templateConteudo').value
    );

    grupos.forEach((grupoId) => {
      fd.append('grupos[]', grupoId);
    });

    const response = await fetch(
      id
        ? 'api/template-editar.php'
        : 'api/template-criar.php',
      {
        method: 'POST',
        body: fd
      }
    );

    const text = await response.text();
    let data;

    try {
      data = JSON.parse(text);
    } catch (_) {
      data = {
        ok: false,
        msg: text || 'Resposta inválida.'
      };
    }

    byId('feedback').className =
      'feedback ' + (data.ok ? 'ok' : 'err');

    byId('feedback').textContent =
      data.msg || (data.ok ? 'Salvo.' : 'Erro.');

    if (data.ok) {
      setTimeout(() => location.reload(), 500);
    }
  });

  window.addEventListener('click', (e) => {
    if (e.target === modal) {
      fechar();
    }
  });
})();
