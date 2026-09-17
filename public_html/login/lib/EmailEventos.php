<?php
declare(strict_types=1);

require_once __DIR__ . '/../config.php';
require_once __DIR__ . '/Mail.php';

final class EmailEventos
{
    public static function catalogo(): array
    {
        try {
            $stmt = db()->query(
                "SELECT
                    codigo,
                    nome,
                    descricao,
                    destinatario_automatico_nome,
                    destinatario_automatico_descricao,
                    variaveis_json,
                    destinatario_padrao,
                    ativo
                 FROM email_eventos
                 ORDER BY nome"
            );
            $eventos = [];
            foreach ($stmt->fetchAll() as $row) {
                $row['variaveis'] = json_decode((string)$row['variaveis_json'], true) ?: [];
                $eventos[$row['codigo']] = $row;
            }
            return $eventos;
        } catch (Throwable $e) {
            error_log('Falha ao carregar catálogo de e-mails: ' . $e->getMessage());
            return [];
        }
    }

    public static function disparar(
        string $evento,
        array $dados,
        array $anexos = [],
        array $opcoes = []
    ): array {
        $resultado = ['enviados' => 0, 'falhas' => [], 'ignorados' => 0];

        try {
            $stmt = db()->prepare(
                "SELECT * FROM email_templates
                 WHERE tipo_gatilho = :evento AND ativo = 1
                 ORDER BY id"
            );
            $stmt->execute([':evento' => $evento]);
            $templates = $stmt->fetchAll();
        } catch (Throwable $e) {
            self::registrarHistorico($evento, null, 'falha', [], null, $e->getMessage(), $dados);
            return ['enviados' => 0, 'falhas' => [$e->getMessage()], 'ignorados' => 0];
        }

        if (!$templates) {
            self::registrarHistorico(
                $evento,
                null,
                'ignorado',
                [],
                null,
                'Nenhum template ativo configurado para o evento.',
                $dados
            );
            $resultado['ignorados'] = 1;
            return $resultado;
        }

        foreach ($templates as $template) {
            $destinatarios = [];

            try {
                $grupos = json_decode(
                    (string)($template['grupos_destinatarios'] ?? '[]'),
                    true
                );
                $grupos = is_array($grupos) ? $grupos : [];

                /*
                 * Grupos adicionais: a existência dos vínculos em
                 * email_template_grupos determina se há grupos configurados.
                 */
                $destinatarios = array_merge(
                    $destinatarios,
                    self::destinatariosPorTemplate(
                        (int)$template['id'],
                        $grupos
                    )
                );

                if (!empty($template['enviar_masters'])) {
                    $destinatarios = array_merge(
                        $destinatarios,
                        self::destinatariosMasters()
                    );
                }

                if (!empty($template['enviar_destinatario_automatico'])) {
                    $destinatarios = array_merge(
                        $destinatarios,
                        self::normalizarDestinatarios(
                            $opcoes['destinatarios'] ?? []
                        )
                    );
                }

                $destinatarios = self::unicos($destinatarios);

                if (!$destinatarios) {
                    throw new RuntimeException(
                        'Nenhum destinatário ativo encontrado para o template.'
                    );
                }

                $assunto = self::render(
                    (string)$template['assunto'],
                    $dados,
                    false
                );
                $html = self::render(
                    (string)$template['conteudo_html'],
                    $dados,
                    true
                );
                $texto = trim(
                    html_entity_decode(
                        strip_tags(
                            str_replace(
                                ['<br>', '<br/>', '<br />', '</p>'],
                                ["\n", "\n", "\n", "\n\n"],
                                $html
                            )
                        ),
                        ENT_QUOTES | ENT_HTML5,
                        'UTF-8'
                    )
                );

                Mail::enviarPersonalizado(
                    $destinatarios,
                    $assunto,
                    $html,
                    $texto,
                    $anexos,
                    self::normalizarDestinatarios($opcoes['copias'] ?? []),
                    [
                        'reply_to_email' => $opcoes['reply_to_email'] ?? null,
                        'reply_to_name' => $opcoes['reply_to_name'] ?? null,
                    ]
                );

                self::registrarHistorico(
                    $evento,
                    (int)$template['id'],
                    'enviado',
                    $destinatarios,
                    $assunto,
                    null,
                    $dados
                );
                $resultado['enviados']++;
            } catch (Throwable $e) {
                self::registrarHistorico(
                    $evento,
                    (int)($template['id'] ?? 0) ?: null,
                    'falha',
                    $destinatarios,
                    $template['assunto'] ?? null,
                    $e->getMessage(),
                    $dados
                );
                $resultado['falhas'][] = $e->getMessage();
                error_log("Falha no evento {$evento}: " . $e->getMessage());
            }
        }

        return $resultado;
    }

