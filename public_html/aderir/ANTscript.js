// ============================================================
//  ADERIR/SCRIPT.JS — Lógica de Interatividade e Validação do Formulário
//  Caminho: public_html/aderir/script.js
// ============================================================

document.addEventListener('DOMContentLoaded', function() {
  console.log('script.js loaded and DOMContentLoaded fired.'); // Debug log

  const form = document.getElementById('form-adesao');
  const btnEnviar = document.getElementById('btn-enviar');
  const btnTxt = document.getElementById('btn-txt');
  const btnSp = document.getElementById('btn-sp');
  const blocoPlano = document.getElementById('bloco-plano');
  const blocoAnexos = document.getElementById('bloco-anexos');
  const infoBoxAnexos = document.getElementById('info-box-anexos');

  // ── Funções de Validação de CPF e CNPJ (com dígitos verificadores, baseadas no PHP) ──

  function isValidCPF(cpf) {
    cpf = cpf.replace(/[^\d]+/g, ''); // Remove tudo que não é dígito

    if (cpf.length !== 11) return false;

    // Elimina CPFs inválidos conhecidos (todos os dígitos iguais)
    if (cpf === '00000000000' || cpf === '11111111111' || cpf === '22222222222' ||
        cpf === '33333333333' || cpf === '44444444444' || cpf === '55555555555' ||
        cpf === '66666666666' || cpf === '77777777777' || cpf === '88888888888' ||
        cpf === '99999999999') {
      return false;
    }

    // Validação do primeiro dígito verificador
    let soma = 0;
    for (let i = 0; i < 9; i++) {
      soma += parseInt(cpf.charAt(i)) * (10 - i);
    }
    let resto = soma % 11;
    let dv1 = (resto < 2) ? 0 : 11 - resto;
    if (parseInt(cpf.charAt(9)) !== dv1) return false;

    // Validação do segundo dígito verificador
    soma = 0;
    for (let i = 0; i < 10; i++) {
      soma += parseInt(cpf.charAt(i)) * (11 - i);
    }
    resto = soma % 11;
    let dv2 = (resto < 2) ? 0 : 11 - resto;
    if (parseInt(cpf.charAt(10)) !== dv2) return false;

    return true;
  }

  function isValidCNPJ(cnpj) {
    cnpj = cnpj.replace(/[^\d]+/g, ''); // Remove tudo que não é dígito

    if (cnpj.length !== 14) return false;

    // Elimina CNPJs inválidos conhecidos (todos os dígitos iguais)
    if (cnpj === '00000000000000' || cnpj === '11111111111111' || cnpj === '22222222222222' ||
        cnpj === '33333333333333' || cnpj === '44444444444444' || cnpj === '55555555555555' ||
        cnpj === '66666666666666' || cnpj === '77777777777777' || cnpj === '88888888888888' ||
        cnpj === '99999999999999') {
      return false;
    }

    // Validação do primeiro dígito
    let pesos1 = [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
    let soma = 0;
    for (let i = 0; i < 12; i++) {
      soma += parseInt(cnpj.charAt(i)) * pesos1[i];
    }
    let resto = soma % 11;
    let dv1 = (resto < 2) ? 0 : 11 - resto;
    if (parseInt(cnpj.charAt(12)) !== dv1) return false;

    // Validação do segundo dígito
    let pesos2 = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
    soma = 0;
    for (let i = 0; i < 13; i++) {
      soma += parseInt(cnpj.charAt(i)) * pesos2[i];
    }
    resto = soma % 11;
    let dv2 = (resto < 2) ? 0 : 11 - resto;
    if (parseInt(cnpj.charAt(13)) !== dv2) return false;

    return true;
  }

  // ── Funções de Validação (gerais) ───────────────────────────

  // Exibe mensagem de erro para um campo
  function showError(fieldId, message) {
    const field = document.getElementById(fieldId);
    if (field) {
      field.classList.add('err');
      const errorSpan = document.querySelector(`.field-error-msg[data-for="${fieldId}"]`);
      if (errorSpan) {
        errorSpan.textContent = message;
        errorSpan.classList.add('visible');
      }
    }
  }

  // Esconde mensagem de erro para um campo
  function hideError(fieldId) {
    const field = document.getElementById(fieldId);
    if (field) {
      field.classList.remove('err');
      const errorSpan = document.querySelector(`.field-error-msg[data-for="${fieldId}"]`);
      if (errorSpan) {
        errorSpan.textContent = '';
        errorSpan.classList.remove('visible');
      }
    }
  }

  // Valida um campo específico
  function validateField(field) {
    if (!field) return true; // Se o campo não existe, considera válido

    const fieldId = field.id;
    let isValid = true;
    let errorMessage = '';

    // Validação de campos desabilitados (não são obrigatórios)
    if (field.disabled) {
      hideError(fieldId);
      return true;
    }

    // Validação de campos obrigatórios
    if (field.hasAttribute('required') && field.value.trim() === '') {
      isValid = false;
      errorMessage = 'Este campo é obrigatório.';
    } else {
      // Validações específicas por tipo/ID
      switch (field.type) {
        case 'email':
          if (field.value.trim() !== '' && !/\S+@\S+\.\S+/.test(field.value)) {
            isValid = false;
            errorMessage = 'E-mail inválido.';
          }
          break;
        case 'text':
          if (fieldId === 'cnpj') {
            // Se o campo não for obrigatório (checkbox marcado), pula a validação
            if (!field.hasAttribute('required')) {
              isValid = true;
            } else {
              const cnpjValue = field.value.replace(/\D/g, '');
              if (cnpjValue.length > 0 && !isValidCNPJ(cnpjValue)) {
                isValid = false;
                errorMessage = 'CNPJ inválido.';
              } else if (field.hasAttribute('required') && cnpjValue.length === 0) {
                isValid = false;
                errorMessage = 'Este campo é obrigatório.';
              }
            }
          } else if (fieldId === 'rep_cpf') {
            const cpfValue = field.value.replace(/\D/g, '');
            if (cpfValue.length > 0 && !isValidCPF(cpfValue)) {
              isValid = false;
              errorMessage = 'CPF inválido.';
            }
          } else if (fieldId === 'cep') {
            const cepValue = field.value.replace(/\D/g, '');
            if (cepValue.length > 0 && cepValue.length !== 8) {
              isValid = false;
              errorMessage = 'CEP inválido.';
            }
          } else if (fieldId.includes('celular')) {
            const phoneValue = field.value.replace(/\D/g, '');
            if (phoneValue.length > 0 && (phoneValue.length < 10 || phoneValue.length > 11)) {
              isValid = false;
              errorMessage = 'Telefone inválido (mín. 10 ou 11 dígitos).';
            }
          } else if (fieldId === 'estado') {
            if (field.value.trim() !== '' && field.value.trim().length !== 2) {
              isValid = false;
              errorMessage = 'UF inválida (2 letras).';
            }
          }
          break;
        case 'file':
          if (field.files.length > 0) {
            const file = field.files[0];
            if (file.type !== 'application/pdf') {
              isValid = false;
              errorMessage = 'Apenas arquivos PDF são permitidos.';
            }
          } else if (field.hasAttribute('required')) {
            isValid = false;
            errorMessage = 'Este anexo é obrigatório.';
          }
          break;
        case 'select-one':
          if (field.hasAttribute('required') && field.value === '') {
            isValid = false;
            errorMessage = 'Selecione uma opção.';
          }
          break;
      }
    }

    if (isValid) {
      hideError(fieldId);
    } else {
      showError(fieldId, errorMessage);
    }
    return isValid;
  }

  // Valida grupos de radio buttons
  function validateRadioGroup(name) {
    const radios = document.querySelectorAll(`input[name="${name}"]`);
    const errorSpan = document.querySelector(`.field-error-msg[data-for="${name}"]`);
    let isChecked = false;
    radios.forEach(radio => {
      if (radio.checked) {
        isChecked = true;
      }
    });

    if (!isChecked) {
      if (errorSpan) {
        errorSpan.textContent = 'Selecione uma opção.';
        errorSpan.classList.add('visible');
      }
      return false;
    } else {
      if (errorSpan) {
        errorSpan.textContent = '';
        errorSpan.classList.remove('visible');
      }
      return true;
    }
  }

  // ── Máscaras de Input ──────────────────────────────────────
  function applyMask(input, maskPattern) {
    input.addEventListener('input', function() {
      let value = this.value.replace(/\D/g, '');
      let maskedValue = '';
      let k = 0;
      for (let i = 0; i < maskPattern.length; i++) {
        if (k >= value.length) break;
        if (maskPattern[i] === '#') {
          maskedValue += value[k++];
        } else {
          maskedValue += maskPattern[i];
        }
      }
      this.value = maskedValue;
    });
  }

  const cnpjInput = document.getElementById('cnpj');
  if (cnpjInput) applyMask(cnpjInput, '##.###.###/####-##');

  const cpfInput = document.getElementById('rep_cpf');
  if (cpfInput) applyMask(cpfInput, '###.###.###-##');

  const cepInput = document.getElementById('cep');
  if (cepInput) applyMask(cepInput, '#####-###');

  document.querySelectorAll('input[id$="_celular"]').forEach(input => {
    input.addEventListener('input', function() {
      let value = this.value.replace(/\D/g, '');
      let mask = value.length > 10 ? '(##) #####-####' : '(##) ####-####';

      let maskedValue = '';
      let k = 0;
      for (let i = 0; i < mask.length; i++) {
        if (k >= value.length) break;
        if (mask[i] === '#') {
          maskedValue += value[k++];
        } else {
          maskedValue += mask[i];
        }
      }
      this.value = maskedValue;
    });
  });

  // ── Lógica de Interatividade ───────────────────────────────

  const semCnpjCheckbox = document.getElementById('sem_cnpj');
  if (semCnpjCheckbox && cnpjInput) {
    semCnpjCheckbox.addEventListener('change', function() {
      if (this.checked) {
        cnpjInput.value = '';
        cnpjInput.setAttribute('disabled', 'true');
        cnpjInput.removeAttribute('required');
        hideError('cnpj');
      } else {
        cnpjInput.removeAttribute('disabled');
        cnpjInput.setAttribute('required', 'true');
      }
    });
  }

  // Normaliza texto para comparar valores com/sem acento
  function normalizeText(value) {
    return String(value || '')
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .toLowerCase()
      .trim();
  }

  function isSuperaSemVinculo(value) {
    const v = normalizeText(value);
    return v === 'nao' || v === 'não' || v.includes('nao');
  }

  // Radio buttons "Vínculo com o Supera Parque"
  const superaVinculoRadios = document.querySelectorAll('input[name="supera_vinculo"]');
  if (superaVinculoRadios.length > 0) {
    const toggleCondicional = (selectedValue) => {
      const isSemVinculo = isSuperaSemVinculo(selectedValue);
      
      // Controle do Bloco de Plano
      if (blocoPlano) {
        if (isSemVinculo) {
          blocoPlano.style.display = 'block';
          blocoPlano.querySelectorAll('input[type="radio"]').forEach(input => input.setAttribute('required', 'true'));
        } else {
          blocoPlano.style.display = 'none';
          blocoPlano.querySelectorAll('input[type="radio"]').forEach(input => {
            input.removeAttribute('required');
            input.checked = false;
          });
          hideError('plano');
        }
      }

      // Controle do Bloco de Anexos
      if (blocoAnexos) {
        if (isSemVinculo) {
          blocoAnexos.style.display = 'block';
          blocoAnexos.querySelectorAll('input[type="file"]').forEach(input => input.setAttribute('required', 'true'));
        } else {
          blocoAnexos.style.display = 'none';
          blocoAnexos.querySelectorAll('input[type="file"]').forEach(input => {
            input.removeAttribute('required');
            input.value = ''; // Limpa seleção de arquivo
            const uploadArea = input.closest('.upload-area');
            if (uploadArea) {
              uploadArea.classList.remove('has-file');
              const filenameSpan = uploadArea.querySelector('.upload-filename');
              if (filenameSpan) filenameSpan.textContent = '';
            }
          });
          hideError('contrato_social_arquivo');
          hideError('documento_identificacao_arquivo');
        }
      }

      // Controle da Info Box
      if (infoBoxAnexos) {
        infoBoxAnexos.style.display = isSemVinculo ? 'block' : 'none';
      }
    };

    superaVinculoRadios.forEach(radio => {
      radio.addEventListener('change', function() {
        toggleCondicional(this.value);
      });
    });

    const selectedSupera = document.querySelector('input[name="supera_vinculo"]:checked');
    if (selectedSupera) {
      toggleCondicional(selectedSupera.value);
    }
  }

  const repNome = document.getElementById('rep_nome');
  const repCelular = document.getElementById('rep_celular');
  const repEmail = document.getElementById('rep_email');
  const representanteAssembleia = document.getElementById('representante_assembleia');

  const admMesmoRep = document.getElementById('adm_mesmo_rep');
  const admNome = document.getElementById('adm_nome');
  const admCelular = document.getElementById('adm_celular');
  const admEmail = document.getElementById('adm_email');
  const admAssembleia = document.getElementById('administrativo_assembleia');

  const finMesmoRep = document.getElementById('fin_mesmo_rep');
  const finMesmoAdm = document.getElementById('fin_mesmo_adm');
  const finNome = document.getElementById('fin_nome');
  const finCelular = document.getElementById('fin_celular');
  const finEmail = document.getElementById('fin_email');
  const finAssembleia = document.getElementById('financeiro_assembleia');

  function copyAndDisable(sourceFields, targetFields, checkbox) {
    targetFields.forEach((targetField, index) => {
      if (checkbox.checked) {
        targetField.value = sourceFields[index].value;
        targetField.setAttribute('disabled', 'true');
        targetField.removeAttribute('required');
        hideError(targetField.id);
      } else {
        targetField.removeAttribute('disabled');
        targetField.setAttribute('required', 'true');
        targetField.value = '';
      }
    });
  }

  if (admMesmoRep) {
    admMesmoRep.addEventListener('change', function() {
      if (this.checked) {
        copyAndDisable([repNome, repCelular, repEmail], [admNome, admCelular, admEmail], this);
        if (admAssembleia && representanteAssembleia) {
          admAssembleia.setAttribute('disabled', 'true');
          admAssembleia.checked = representanteAssembleia.checked;
        }
      } else {
        copyAndDisable([repNome, repCelular, repEmail], [admNome, admCelular, admEmail], this);
        if (admAssembleia) admAssembleia.removeAttribute('disabled');
        if (admAssembleia) admAssembleia.checked = false;
      }
    });
  }

  if (finMesmoRep) {
    finMesmoRep.addEventListener('change', function() {
      if (this.checked) {
        if (finMesmoAdm) finMesmoAdm.checked = false;
        copyAndDisable([repNome, repCelular, repEmail], [finNome, finCelular, finEmail], this);
        if (finAssembleia && representanteAssembleia) {
          finAssembleia.setAttribute('disabled', 'true');
          finAssembleia.checked = representanteAssembleia.checked;
        }
      } else {
        copyAndDisable([repNome, repCelular, repEmail], [finNome, finCelular, finEmail], this);
        if (finAssembleia) finAssembleia.removeAttribute('disabled');
        if (finAssembleia) finAssembleia.checked = false;
      }
    });
  }

  if (finMesmoAdm) {
    finMesmoAdm.addEventListener('change', function() {
      if (this.checked) {
        if (finMesmoRep) finMesmoRep.checked = false;
        copyAndDisable([admNome, admCelular, admEmail], [finNome, finCelular, finEmail], this);
        if (finAssembleia && admAssembleia) {
          finAssembleia.setAttribute('disabled', 'true');
          finAssembleia.checked = admAssembleia.checked;
        }
      } else {
        copyAndDisable([admNome, admCelular, admEmail], [finNome, finCelular, finEmail], this);
        if (finAssembleia) finAssembleia.removeAttribute('disabled');
        if (finAssembleia) finAssembleia.checked = false;
      }
    });
  }

  function updateContactFields() {
    if (admMesmoRep && admMesmoRep.checked) {
      copyAndDisable([repNome, repCelular, repEmail], [admNome, admCelular, admEmail], admMesmoRep);
      if (admAssembleia && representanteAssembleia) admAssembleia.checked = representanteAssembleia.checked;
    }
    if (finMesmoRep && finMesmoRep.checked) {
      copyAndDisable([repNome, repCelular, repEmail], [finNome, finCelular, finEmail], finMesmoRep);
      if (finAssembleia && representanteAssembleia) finAssembleia.checked = representanteAssembleia.checked;
    } else if (finMesmoAdm && finMesmoAdm.checked) {
      copyAndDisable([admNome, admCelular, admEmail], [finNome, finCelular, finEmail], finMesmoAdm);
      if (finAssembleia && admAssembleia) finAssembleia.checked = admAssembleia.checked;
    }
  }

  if (repNome) repNome.addEventListener('input', updateContactFields);
  if (repCelular) repCelular.addEventListener('input', updateContactFields);
  if (repEmail) repEmail.addEventListener('input', updateContactFields);
  if (representanteAssembleia) representanteAssembleia.addEventListener('change', updateContactFields);
  if (admNome) admNome.addEventListener('input', updateContactFields);
  if (admCelular) admCelular.addEventListener('input', updateContactFields);
  if (admEmail) admEmail.addEventListener('input', updateContactFields);
  if (admAssembleia) admAssembleia.addEventListener('change', updateContactFields);

  const enderecoInput = document.getElementById('endereco');
  const bairroInput = document.getElementById('bairro');
  const cidadeInput = document.getElementById('cidade');
  const estadoInput = document.getElementById('estado');

  if (cepInput) {
    cepInput.addEventListener('blur', function() {
      let cep = this.value.replace(/\D/g, '');
      if (cep.length === 8) {
        hideError('cep');
        cepInput.classList.add('field-loading');

        fetch(`https://viacep.com.br/ws/${cep}/json/`)
          .then(response => response.json())
          .then(data => {
            if (!data.erro) {
              if (enderecoInput) enderecoInput.value = data.logradouro;
              if (bairroInput) bairroInput.value = data.bairro;
              if (cidadeInput) cidadeInput.value = data.localidade;
              if (estadoInput) estadoInput.value = data.uf;
              hideError('endereco'); hideError('bairro'); hideError('cidade'); hideError('estado');
            } else {
              showError('cep', 'CEP não encontrado.');
            }
          })
          .catch(error => {
            console.error('Erro ao buscar CEP:', error);
            showError('cep', 'Erro ao buscar CEP. Verifique o número ou preencha manualmente.');
          })
          .finally(() => {
            cepInput.classList.remove('field-loading');
          });
      } else if (cep.length > 0 && cep.length < 8) {
        showError('cep', 'CEP inválido.');
      }
    });
  }

  document.querySelectorAll('.upload-area').forEach(uploadArea => {
    const fileInput = uploadArea.querySelector('input[type="file"]');
    const filenameSpan = uploadArea.querySelector('.upload-filename');
    if (fileInput && filenameSpan) {
      fileInput.addEventListener('change', function() {
        if (this.files.length > 0) {
          filenameSpan.textContent = this.files[0].name;
          uploadArea.classList.add('has-file');
          hideError(this.id);
        } else {
          filenameSpan.textContent = '';
          uploadArea.classList.remove('has-file');
        }
      });

      uploadArea.addEventListener('dragover', (e) => {
        e.preventDefault();
        uploadArea.classList.add('drag-over');
      });

      uploadArea.addEventListener('dragleave', () => {
        uploadArea.classList.remove('drag-over');
      });

      uploadArea.addEventListener('drop', (e) => {
        e.preventDefault();
        uploadArea.classList.remove('drag-over');
        if (e.dataTransfer.files.length > 0) {
          fileInput.files = e.dataTransfer.files;
          const event = new Event('change', { bubbles: true });
          fileInput.dispatchEvent(event);
        }
      });
    }
  });

  form.addEventListener('submit', async function(e) {
    e.preventDefault();
    console.log('Form submission prevented. Starting validation...');

    let formIsValid = true;

    // Limpa erros anteriores
    document.querySelectorAll('.field-error-msg.visible').forEach(span => {
      span.classList.remove('visible');
      span.textContent = '';
    });
    document.querySelectorAll('input.err, select.err, textarea.err').forEach(input => {
      input.classList.remove('err');
    });

    // Valida campos de texto, select, textarea
    form.querySelectorAll('input:not([type="radio"]):not([type="checkbox"]):not([disabled]), select:not([disabled]), textarea:not([disabled])').forEach(input => {
      if (input.hasAttribute('required') || input.value.trim() !== '') {
        if (!validateField(input)) formIsValid = false;
      }
    });

    // Valida campos de arquivo
    form.querySelectorAll('input[type="file"]').forEach(fileInput => {
      if (fileInput.hasAttribute('required') || (fileInput.files && fileInput.files.length > 0)) {
        if (!validateField(fileInput)) formIsValid = false;
      }
    });

    // Valida radio groups
    if (!validateRadioGroup('supera_vinculo')) formIsValid = false;
    
    const selectedSupera = document.querySelector('input[name="supera_vinculo"]:checked');
    if (selectedSupera && isSuperaSemVinculo(selectedSupera.value)) {
        if (blocoPlano && !validateRadioGroup('plano')) formIsValid = false;
    }

    if (!formIsValid) {
      alert('Por favor, preencha todos os campos obrigatórios e corrija os erros.');
      const firstErrorField = form.querySelector('.err, .field-error-msg.visible');
      if (firstErrorField) {
        firstErrorField.scrollIntoView({ behavior: 'smooth', block: 'center' });
      }
      return;
    }

    // Se a validação front-end passou, procede com o envio
    btnEnviar.disabled = true;
    btnTxt.style.display = 'none';
    btnSp.style.display = 'inline-block'; // Mostra spinner

    try {
      const formData = new FormData(form);

      // Campos da empresa
      formData.set('nome_fantasia', document.getElementById('nome_fantasia').value);
      formData.set('sem_cnpj', document.getElementById('sem_cnpj').checked ? '1' : '0');
      formData.set('cnpj', document.getElementById('cnpj').value);
      formData.set('endereco', document.getElementById('endereco').value);
      formData.set('numero', document.getElementById('numero').value);
      formData.set('complemento', document.getElementById('complemento').value);
      formData.set('bairro', document.getElementById('bairro').value);
      formData.set('cidade', document.getElementById('cidade').value);
      formData.set('estado', document.getElementById('estado').value);
      formData.set('cep', document.getElementById('cep').value);

      // Representante Legal
      formData.set('rep_nome', document.getElementById('rep_nome').value);
      formData.set('rep_estado_civil', document.getElementById('rep_estado_civil').value);
      formData.set('rep_cargo', document.getElementById('rep_cargo').value);
      formData.set('rep_rg', document.getElementById('rep_rg').value);
      formData.set('rep_cpf', document.getElementById('rep_cpf').value);
      formData.set('rep_celular', document.getElementById('rep_celular').value);
      formData.set('rep_email', document.getElementById('rep_email').value);
      formData.set('representante_assembleia', document.getElementById('representante_assembleia').checked ? 'on' : '');

      // Contato Administrativo
      formData.set('adm_mesmo_rep', document.getElementById('adm_mesmo_rep').checked ? 'on' : '');
      formData.set('adm_nome', document.getElementById('adm_nome').value);
      formData.set('adm_celular', document.getElementById('adm_celular').value);
      formData.set('adm_email', document.getElementById('adm_email').value);
      formData.set('administrativo_assembleia', document.getElementById('administrativo_assembleia').checked ? 'on' : '');

      // Contato Financeiro
      formData.set('fin_mesmo_rep', document.getElementById('fin_mesmo_rep').checked ? 'on' : '');
      formData.set('fin_mesmo_adm', document.getElementById('fin_mesmo_adm').checked ? 'on' : '');
      formData.set('fin_nome', document.getElementById('fin_nome').value);
      formData.set('fin_celular', document.getElementById('fin_celular').value);
      formData.set('fin_email', document.getElementById('fin_email').value);
      formData.set('financeiro_assembleia', document.getElementById('financeiro_assembleia').checked ? 'on' : '');

      // Vínculo e Plano
      formData.set('supera_vinculo', document.querySelector('input[name="supera_vinculo"]:checked').value);
      const planoRadio = document.querySelector('input[name="plano"]:checked');
      if (planoRadio && isSuperaSemVinculo(formData.get('supera_vinculo'))) {
          formData.set('plano', planoRadio.value);
      } else {
          formData.set('plano', ''); 
      }

      // Adiciona os arquivos ao FormData apenas se não tiver vínculo
      if (isSuperaSemVinculo(formData.get('supera_vinculo'))) {
          const contratoSocialFile = document.getElementById('contrato_social_arquivo').files[0];
          if (contratoSocialFile) {
              formData.append('contrato_social_arquivo', contratoSocialFile);
          }
          const docIdentificacaoFile = document.getElementById('documento_identificacao_arquivo').files[0];
          if (docIdentificacaoFile) {
              formData.append('documento_identificacao_arquivo', docIdentificacaoFile);
          }
      }

      const response = await fetch('processar.php', {
        method: 'POST',
        body: formData
      });

      const result = await response.json();

      if (result.success) {
        window.location.href = result.redirect;
      } else {
        if (result.errors) {
          for (const fieldId in result.errors) {
            showError(fieldId, result.errors[fieldId]);
          }
        }
        alert(result.message || 'Ocorreu um erro ao enviar o formulário. Por favor, tente novamente.');
      }

    } catch (error) {
      console.error('Erro no envio do formulário:', error);
      alert('Ocorreu um erro inesperado ao tentar enviar o formulário. Tente novamente.');
    } finally {
      btnEnviar.disabled = false;
      btnTxt.style.display = 'inline';
      btnSp.style.display = 'none';
    }
  });

  form.querySelectorAll('input:not([type="file"]):not([type="radio"]):not([type="checkbox"]), select, textarea').forEach(input => {
    input.addEventListener('blur', function() { validateField(this); });
    input.addEventListener('input', function() { hideError(this.id); });
  });

  form.querySelectorAll('input[type="file"]').forEach(fileInput => {
    fileInput.addEventListener('change', function() { validateField(this); });
  });

  form.querySelectorAll('input[type="radio"]').forEach(radio => {
    radio.addEventListener('change', function() {
      validateRadioGroup(this.name);
    });
  });

  document.querySelectorAll('input[type="checkbox"][id$="_assembleia"]').forEach(checkbox => {
    checkbox.addEventListener('change', function() {
      if (this.disabled) hideError(this.id);
    });
  });

  // Inicializa validações para campos preenchidos ao carregar a página
  setTimeout(() => {
    form.querySelectorAll('input[required]:not([disabled]), select[required]:not([disabled])').forEach(input => {
      if (input.value.trim() !== '') validateField(input);
    });

    validateRadioGroup('supera_vinculo');
    const selectedSupera = document.querySelector('input[name="supera_vinculo"]:checked');
    if (selectedSupera && isSuperaSemVinculo(selectedSupera.value)) {
        validateRadioGroup('plano');
    }
  }, 100);
});
