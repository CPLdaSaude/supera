(function () {
  'use strict';

  const form = document.getElementById('formPermissoes');

  if (!form) {
    return;
  }

  const status = document.getElementById('statusSalvar');

  function setAll(view, edit) {
    document.querySelectorAll('.cb-ver').forEach((item) => {
      item.checked = view;
    });

    document.querySelectorAll('.cb-editar').forEach((item) => {
      item.checked = edit;
    });
  }

  document.getElementById('liberarTudo').addEventListener('click', () => {
    setAll(true, true);
  });

  document.getElementById('revogarTudo').addEventListener('click', () => {
    setAll(false, false);
  });

  document.querySelectorAll('.cb-editar').forEach((edit) => {
    edit.addEventListener('change', () => {
      if (edit.checked) {
        document.querySelector(
          '.cb-ver[data-modulo="' + edit.dataset.modulo + '"]'
        ).checked = true;
      }
    });
  });

  document.querySelectorAll('.cb-ver').forEach((view) => {
    view.addEventListener('change', () => {
      if (!view.checked) {
        document.querySelector(
          '.cb-editar[data-modulo="' + view.dataset.modulo + '"]'
        ).checked = false;
      }
    });
  });

  form.addEventListener('submit', async (event) => {
    event.preventDefault();

    const modules = [];

    document.querySelectorAll('.cb-ver').forEach((view) => {
      const edit = document.querySelector(
        '.cb-editar[data-modulo="' + view.dataset.modulo + '"]'
      );

      modules.push({
        modulo_id: Number(view.dataset.modulo),
        pode_ver: view.checked ? 1 : 0,
        pode_editar: edit && edit.checked ? 1 : 0
      });
    });

    const data = new FormData();
    data.append(
      'grupo_id',
      form.querySelector('[name="grupo_id"]').value
    );
    data.append('modulos', JSON.stringify(modules));

    status.textContent = 'Salvando...';

    try {
      const response = await fetch('api/permissoes-salvar.php', {
        method: 'POST',
        body: data
      });

      const result = await response.json();

      if (!result.ok) {
        throw new Error(result.msg || 'Erro ao salvar.');
      }

      status.textContent = 'Permissões salvas.';
      status.className = 'save-status is-success';
    } catch (error) {
      status.textContent = error.message;
      status.className = 'save-status is-error';
    }
  });
})();
