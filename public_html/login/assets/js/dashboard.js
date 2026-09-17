(function () {
  'use strict';

  const pill = document.getElementById('user-pill');
  const dropdown = document.getElementById('user-dropdown');
  const overlay = document.getElementById('overlay-logout');

  pill.addEventListener('click', function (event) {
    event.stopPropagation();
    dropdown.classList.toggle('open');
  });

  document.querySelectorAll('[data-href]').forEach(function (button) {
    button.addEventListener('click', function () {
      window.location.href = button.dataset.href;
    });
  });

  document.getElementById('btn-logout').addEventListener('click', function () {
    dropdown.classList.remove('open');
    overlay.classList.add('open');
  });

  document.getElementById('cancelar-logout').addEventListener('click', function () {
    overlay.classList.remove('open');
  });

  document.addEventListener('click', function () {
    dropdown.classList.remove('open');
  });

  document.addEventListener('keydown', function (event) {
    if (event.key === 'Escape') {
      dropdown.classList.remove('open');
      overlay.classList.remove('open');
    }
  });
})();
