<?php
declare(strict_types=1);
require_once __DIR__ . '/../../auth/guard.php';
require_once __DIR__ . '/helpers.php';
guard_permissao('juridico');

$id = (int)($_GET['empresa_id'] ?? 0);
$tipo = (string)($_GET['tipo'] ?? '');
$colunas = [
    'contrato_social' => 'contrato_social_arquivo',
    'documento_responsavel' => 'documento_identificacao_arquivo',
];
if ($id <= 0 || !isset($colunas[$tipo])) { http_response_code(400); exit('Documento inválido.'); }
$stmt = db_inscricao()->prepare('SELECT ' . $colunas[$tipo] . ' AS arquivo FROM adesoes WHERE id=:id LIMIT 1');
$stmt->execute([':id'=>$id]);
$row = $stmt->fetch();
$path = juridico_documento_path($row['arquivo'] ?? null);
if (!$path) { http_response_code(404); exit('Documento não encontrado.'); }
$download = !empty($_GET['download']);
header('Content-Type: application/pdf');
header('Content-Length: ' . filesize($path));
header('Content-Disposition: ' . ($download ? 'attachment' : 'inline') . '; filename="' . basename($path) . '"');
header('X-Content-Type-Options: nosniff');
readfile($path);
exit;
