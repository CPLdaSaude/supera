<?php
// lib/Mailer.php — Helper de envio via SMTP Brevo

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP;
use PHPMailer\PHPMailer\Exception;

require_once __DIR__ . '/../vendor/autoload.php';

function enviarEmail(string $destinatario, string $nomeDestinatario, string $assunto, string $corpoHtml): bool
{
    $mail = new PHPMailer(true);

    try {
        // Servidor SMTP
        $mail->isSMTP();
        $mail->Host       = SMTP_HOST;
        $mail->SMTPAuth   = true;
        $mail->Username   = SMTP_USER;
        $mail->Password   = SMTP_PASS;
        $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS; // Para porta 587
        $mail->Port       = SMTP_PORT;
        $mail->CharSet    = 'UTF-8';

        // Remetente e destinatário
        $mail->setFrom(EMAIL_FROM, EMAIL_NAME);
        $mail->addAddress($destinatario, $nomeDestinatario);
        $mail->addReplyTo(EMAIL_FROM, EMAIL_NAME);

        // Conteúdo
        $mail->isHTML(true);
        $mail->Subject = $assunto;
        $mail->Body    = $corpoHtml;
        $mail->AltBody = strip_tags($corpoHtml);

        $mail->send();
        return true;

    } catch (Exception $e) {
        error_log('Mailer Error: ' . $mail->ErrorInfo);
        return false;
    }
}