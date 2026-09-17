<?php
declare(strict_types=1);

use PHPMailer\PHPMailer\Exception as PHPMailerException;
use PHPMailer\PHPMailer\PHPMailer;

final class Mail
{
    private const FONT_FAMILY = 'Verdana, Arial, sans-serif';

    private static function criarMailer(array $opcoes = []): PHPMailer
    {
        $mail = new PHPMailer(true);
        $mail->isSMTP();
        $mail->Host = (string) config_get('smtp.host');
        $mail->SMTPAuth = true;
        $mail->AuthType = 'LOGIN';
        $mail->Username = (string) config_get('smtp.user');
        $mail->Password = (string) config_get('smtp.pass');
        $mail->Port = (int) config_get('smtp.port', 587);
        $mail->CharSet = 'UTF-8';

        $encryption = strtolower((string) config_get('smtp.encryption', 'tls'));
        $mail->SMTPSecure = ($encryption === 'ssl' || $encryption === 'smtps')
            ? PHPMailer::ENCRYPTION_SMTPS
            : PHPMailer::ENCRYPTION_STARTTLS;

        $mail->setFrom(
            (string) config_get('email.from_address'),
            (string) config_get('email.from_name')
        );

        $replyEmail = trim((string)($opcoes['reply_to_email']
            ?? config_get('email.reply_to_address', '')));
        $replyName = trim((string)($opcoes['reply_to_name']
            ?? config_get('email.reply_to_name', '')));

        if ($replyEmail !== '' && filter_var($replyEmail, FILTER_VALIDATE_EMAIL)) {
            $mail->addReplyTo($replyEmail, $replyName);
        }

        return $mail;
    }

    private static function assinaturaHtml(): string
    {
        return '<p style="margin:24px 0 0;">Atenciosamente,</p>'
            . '<p style="margin:4px 0 0;"><strong>Equipe Polo da Saúde</strong><br>'
            . 'Polo da Saúde da Região Metropolitana de Ribeirão Preto</p>';
    }

    private static function layoutHtml(string $conteudo): string
    {
        return sprintf(
            '<div style="font-family:%s;font-size:14px;line-height:1.7;color:#333;">%s%s</div>',
            self::FONT_FAMILY,
            $conteudo,
            self::assinaturaHtml()
        );
    }

    public static function enviarPersonalizado(
        array $destinatarios,
        string $assunto,
        string $html,
        string $texto,
        array $anexos = [],
        array $copias = [],
        array $opcoes = []
    ): void {
        $mail = self::criarMailer($opcoes);

        foreach ($destinatarios as $destinatario) {
            $email = trim((string)($destinatario['email'] ?? ''));
            $nome = trim((string)($destinatario['nome'] ?? ''));

            if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
                throw new InvalidArgumentException('Destinatário inválido: ' . $email);
            }

            $mail->addAddress($email, $nome);
        }

        foreach ($copias as $copia) {
            $email = trim((string)($copia['email'] ?? ''));
            $nome = trim((string)($copia['nome'] ?? ''));

            if (filter_var($email, FILTER_VALIDATE_EMAIL)) {
                $mail->addCC($email, $nome);
            }
        }

        foreach ($anexos as $anexo) {
            $path = (string)($anexo['path'] ?? '');
            $name = (string)($anexo['name'] ?? basename($path));

            if ($path === '' || !is_file($path)) {
                throw new RuntimeException('Anexo não encontrado: ' . $path);
            }

            $mail->addAttachment($path, $name);
        }

        $mail->isHTML(true);
        $mail->Subject = $assunto;
        $mail->Body = self::layoutHtml($html);
        $mail->AltBody = $texto;

        try {
            $mail->send();
        } catch (PHPMailerException $e) {
            error_log('Falha SMTP: ' . $e->getMessage());
            throw new RuntimeException('Não foi possível enviar o e-mail.');
        }
    }
}
