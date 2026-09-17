<?php
// ============================================================
//  LIB/EMAILTEMPLATE.PHP — Gerenciamento de templates de email
//  Caminho: public_html/login/lib/EmailTemplate.php
// ============================================================

require_once __DIR__ . '/../vendor/autoload.php';

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

class EmailTemplate {

    /**
     * Envia email usando um template
     *
     * @param string $nome_template Nome do template (ex: 'irregularidade_conferencia')
     * @param array $dados Dados para substituir no template (ex: ['nome_fantasia' => 'XYZ'])
     * @return array ['sucesso' => int, 'falha' => int, 'emails' => array]
     */
    public static function enviar(string $nome_template, array $dados = []): array {
        $resultado = ['sucesso' => 0, 'falha' => 0, 'emails' => []];

        try {
            // Busca o template
            $stmt = db()->prepare("
                SELECT id, assunto, conteudo_html, grupos_destinatarios
                FROM email_templates
                WHERE LOWER(nome) = LOWER(:nome) AND ativo = 1
                LIMIT 1
            ");
            $stmt->execute([':nome' => $nome_template]);
            $template = $stmt->fetch();

            if (!$template) {
                error_log("Template de email não encontrado: {$nome_template}");
                return $resultado;
            }

            // Processa o conteúdo (substitui placeholders)
            $assunto = self::_processar_conteudo($template['assunto'], $dados);
            $corpo   = self::_processar_conteudo($template['conteudo_html'], $dados);

            // Busca os grupos destinatários
            $grupos = json_decode($template['grupos_destinatarios'], true) ?? [];
            if (empty($grupos)) {
                error_log("Template {$nome_template} sem grupos destinatários configurados");
                return $resultado;
            }

            $grupos = array_unique($grupos);

            // Coleta todos os emails únicos de todos os grupos
            $todos_emails = [];
            foreach ($grupos as $nome_grupo) {
                foreach (self::_obter_emails_grupo($nome_grupo) as $email) {
                    $todos_emails[$email] = true;
                }
            }

            if (empty($todos_emails)) {
                error_log("Nenhum destinatário encontrado para o template: {$nome_template}");
                return $resultado;
            }

            // Envia um email para cada destinatário único via PHPMailer + Brevo
            foreach (array_keys($todos_emails) as $email) {
                try {
                    $mail = new PHPMailer(true);
                    $mail->isSMTP();
                    $mail->Host       = SMTP_HOST;
                    $mail->SMTPAuth   = true;
                    $mail->AuthType   = 'LOGIN';
                    $mail->Username   = SMTP_USER;
                    $mail->Password   = SMTP_PASS;
                    $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
                    $mail->Port       = SMTP_PORT;
                    $mail->CharSet    = 'UTF-8';

                    $mail->setFrom(EMAIL_FROM, 'Polo da Saúde');
                    $mail->addAddress($email);
                    $mail->isHTML(true);
                    $mail->Subject = $assunto;
                    $mail->Body    = $corpo;
                    $mail->AltBody = strip_tags(str_replace(['<br>', '<br/>', '</p>'], ["\n", "\n", "\n\n"], $corpo));

                    $mail->send();
                    $resultado['sucesso']++;
                    $resultado['emails'][] = ['email' => $email, 'status' => 'enviado'];
                } catch (Exception $e) {
                    $resultado['falha']++;
                    $resultado['emails'][] = ['email' => $email, 'status' => 'falha', 'erro' => $e->getMessage()];
                    error_log("Falha ao enviar email para {$email}: " . $e->getMessage());
                }
            }

        } catch (PDOException $e) {
            error_log('Erro ao enviar email via template: ' . $e->getMessage());
        }

        return $resultado;
    }

    /**
     * Processa conteúdo substituindo placeholders {{chave}}
     */
    private static function _processar_conteudo(string $conteudo, array $dados): string {
        foreach ($dados as $chave => $valor) {
            $conteudo = str_replace('{{' . $chave . '}}', htmlspecialchars((string)$valor), $conteudo);
        }
        return $conteudo;
    }

    /**
     * Obtém emails de todos os usuários ativos de um grupo
     */
    private static function _obter_emails_grupo(string $nome_grupo): array {
        try {
            $stmt = db()->prepare("
                SELECT DISTINCT u.email
                FROM auth_usuarios u
                INNER JOIN auth_usuarios_grupos ug ON ug.usuario_id = u.id
                INNER JOIN auth_grupos g ON g.id = ug.grupo_id
                WHERE LOWER(g.nome) = LOWER(:nome)
                AND u.ativo = 1
                AND g.ativo = 1
                ORDER BY u.email ASC
            ");
            $stmt->execute([':nome' => $nome_grupo]);
            return array_column($stmt->fetchAll(), 'email');
        } catch (PDOException $e) {
            error_log('Erro ao obter emails do grupo: ' . $e->getMessage());
            return [];
        }
    }

    /**
     * Retorna todos os templates disponíveis
     */
    public static function listar_todos(): array {
        try {
            return db()->query("
                SELECT id, nome, descricao, tipo_gatilho, ativo
                FROM email_templates
                ORDER BY nome ASC
            ")->fetchAll();
        } catch (PDOException $e) {
            error_log('Erro ao listar templates: ' . $e->getMessage());
            return [];
        }
    }

    /**
     * Cria um novo template
     */
    public static function criar(string $nome, string $assunto, string $conteudo_html, array $grupos, string $tipo_gatilho = '', string $descricao = ''): bool {
        try {
            return db()->prepare("
                INSERT INTO email_templates (nome, descricao, tipo_gatilho, assunto, conteudo_html, grupos_destinatarios, ativo)
                VALUES (:nome, :desc, :tipo, :assunto, :conteudo, :grupos, 1)
            ")->execute([
                ':nome'    => $nome,
                ':desc'    => $descricao,
                ':tipo'    => $tipo_gatilho,
                ':assunto' => $assunto,
                ':conteudo'=> $conteudo_html,
                ':grupos'  => json_encode($grupos, JSON_UNESCAPED_UNICODE)
            ]);
        } catch (PDOException $e) {
            error_log('Erro ao criar template: ' . $e->getMessage());
            return false;
        }
    }
}
