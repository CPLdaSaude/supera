(function () {
  'use strict';

  const feedback = document.getElementById('feedback');

  function setFeedback(message, type) {
    if (!feedback) return;
    feedback.className = 'feedback' + (type ? ' ' + type : '');
    feedback.textContent = message;
    feedback.scrollIntoView({ behavior: 'smooth', block: 'center' });
  }

  async function enviar(form, url, loadingMessage, button) {
    if (!form.reportValidity()) return;

    const originalText = button ? button.textContent : '';
    if (button) {
      button.disabled = true;
      button.textContent = 'Aguarde...';
    }
    setFeedback(loadingMessage, 'loading');

    try {
      const response = await fetch(url, { method: 'POST', body: new FormData(form) });
      const text = await response.text();
      let data;
      try {
        data = JSON.parse(text);
      } catch (_) {
        throw new Error(text || 'Resposta vazia do servidor.');
      }

      if (!data.ok) throw new Error(data.msg || 'Não foi possível concluir a operação.');
      setFeedback(data.msg || 'Operação concluída com sucesso.', 'ok');
      window.setTimeout(function () { window.location.reload(); }, 1200);
    } catch (err) {
      setFeedback(err && err.message ? err.message : 'Erro inesperado.', 'err');
      if (button) {
        button.disabled = false;
        button.textContent = originalText;
      }
    }
  }

  const formGerar = document.getElementById('formGerar');
  const btnGerar = document.getElementById('btnGerarContrato');
  if (formGerar && btnGerar) {
    formGerar.addEventListener('submit', function (event) {
      event.preventDefault();
      enviar(
        formGerar,
        'api/gerar.php',
        'Gerando o contrato em PDF, salvando os arquivos e enviando o e-mail ao grupo Jurídico. Não feche esta página.',
        btnGerar
      );
    });
  }

  const formSolar = document.getElementById('formSolar');
  const btnSolar = document.getElementById('btnSalvarSolar');
  if (formSolar && btnSolar) {
    formSolar.addEventListener('submit', function (event) {
      event.preventDefault();
      enviar(formSolar, 'api/salvar-processo.php', 'Salvando o andamento do processo...', btnSolar);
    });
  }
})();
