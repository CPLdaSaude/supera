<?php
// ============================================================
// CONFIG.PHP — Área Restrita
// Caminho: public_html/login/config.php
//
// Este arquivo pode permanecer no GitHub porque não contém
// credenciais. Os segredos ficam fora de public_html.
// ============================================================

date_default_timezone_set('America/Sao_Paulo');

define('APP_ENV', 'production');
define('BASE_URL', 'https://www.polodasauderp.com.br/login');
define('HOME_URL', 'https://www.polodasauderp.com.br');

define('SESSION_LIFETIME', 8 * 60 * 60);
define('RECAPTCHA_SITE_KEY', '');
define('RECAPTCHA_SECRET_KEY', '');
define('RECAPTCHA_MIN_SCORE', 0.5);

$privateConfigPath = dirname(__DIR__, 2) . '/config_polo.php';

if (!is_file($privateConfigPath)) {
    http_response_code(500);
    error_log('Arquivo de configuração privada não encontrado: ' . $privateConfigPath);
    exit('Configuração interna indisponível.');
}

$PRIVATE_CONFIG = require $privateConfigPath;

if (!is_array($PRIVATE_CONFIG)) {
    http_response_code(500);
    error_log('Configuração privada inválida.');
    exit('Configuração interna inválida.');
}

function config_get(string $path, mixed $default = null): mixed
{
    global $PRIVATE_CONFIG;

    $value = $PRIVATE_CONFIG;
    foreach (explode('.', $path) as $segment) {
        if (!is_array($value) || !array_key_exists($segment, $value)) {
            return $default;
        }
        $value = $value[$segment];
    }

    return $value;
}

function db_conectar(string $conexao): PDO
{
    static $connections = [];

    if (isset($connections[$conexao])) {
        return $connections[$conexao];
    }

    $cfg = config_get('databases.' . $conexao);

    if (!is_array($cfg)) {
        throw new RuntimeException('Conexão de banco não configurada: ' . $conexao);
    }

    $required = ['host', 'name', 'user', 'pass', 'charset'];
    foreach ($required as $key) {
        if (!array_key_exists($key, $cfg) || $cfg[$key] === '') {
            throw new RuntimeException(
                sprintf('Parâmetro "%s" ausente na conexão "%s".', $key, $conexao)
            );
        }
    }

    $dsn = sprintf(
        'mysql:host=%s;dbname=%s;charset=%s',
        $cfg['host'],
        $cfg['name'],
        $cfg['charset']
    );

    $connections[$conexao] = new PDO(
        $dsn,
        $cfg['user'],
        $cfg['pass'],
        [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,
        ]
    );

    // Todas as funções MySQL de data/hora (NOW, CURRENT_TIMESTAMP etc.)
    // passam a usar o horário oficial de Brasília nesta conexão.
    $connections[$conexao]->exec("SET time_zone = '-03:00'");

    return $connections[$conexao];
}

// Compatibilidade com o código atual.
function db(): PDO
{
    return db_conectar('arearestrita');
}

function db_inscricao(): PDO
{
    return db_conectar('inscricao');
}

function db_dados_polo(): PDO
{
    return db_conectar('dados_polo');
}

function iniciar_sessao(): void
{
    if (session_status() === PHP_SESSION_NONE) {
        session_set_cookie_params([
            'lifetime' => 0,
            'path'     => '/login',
            'domain'   => 'polodasauderp.com.br',
            'secure'   => true,
            'httponly' => true,
            'samesite' => 'Strict',
        ]);
        session_start();
    }
}

function json_out(bool $ok, string $msg, array $extra = []): never
{
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(
        array_merge(['ok' => $ok, 'msg' => $msg], $extra),
        JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES
    );
    exit;
}

function redir(string $url): never
{
    header('Location: ' . $url);
    exit;
}

function verificar_recaptcha(string $token): bool
{
    if (RECAPTCHA_SECRET_KEY === '') {
        return true;
    }

    $ch = curl_init('https://www.google.com/recaptcha/api/siteverify');

    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST           => true,
        CURLOPT_POSTFIELDS     => http_build_query([
            'secret'   => RECAPTCHA_SECRET_KEY,
            'response' => $token,
        ]),
        CURLOPT_TIMEOUT => 10,
    ]);

    $response = curl_exec($ch);
    curl_close($ch);

    if (!$response) {
        return false;
    }

    $data = json_decode($response, true);

    return isset($data['success'], $data['score'])
        && $data['success'] === true
        && $data['score'] >= RECAPTCHA_MIN_SCORE;
}

// Constantes temporárias de compatibilidade.
// Removeremos depois que todos os arquivos usarem config_get().
define('DB_HOST', (string) config_get('databases.arearestrita.host'));
define('DB_NAME', (string) config_get('databases.arearestrita.name'));
define('DB_USER', (string) config_get('databases.arearestrita.user'));
define('DB_PASS', (string) config_get('databases.arearestrita.pass'));
define('DB_CHARSET', (string) config_get('databases.arearestrita.charset', 'utf8mb4'));

define('SMTP_HOST', (string) config_get('smtp.host'));
define('SMTP_PORT', (int) config_get('smtp.port', 587));
define('SMTP_USER', (string) config_get('smtp.user'));
define('SMTP_PASS', (string) config_get('smtp.pass'));

define('EMAIL_FROM', (string) config_get('email.from_address'));
define('EMAIL_FROM_NAME', (string) config_get('email.from_name'));
define('EMAIL_SUPORTE', (string) config_get('email.support_address'));

define('GOOGLE_CLIENT_ID', (string) config_get('google_oauth.client_id'));
define('GOOGLE_CLIENT_SECRET', (string) config_get('google_oauth.client_secret'));
define('GOOGLE_REDIRECT_URI', BASE_URL . '/auth/google-cb.php');
