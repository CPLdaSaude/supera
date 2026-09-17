(function () {
  'use strict';

  const byId = (id) => document.getElementById(id);
  const modal = byId('modalTemplate');
  const form = byId('formTemplate');
  const evento = byId('templateEvento');
  const destino = byId('templateDestino');
  const gruposBloco = byId('gruposBloco');

  function atualizarEvento() {
    const option = evento.options[evento.selectedIndex];
    if (!option || !option.value) {
      byId('eventoAjuda').innerHTML = '';
      return;
    }

    byId('eventoAjuda').innerHTML =
      '<strong>Quando dispara:</strong> ' + option.dataset.descricao +
      '<br><strong>Variáveis disponíveis:</strong> ' + option.dataset.variaveis;

    if (!byId('templateId').value) {
      destino.value = option.dataset.destino || 'grupos';
    }
    atualizarDestino();
  }

  function atualizarDestino() {
    gruposBloco.hidden = destino.value === 'contexto';
  }

  function abrir(template) {
    form.reset();
    document.querySelectorAll('input[name="grupos[]"]').forEach((el) => el.checked = false);

    if (template) {
      byId('templateId').value = template.id;
      byId('templateEvento').value = template.tipo_gatilho || '';
      byId('templateNome').value = template.nome || '';
      byId('templateDestino').value = template.destinatario_tipo || 'grupos';
      byId('templateDescricao').value = template.descricao || '';
      byId('templateAssunto').value = template.assunto || '';
      byId('templateConteudo').value = template.conteudo_html || '';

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
    }

    atualizarEvento();
    atualizarDestino();
    byId('feedback').className = 'feedback';
    byId('feedback').textContent = '';
    modal.classList.add('open');
  }

  function fechar() {
    modal.classList.remove('open');
  }

  byId('novoTemplate').addEventListener('click', () => abrir(null));
  byId('fecharModal').addEventListener('click', fechar);
  byId('cancelarModal').addEventListener('click', fechar);
  evento.addEventListener('change', atualizarEvento);
  destino.addEventListener('change', atualizarDestino);

  document.querySelectorAll('.editar-template').forEach((btn) => {
    btn.addEventListener('click', () => abrir(JSON.parse(btn.dataset.template)));
  });

  document.querySelectorAll('.alternar-template').forEach((btn) => {
    btn.addEventListener('click', async () => {
      const fd = new FormData();
      fd.append('id', btn.dataset.id);
      fd.append('ativo', btn.dataset.ativo);
      const response = await fetch('api/template-toggle.php', {method:'POST',body:fd});
      const data = await response.json();
      if (data.ok) location.reload();
      else alert(data.msg || 'Erro ao atualizar.');
    });
  });

  form.addEventListener('submit', async (e) => {
    e.preventDefault();

    const grupos = Array.from(
      document.querySelectorAll('input[name="grupos[]"]:checked')
    ).map((el) => el.value);

    if ((destino.value === 'grupos' || destino.value === 'grupos_contexto') && !grupos.length) {
      byId('feedback').className = 'feedback err';
      byId('feedback').textContent = 'Selecione pelo menos um grupo.';
      return;
    }

    const fd = new FormData();
    const id = byId('templateId').value;
    if (id) fd.append('id', id);
    fd.append('nome', byId('templateNome').value.trim());
    fd.append('descricao', byId('templateDescricao').value.trim());
    fd.append('tipo_gatilho', evento.value);
    fd.append('destinatario_tipo', destino.value);
    fd.append('assunto', byId('templateAssunto').value.trim());
    fd.append('conteudo_html', byId('templateConteudo').value);
    grupos.forEach((g) => fd.append('grupos[]', g));

    const response = await fetch(
      id ? 'api/template-editar.php' : 'api/template-criar.php',
      {method:'POST',body:fd}
    );
    const text = await response.text();
    let data;
    try { data = JSON.parse(text); }
    catch (_) { data = {ok:false,msg:text || 'Resposta inválida.'}; }

    byId('feedback').className = 'feedback ' + (data.ok ? 'ok' : 'err');
    byId('feedback').textContent = data.msg || (data.ok ? 'Salvo.' : 'Erro.');

    if (data.ok) setTimeout(() => location.reload(), 500);
  });

  window.addEventListener('click', (e) => {
    if (e.target === modal) fechar();
  });
})();
