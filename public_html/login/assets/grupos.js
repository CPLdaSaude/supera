(function () {
  'use strict';

  const byId = (id) => document.getElementById(id);

  let grupoAtual = null;
  let usuariosTodos = [];
  let selecionados = new Set();

  function abrirModal(id) {
    byId(id).classList.add('open');
  }

  function fecharModal(id) {
    byId(id).classList.remove('open');
  }

  function escapeHtml(texto) {
    const div = document.createElement('div');
    div.textContent = texto == null ? '' : String(texto);
    return div.innerHTML;
  }

  function feedback(id, mensagem, tipo) {
    const el = byId(id);
    el.textContent = mensagem || '';
    el.className = 'feedback' + (tipo ? ' ' + tipo : '');
  }

  function renderizarUsuarios() {
    const noGrupo = usuariosTodos.filter((u) => selecionados.has(Number(u.id)));
    const disponiveis = usuariosTodos.filter(
      (u) => !selecionados.has(Number(u.id))
    );

    byId('totalNoGrupo').textContent = String(noGrupo.length);
    byId('totalDisponiveis').textContent = String(disponiveis.length);

    byId('listaNoGrupo').innerHTML = noGrupo.length
      ? noGrupo.map((u) => `
          <article class="group-user-item">
            <div class="group-user-data">
              <strong>${escapeHtml(u.nome)}</strong>
              <small>${escapeHtml(u.email)}</small>
            </div>
            <button
              type="button"
              class="button-danger button-small"
              data-remove-user="${Number(u.id)}"
            >
              Remover
            </button>
          </article>
        `).join('')
      : '<div class="group-users-empty">Nenhum usuário selecionado.</div>';

    byId('listaDisponiveis').innerHTML = disponiveis.length
      ? disponiveis.map((u) => `
          <article class="group-user-item">
            <div class="group-user-data">
              <strong>${escapeHtml(u.nome)}</strong>
              <small>${escapeHtml(u.email)}</small>
            </div>
            <button
              type="button"
              class="button-primary button-small"
              data-add-user="${Number(u.id)}"
            >
              Adicionar
            </button>
          </article>
        `).join('')
      : '<div class="group-users-empty">Todos os usuários ativos já estão selecionados.</div>';
  }

  async function carregarUsuarios(grupoId) {
    feedback('feedbackUsuarios', '', '');
    byId('listaNoGrupo').innerHTML =
      '<div class="group-users-empty">Carregando...</div>';
    byId('listaDisponiveis').innerHTML =
      '<div class="group-users-empty">Carregando...</div>';

    const response = await fetch(
      'api/grupo-usuarios.php?grupo_id=' + encodeURIComponent(grupoId)
    );
    const data = await response.json();

    if (!data.ok) {
      throw new Error(data.msg || 'Erro ao carregar usuários.');
    }

    const noGrupo = Array.isArray(data.usuarios_grupo)
      ? data.usuarios_grupo
      : [];
    const disponiveis = Array.isArray(data.usuarios_disponiveis)
      ? data.usuarios_disponiveis
      : [];

    usuariosTodos = [...noGrupo, ...disponiveis].sort(
      (a, b) => String(a.nome).localeCompare(String(b.nome), 'pt-BR')
    );
    selecionados = new Set(noGrupo.map((u) => Number(u.id)));

    renderizarUsuarios();
  }

  byId('novoGrupo').addEventListener('click', () => {
    byId('grupoId').value = '';
    byId('grupoNome').value = '';
    byId('grupoDescricao').value = '';
    byId('modalGrupoTitulo').textContent = 'Novo grupo';
    feedback('feedbackGrupo', '', '');
    abrirModal('modalGrupo');
  });

  document.querySelectorAll('.editar-grupo').forEach((btn) => {
    btn.addEventListener('click', () => {
      const grupo = JSON.parse(btn.dataset.grupo);
      byId('grupoId').value = grupo.id;
      byId('grupoNome').value = grupo.nome || '';
      byId('grupoDescricao').value = grupo.descricao || '';
      byId('modalGrupoTitulo').textContent = 'Editar grupo';
      feedback('feedbackGrupo', '', '');
      abrirModal('modalGrupo');
    });
  });

  byId('formGrupo').addEventListener('submit', async (event) => {
    event.preventDefault();

    const id = byId('grupoId').value;
    const formData = new FormData();

    if (id) {
      formData.append('id', id);
    }

    formData.append('nome', byId('grupoNome').value.trim());
    formData.append('descricao', byId('grupoDescricao').value.trim());

    try {
      const response = await fetch(
        id ? 'api/grupo-editar.php' : 'api/grupo-criar.php',
        { method: 'POST', body: formData }
      );
      const data = await response.json();

      if (!data.ok) {
        throw new Error(data.msg || 'Erro ao salvar grupo.');
      }

      feedback('feedbackGrupo', data.msg || 'Grupo salvo.', 'ok');
      setTimeout(() => location.reload(), 500);
    } catch (error) {
      feedback('feedbackGrupo', error.message, 'err');
    }
  });

  document.querySelectorAll('.alternar-grupo').forEach((btn) => {
    btn.addEventListener('click', async () => {
      if (!confirm('Confirma a alteração do status deste grupo?')) {
        return;
      }

      const formData = new FormData();
      formData.append('id', btn.dataset.id);
      formData.append('ativo', btn.dataset.ativo);

      const response = await fetch(
        'api/grupo-toggle.php',
        { method: 'POST', body: formData }
      );
      const data = await response.json();

      if (data.ok) {
        location.reload();
      } else {
        alert(data.msg || 'Erro ao atualizar grupo.');
      }
    });
  });

  document.querySelectorAll('.usuarios-grupo').forEach((btn) => {
    btn.addEventListener('click', async () => {
      grupoAtual = Number(btn.dataset.id);
      byId('nomeGrupoUsuarios').textContent = btn.dataset.nome;
      abrirModal('modalUsuarios');

      try {
        await carregarUsuarios(grupoAtual);
      } catch (error) {
        feedback('feedbackUsuarios', error.message, 'err');
      }
    });
  });

  byId('modalUsuarios').addEventListener('click', (event) => {
    const addButton = event.target.closest('[data-add-user]');
    const removeButton = event.target.closest('[data-remove-user]');

    if (addButton) {
      selecionados.add(Number(addButton.dataset.addUser));
      renderizarUsuarios();
    }

    if (removeButton) {
      selecionados.delete(Number(removeButton.dataset.removeUser));
      renderizarUsuarios();
    }
  });

  byId('salvarUsuariosGrupo').addEventListener('click', async () => {
    const btn = byId('salvarUsuariosGrupo');
    btn.disabled = true;
    const texto = btn.textContent;
    btn.textContent = 'Salvando...';

    try {
      const formData = new FormData();
      formData.append('grupo_id', String(grupoAtual));

      Array.from(selecionados).forEach((id) => {
        formData.append('usuarios_ids[]', String(id));
      });

      const response = await fetch(
        'api/grupo-usuarios.php',
        { method: 'POST', body: formData }
      );
      const data = await response.json();

      if (!data.ok) {
        throw new Error(data.msg || 'Erro ao salvar usuários.');
      }

      feedback(
        'feedbackUsuarios',
        data.msg || 'Usuários atualizados com sucesso.',
        'ok'
      );

      setTimeout(() => location.reload(), 650);
    } catch (error) {
      feedback('feedbackUsuarios', error.message, 'err');
      btn.disabled = false;
      btn.textContent = texto;
    }
  });

  document.querySelectorAll('[data-close]').forEach((btn) => {
    btn.addEventListener('click', () => fecharModal(btn.dataset.close));
  });

  document.querySelectorAll('.modal-overlay').forEach((modal) => {
    modal.addEventListener('click', (event) => {
      if (event.target === modal) {
        fecharModal(modal.id);
      }
    });
  });
})();
