<?php
require_once 'config.php';
requerLogin();

$id = intval($_GET['id'] ?? 0);
if (!$id) { header('Location: painel.php'); exit; }

$pdo  = conectar();
$stmt = $pdo->prepare("SELECT * FROM adesoes WHERE id = :id");
$stmt->execute([':id' => $id]);
$r = $stmt->fetch();

if (!$r) { header('Location: painel.php'); exit; }

$planos = [
    '12x_250'  => '12 mensais de R$ 250,00 (total R$ 3.000,00)',
    '2x_1350'  => '2× de R$ 1.350,00 — 1ª na adesão + 2ª em 30 dias (total R$ 2.700,00)',
    '1x_2640'  => '1× de R$ 2.640,00 à vista',
];
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Cadastro #<?= $r['id'] ?> – Polo da Saúde</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
  <style>
    *, *::before, *::after { box-sizing:border-box; margin:0; padding:0; }
    :root {
      --azul-claro:#23bbe7; --ciano:#26ceff; --azul-escuro:#093440;
      --principal:#22bae5; --branco:#fff;
      --fundo:#071e26; --card:#0d2d38; --borda:#1a4a5c;
      --texto-sec:#a8c8d4; --sucesso:#4ecdc4;
    }
    body { font-family:'Inter',sans-serif; background:var(--fundo); color:var(--branco); min-height:100vh; }

    .topo {
      background:linear-gradient(135deg,var(--azul-escuro),#0d3347);
      border-bottom:1px solid var(--borda);
      padding:14px 28px;
      display:flex; align-items:center; justify-content:space-between; gap:12px; flex-wrap:wrap;
    }
    .topo-esq { display:flex; align-items:center; gap:14px; }
    .topo img { height:32px; }
    .topo h1 { font-size:.9rem; color:var(--azul-claro); font-weight:700; }
    .btn-voltar {
      background:transparent; border:1.5px solid var(--borda);
      border-radius:7px; color:var(--texto-sec);
      font-family:'Inter',sans-serif; font-size:.8rem; padding:6px 14px;
      cursor:pointer; text-decoration:none; transition:all .2s;
    }
    .btn-voltar:hover { border-color:var(--principal); color:var(--azul-claro); }
    .btn-sair {
      font-size:.78rem; font-weight:600;
      background:rgba(255,107,107,.1); border:1px solid rgba(255,107,107,.3);
      border-radius:6px; padding:5px 12px; color:#ff6b6b;
      cursor:pointer; text-decoration:none; transition:all .2s;
    }
    .btn-sair:hover { background:rgba(255,107,107,.2); }

    .conteudo { max-width:860px; margin:0 auto; padding:28px 18px 60px; }

    .cabecalho-reg {
      display:flex; align-items:center; gap:16px;
      margin-bottom:28px; flex-wrap:wrap;
    }
    .id-badge {
      background:rgba(34,186,229,.1); border:1px solid rgba(34,186,229,.25);
      border-radius:8px; padding:6px 14px;
      font-size:.85rem; color:var(--azul-claro); font-weight:700;
    }
    .empresa-titulo { font-size:1.4rem; font-weight:700; color:var(--branco); }
    .data-cadastro { font-size:.8rem; color:var(--texto-sec); margin-top:3px; }

    .badge-sim { display:inline-flex; align-items:center; gap:5px; background:rgba(78,205,196,.12); border:1px solid rgba(78,205,196,.3); border-radius:20px; padding:4px 12px; font-size:.78rem; color:var(--sucesso); font-weight:600; }
    .badge-nao { display:inline-flex; align-items:center; gap:5px; background:rgba(34,186,229,.1); border:1px solid rgba(34,186,229,.2); border-radius:20px; padding:4px 12px; font-size:.78rem; color:var(--azul-claro); font-weight:600; }

    .secao {
      background:var(--card); border:1px solid var(--borda);
      border-radius:14px; padding:24px 26px; margin-bottom:18px;
      position:relative; overflow:hidden;
    }
    .secao::before {
      content:''; position:absolute; top:0; left:0;
      width:3px; height:100%;
      background:linear-gradient(180deg,var(--principal),var(--ciano));
    }
    .secao-titulo {
      font-size:.85rem; font-weight:700; color:var(--azul-claro);
      text-transform:uppercase; letter-spacing:.06em;
      margin-bottom:18px; display:flex; align-items:center; gap:8px;
    }
    .grid-dados { display:grid; grid-template-columns:1fr 1fr; gap:14px 24px; }
    @media(max-width:540px) { .grid-dados { grid-template-columns:1fr; } }
    .dado { display:flex; flex-direction:column; gap:3px; }
    .dado .rot { font-size:.7rem; color:var(--texto-sec); text-transform:uppercase; letter-spacing:.05em; font-weight:600; }
    .dado .val { font-size:.9rem; color:var(--branco); font-weight:500; }
    .dado .val a { color:var(--azul-claro); text-decoration:none; }
    .dado .val a:hover { text-decoration:underline; }
    .col-full { grid-column:span 2; }
    @media(max-width:540px) { .col-full { grid-column:span 1; } }

    .plano-box {
      background:rgba(9,52,64,.5); border:1px solid var(--borda);
      border-radius:10px; padding:16px 18px;
      display:flex; align-items:center; gap:12px;
    }
    .plano-icone { font-size:1.4rem; }
    .plano-label { font-size:.95rem; font-weight:600; color:var(--branco); }
    .plano-sub { font-size:.78rem; color:var(--texto-sec); margin-top:2px; }
  </style>
</head>
<body>

<div class="topo">
  <div class="topo-esq">
    <img src="../bv/logo.webp" alt="Polo" />
    <h1>Detalhe do Cadastro</h1>
  </div>
  <div style="display:flex;gap:10px;align-items:center;">
    <a href="painel.php" class="btn-voltar">← Voltar</a>
    <a href="logout.php" class="btn-sair">Sair</a>
  </div>
</div>

<div class="conteudo">

  <div class="cabecalho-reg">
    <span class="id-badge">#<?= $r['id'] ?></span>
    <div>
      <div class="empresa-titulo"><?= htmlspecialchars($r['nome_fantasia']) ?></div>
      <div class="data-cadastro">
        Cadastrado em <?= date('d/m/Y \à\s H:i', strtotime($r['criado_em'])) ?>
        &nbsp;&nbsp;
        <?php if ($r['supera_vinculo'] === 'sim'): ?>
          <span class="badge-sim">✓ Vinculado ao Supera Parque</span>
        <?php else: ?>
          <span class="badge-nao">Novo membro</span>
        <?php endif; ?>
      </div>
    </div>
  </div>

  <!-- Empresa -->
  <div class="secao">
    <div class="secao-titulo">🏢 Empresa</div>
    <div class="grid-dados">
      <div class="dado col-full">
        <span class="rot">Nome Fantasia</span>
        <span class="val"><?= htmlspecialchars($r['nome_fantasia']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">CNPJ</span>
        <span class="val"><?= $r['sem_cnpj'] ? 'Não possui CNPJ' : htmlspecialchars($r['cnpj']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">CEP</span>
        <span class="val"><?= htmlspecialchars($r['cep']) ?></span>
      </div>
      <div class="dado col-full">
        <span class="rot">Endereço</span>
        <span class="val">
          <?= htmlspecialchars($r['endereco']) ?>, <?= htmlspecialchars($r['numero']) ?>
          <?= $r['complemento'] ? ' – ' . htmlspecialchars($r['complemento']) : '' ?>
        </span>
      </div>
      <div class="dado">
        <span class="rot">Bairro</span>
        <span class="val"><?= htmlspecialchars($r['bairro']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">Cidade / Estado</span>
        <span class="val"><?= htmlspecialchars($r['cidade']) ?> / <?= htmlspecialchars($r['estado']) ?></span>
      </div>
    </div>
  </div>

  <!-- Representante -->
  <div class="secao">
    <div class="secao-titulo">👤 Representante Legal</div>
    <div class="grid-dados">
      <div class="dado col-full">
        <span class="rot">Nome</span>
        <span class="val"><?= htmlspecialchars($r['rep_nome']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">Estado Civil</span>
        <span class="val"><?= htmlspecialchars($r['rep_estado_civil']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">Cargo</span>
        <span class="val"><?= htmlspecialchars($r['rep_cargo']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">RG</span>
        <span class="val"><?= htmlspecialchars($r['rep_rg']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">CPF</span>
        <span class="val"><?= htmlspecialchars($r['rep_cpf']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">Telefone</span>
        <span class="val"><?= htmlspecialchars($r['rep_telefone']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">E-mail</span>
        <span class="val"><a href="mailto:<?= htmlspecialchars($r['rep_email']) ?>"><?= htmlspecialchars($r['rep_email']) ?></a></span>
      </div>
    </div>
  </div>

  <!-- Contato Administrativo -->
  <div class="secao">
    <div class="secao-titulo">📋 Contato Administrativo</div>
    <div class="grid-dados">
      <div class="dado col-full">
        <span class="rot">Nome</span>
        <span class="val"><?= htmlspecialchars($r['adm_nome']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">E-mail</span>
        <span class="val"><a href="mailto:<?= htmlspecialchars($r['adm_email']) ?>"><?= htmlspecialchars($r['adm_email']) ?></a></span>
      </div>
      <div class="dado">
        <span class="rot">Celular</span>
        <span class="val"><?= htmlspecialchars($r['adm_celular']) ?></span>
      </div>
    </div>
  </div>

  <!-- Contato Financeiro -->
  <div class="secao">
    <div class="secao-titulo">💰 Contato Financeiro</div>
    <div class="grid-dados">
      <div class="dado col-full">
        <span class="rot">Nome</span>
        <span class="val"><?= htmlspecialchars($r['fin_nome']) ?></span>
      </div>
      <div class="dado">
        <span class="rot">E-mail</span>
        <span class="val"><a href="mailto:<?= htmlspecialchars($r['fin_email']) ?>"><?= htmlspecialchars($r['fin_email']) ?></a></span>
      </div>
      <div class="dado">
        <span class="rot">Celular</span>
        <span class="val"><?= htmlspecialchars($r['fin_celular']) ?></span>
      </div>
    </div>
  </div>

  <!-- Vínculo e Plano -->
  <div class="secao">
    <div class="secao-titulo">📅 Vínculo e Plano</div>
    <div class="grid-dados">
      <div class="dado">
        <span class="rot">Supera Parque</span>
        <span class="val"><?= $r['supera_vinculo'] === 'sim' ? 'Vinculado (isento)' : 'Não vinculado' ?></span>
      </div>
      <div class="dado">
        <span class="rot">Plano escolhido</span>
        <span class="val">
          <?php if ($r['supera_vinculo'] === 'sim'): ?>
            Isento de anuidade
          <?php elseif ($r['plano'] && isset($planos[$r['plano']])): ?>
            <?= $planos[$r['plano']] ?>
          <?php else: ?>
            —
          <?php endif; ?>
        </span>
      </div>
    </div>
  </div>

</div>
</body>
</html>