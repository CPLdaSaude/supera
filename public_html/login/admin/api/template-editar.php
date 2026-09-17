<?php
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/../../lib/Auditoria.php';

if (!$usuario_logado['is_master']) {
    json_out(false, 'Acesso negado.');
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    json_out(false, 'Método inválido.');
}


$id = (int)($_POST['id'] ?? 0);
if ($id <= 0) json_out(false, 'ID inválido.');

$nome = trim((string)($_POST['nome'] ?? ''));
$descricao = trim((string)($_POST['descricao'] ?? ''));
$assunto = trim((string)($_POST['assunto'] ?? ''));
$conteudo = (string)($_POST['conteudo_html'] ?? '');
$tipo = trim((string)($_POST['tipo_gatilho'] ?? ''));

$automatico =
    !empty($_POST['enviar_destinatario_automatico'])
        ? 1
        : 0;

$masters =
    !empty($_POST['enviar_masters'])
        ? 1
        : 0;

$grupos = array_values(
    array_unique(
        array_filter(
            array_map('intval', $_POST['grupos'] ?? [])
        )
    )
);

if ($nome === '') json_out(false, 'Informe o nome.');
if ($assunto === '') json_out(false, 'Informe o assunto.');
if (trim($conteudo) === '') json_out(false, 'Informe a mensagem.');
if ($tipo === '') json_out(false, 'Selecione o evento.');

$stmtEvento = db()->prepare(
    "SELECT
        codigo,
        destinatario_automatico_nome
     FROM email_eventos
     WHERE codigo = :codigo
       AND ativo = 1
     LIMIT 1"
);
$stmtEvento->execute([':codigo' => $tipo]);
$evento = $stmtEvento->fetch();

if (!$evento) {
    json_out(false, 'Evento inválido ou inativo.');
}

if ($automatico && empty($evento['destinatario_automatico_nome'])) {
    json_out(
        false,
        'Este evento não possui destinatário automático.'
    );
}

if (!$automatico && !$masters && !$grupos) {
    json_out(
        false,
        'Selecione ao menos um destinatário.'
    );
}

if ($grupos) {
    $ph = implode(',', array_fill(0, count($grupos), '?'));

    $stmtGrupos = db()->prepare(
        "SELECT id
         FROM auth_grupos
         WHERE ativo = 1
           AND id IN ($ph)"
    );
    $stmtGrupos->execute($grupos);

    $idsValidos = array_map(
        'intval',
        array_column($stmtGrupos->fetchAll(), 'id')
    );

    sort($idsValidos);
    $idsRecebidos = $grupos;
    sort($idsRecebidos);

    if ($idsValidos !== $idsRecebidos) {
        json_out(
            false,
            'Um ou mais grupos selecionados são inválidos.'
        );
    }
}

/*
 * Mantém o campo antigo coerente para compatibilidade.
 */
$destinoLegado = $automatico
    ? ($grupos ? 'grupos_contexto' : 'contexto')
    : 'grupos';

try {
    db()->beginTransaction();

    db()->prepare(
        "UPDATE email_templates
         SET nome=:nome,
             descricao=:descricao,
             tipo_gatilho=:tipo,
             assunto=:assunto,
             conteudo_html=:conteudo,
             grupos_destinatarios=:grupos,
             destinatario_tipo=:destino_legado,
             enviar_destinatario_automatico=:automatico,
             enviar_masters=:masters
         WHERE id=:id"
    )->execute([
        ':nome' => $nome,
        ':descricao' => $descricao ?: null,
        ':tipo' => $tipo,
        ':assunto' => $assunto,
        ':conteudo' => $conteudo,
        ':grupos' => json_encode(
            $grupos,
            JSON_UNESCAPED_UNICODE
        ),
        ':destino_legado' => $destinoLegado,
        ':automatico' => $automatico,
        ':masters' => $masters,
        ':id' => $id,
    ]);

    db()->prepare(
        "DELETE FROM email_template_grupos
         WHERE template_id = :template_id"
    )->execute([':template_id' => $id]);

    $templateId = $id;

    if ($grupos) {
        $insertGrupo = db()->prepare(
            "INSERT INTO email_template_grupos
             (template_id, grupo_id)
             VALUES (:template_id, :grupo_id)"
        );

        foreach ($grupos as $grupoId) {
            $insertGrupo->execute([
                ':template_id' => $templateId,
                ':grupo_id' => $grupoId,
            ]);
        }
    }

    db()->commit();

    Auditoria::registrar(
        (int)$usuario_logado['id'],
        'template_editado',
        'email_templates',
        'Editou template: ' . $nome
    );

    json_out(true, 'Template atualizado com sucesso.');
} catch (Throwable $e) {
    if (db()->inTransaction()) {
        db()->rollBack();
    }

    error_log('Editar template: ' . $e->getMessage());
    json_out(false, 'Erro ao atualizar template.');
}
