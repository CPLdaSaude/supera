(function () {
  'use strict';

  const byId = (id) => document.getElementById(id);
  const modal = byId('modalUsuario');
  const form = byId('formUsuario');

  function feedback(message, type) {
    const el = byId('feedback');
    el.textContent = message || '';
    el.className = 'feedback' + (type ? ' ' + type : '');
  }

  function closeModal() {
    modal.classList.remove('open');
  }

  function openModal(usuario) {
    form.reset();
    feedback('', '');

    document
      .querySelectorAll('input[name="grupos_ids[]"]')
      .forEach((input) => {
        input.checked = false;
      });

    if (usuario) {
      byId('usuarioId').value = usuario.id;
      byId('nome').value = usuario.nome || '';
      byId('email').value = usuario.email || '';
      byId('modalTitulo').textContent = 'Editar usuário';

      (usuario.grupos || []).forEach((grupo) => {
        const input = document.querySelector(
          'input[name="grupos_ids[]"][value="' + String(grupo.id) + '"]'
        );

        if (input) {
          input.checked = true;
        }
      });
    } else {
      byId('usuarioId').value = '';
      byId('modalTitulo').textContent = 'Novo usuário';
    }

    modal.classList.add('open');
  }

  async function apiPost(url, data) {
    const response = await fetch(url, {
      method: 'POST',
      body: data,
      headers: {
        'X-Requested-With': 'XMLHttpRequest'
      }
    });

    const text = await response.text();

    try {
      return JSON.parse(text);
    } catch (_) {
      throw new Error(
        text || 'O servidor retornou uma resposta inválida.'
      );
    }
  }

  byId('busca').addEventListener('input', function () {
    const term = this.value.toLocaleLowerCase('pt-BR');

    document
      .querySelectorAll('#tabelaUsuarios tbody tr[data-search]')
      .forEach((row) => {
        row.hidden = !row.dataset.search.includes(term);
      });
  });

  byId('novoUsuario').addEventListener('click', () => openModal(null));
  byId('fecharModal').addEventListener('click', closeModal);
  byId('cancelarModal').addEventListener('click', closeModal);

  document.querySelectorAll('.editarUsuario').forEach((button) => {
    button.addEventListener('click', () => {
      openModal(JSON.parse(button.dataset.usuario));
    });
  });

  form.addEventListener('submit', async (event) => {
    event.preventDefault();

    const checked = document.querySelectorAll(
      'input[name="grupos_ids[]"]:checked'
    );

    if (!checked.length) {
      feedback('Selecione pelo menos um grupo.', 'err');
      return;
    }

    const id = byId('usuarioId').value;
    const button = form.querySelector('button[type="submit"]');
    const text = button.textContent;

    button.disabled = true;
    button.textContent = 'Salvando...';

    try {
      const result = await apiPost(
        id ? 'api/usuario-editar.php' : 'api/usuario-criar.php',
        new FormData(form)
      );

      if (!result.ok) {
        throw new Error(result.msg || 'Erro ao salvar usuário.');
      }

      feedback(result.msg || 'Usuário salvo.', 'ok');
      setTimeout(() => location.reload(), 600);
    } catch (error) {
      feedback(error.message, 'err');
      button.disabled = false;
      button.textContent = text;
    }
  });

  document.querySelectorAll('.reenviarConvite').forEach((button) => {
    button.addEventListener('click', async () => {
      if (!confirm('Gerar e enviar um novo link válido por 72 horas?')) {
        return;
      }

      const data = new FormData();
      data.append('id', button.dataset.id);

      const result = await apiPost(
        'api/usuario-reenviar-convite.php',
        data
      );

      alert(result.msg || (result.ok ? 'Convite reenviado.' : 'Falha.'));
    });
  });

  document.querySelectorAll('.excluirUsuario').forEach((button) => {
    button.addEventListener('click', async () => {
      if (!confirm('Excluir definitivamente este usuário?')) {
        return;
      }

      const data = new FormData();
      data.append('id', button.dataset.id);

      const result = await apiPost('api/usuario-deletar.php', data);

      if (result.ok) {
        location.reload();
      } else {
        alert(result.msg || 'Erro ao excluir usuário.');
      }
    });
  });

  modal.addEventListener('click', (event) => {
    if (event.target === modal) {
      closeModal();
    }
  });
})();
