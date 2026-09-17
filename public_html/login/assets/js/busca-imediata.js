(function () {
  'use strict';

  function configurarFormulario(form) {
    if (!form) return;
    var input = form.querySelector('input[type="search"], input[name="q"]');
    if (!input) return;
    var timer = null;

    function enviar() {
      var params = new URLSearchParams(new FormData(form));
      params.delete('pagina');
      Array.from(params.entries()).forEach(function (item) {
        if (String(item[1]).trim() === '') params.delete(item[0]);
      });
      var destino = window.location.pathname + (params.toString() ? '?' + params.toString() : '');
      if (destino !== window.location.pathname + window.location.search) window.location.assign(destino);
    }

    input.addEventListener('input', function () {
      window.clearTimeout(timer);
      timer = window.setTimeout(enviar, 500);
    });
    form.addEventListener('submit', function (event) {
      event.preventDefault();
      window.clearTimeout(timer);
      enviar();
    });
    Array.prototype.forEach.call(form.querySelectorAll('select'), function (campo) {
      campo.addEventListener('change', enviar);
    });
  }

  Array.prototype.forEach.call(document.querySelectorAll('form.filters, form.busca-empresas, form[data-busca-imediata]'), configurarFormulario);
})();