    private static function destinatariosMasters(): array
    {
        /*
         * Estrutura definitiva após a migração de Tipos para Grupos.
         */
        try {
            $stmt = db()->query(
                "SELECT email, nome
                 FROM auth_usuarios
                 WHERE ativo = 1
                   AND is_master = 1
                 ORDER BY nome"
            );

            return self::normalizarDestinatarios($stmt->fetchAll());
        } catch (Throwable $e) {
            /*
             * Compatibilidade caso a Fase 2 ainda não tenha sido concluída:
             * no modelo antigo, tipo_id NULL identificava o Master.
             */
            try {
                $stmt = db()->query(
                    "SELECT email, nome
                     FROM auth_usuarios
                     WHERE ativo = 1
                       AND tipo_id IS NULL
                     ORDER BY nome"
                );

                return self::normalizarDestinatarios($stmt->fetchAll());
            } catch (Throwable $fallback) {
                error_log(
                    'Falha ao localizar usuários Master: '
                    . $fallback->getMessage()
                );
                return [];
            }
        }
    }

    private static function destinatariosPorTemplate(
        int $templateId,
        array $gruposLegados = []
    ): array {
        /*
         * Primeiro usa os vínculos por ID. O nome do grupo pode mudar sem
         * afetar o template.
         */
        try {
            $stmt = db()->prepare(
                "SELECT DISTINCT u.email, u.nome
                 FROM auth_usuarios u
                 JOIN auth_usuarios_grupos ug
                   ON ug.usuario_id = u.id
                 JOIN auth_grupos g
                   ON g.id = ug.grupo_id
                 JOIN email_template_grupos etg
                   ON etg.grupo_id = g.id
                 WHERE etg.template_id = :template_id
                   AND u.ativo = 1
                   AND g.ativo = 1
                 ORDER BY u.nome"
            );
            $stmt->execute([':template_id' => $templateId]);
            $destinatarios = $stmt->fetchAll();

            if ($destinatarios) {
                return self::normalizarDestinatarios($destinatarios);
            }
        } catch (Throwable $e) {
            error_log(
                'Falha ao consultar grupos por ID: ' . $e->getMessage()
            );
        }

        /*
         * Compatibilidade temporária com templates antigos ainda gravados
         * por nome. Depois que forem editados, passam a usar IDs.
         */
        $gruposLegados = array_values(
            array_filter(array_map('trim', $gruposLegados))
        );

        if (!$gruposLegados) {
            return [];
        }

        $ph = implode(',', array_fill(0, count($gruposLegados), '?'));

        $stmt = db()->prepare(
            "SELECT DISTINCT u.email, u.nome
             FROM auth_usuarios u
             JOIN auth_usuarios_grupos ug
               ON ug.usuario_id = u.id
             JOIN auth_grupos g
               ON g.id = ug.grupo_id
             WHERE u.ativo = 1
               AND g.ativo = 1
               AND g.nome IN ($ph)
             ORDER BY u.nome"
        );
        $stmt->execute($gruposLegados);

        return self::normalizarDestinatarios($stmt->fetchAll());
    }

    private static function normalizarDestinatarios(array $items): array
    {
        $normalizados = [];
        foreach ($items as $item) {
            if (is_string($item)) {
                $item = ['email' => $item, 'nome' => ''];
            }
            $email = mb_strtolower(trim((string)($item['email'] ?? '')), 'UTF-8');
            if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
                continue;
            }
            $normalizados[] = [
                'email' => $email,
                'nome' => trim((string)($item['nome'] ?? '')),
            ];
        }
        return $normalizados;
    }

    private static function unicos(array $items): array
    {
        $map = [];
        foreach ($items as $item) {
            $map[$item['email']] = $item;
        }
        return array_values($map);
    }

    private static function render(string $texto, array $dados, bool $html): string
    {
        foreach ($dados as $chave => $valor) {
            if (!is_scalar($valor) && $valor !== null) {
                continue;
            }

            $valor = (string)$valor;
            if ($html) {
                $valor = nl2br(
                    htmlspecialchars(
                        $valor,
                        ENT_QUOTES | ENT_SUBSTITUTE,
                        'UTF-8'
                    ),
                    false
                );
            } else {
                $valor = trim(strip_tags($valor));
            }

            $texto = str_replace('{{' . $chave . '}}', $valor, $texto);
        }

        return $texto;
    }

    private static function registrarHistorico(
        string $evento,
        ?int $templateId,
        string $status,
        array $destinatarios,
        ?string $assunto,
        ?string $erro,
        array $contexto
    ): void {
        try {
            db()->prepare(
                "INSERT INTO email_envios_historico
                 (evento_codigo,template_id,status,destinatarios_json,assunto,erro,contexto_json)
                 VALUES
                 (:evento,:template,:status,:destinatarios,:assunto,:erro,:contexto)"
            )->execute([
                ':evento' => $evento,
                ':template' => $templateId,
                ':status' => $status,
                ':destinatarios' => json_encode(
                    $destinatarios,
                    JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES
                ),
                ':assunto' => $assunto,
                ':erro' => $erro,
                ':contexto' => json_encode(
                    $contexto,
                    JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES
                ),
            ]);
        } catch (Throwable $e) {
            error_log('Falha ao registrar histórico de e-mail: ' . $e->getMessage());
        }
    }
}
