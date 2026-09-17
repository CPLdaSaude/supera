<?php
// ============================================================
//  LIB/AUDITORIA.PHP — Sistema de auditoria
//  Caminho: public_html/login/lib/Auditoria.php
// ============================================================

class Auditoria {
    
    /**
     * Registra uma ação no sistema de auditoria
     * 
     * @param int|null $usuario_id ID do usuário (null se não logado)
     * @param string $acao Tipo de ação (ex: 'login_sucesso', 'usuario_criado')
     * @param string|null $modulo Módulo afetado (ex: 'usuarios', 'grupos')
     * @param string|null $descricao Descrição legível da ação
     * @param array|null $dados_antigos Estado anterior do registro
     * @param array|null $dados_novos Estado novo do registro
     * @return bool Sucesso da operação
     */
    public static function registrar(
        ?int $usuario_id,
        string $acao,
        ?string $modulo = null,
        ?string $descricao = null,
        ?array $dados_antigos = null,
        ?array $dados_novos = null
    ): bool {
        try {
            $ip = $_SERVER['REMOTE_ADDR'] ?? null;
            $user_agent = $_SERVER['HTTP_USER_AGENT'] ?? null;
            $user_agent = $user_agent ? substr($user_agent, 0, 255) : null;
            
            $stmt = db()->prepare("
                INSERT INTO auth_auditoria 
                (usuario_id, acao, modulo, descricao, dados_antigos, dados_novos, ip, user_agent, criado_em)
                VALUES (:uid, :acao, :mod, :desc, :antigos, :novos, :ip, :ua, :criado_em)
            ");
            
            $stmt->execute([
                ':uid'     => $usuario_id,
                ':acao'    => $acao,
                ':mod'     => $modulo,
                ':desc'    => $descricao,
                ':antigos' => $dados_antigos ? json_encode($dados_antigos, JSON_UNESCAPED_UNICODE) : null,
                ':novos'   => $dados_novos ? json_encode($dados_novos, JSON_UNESCAPED_UNICODE) : null,
                ':ip'      => $ip,
                ':ua'      => $user_agent,
                ':criado_em' => (new DateTimeImmutable('now', new DateTimeZone('America/Sao_Paulo')))->format('Y-m-d H:i:s'),
            ]);
            
            return true;
        } catch (PDOException $e) {
            // Log silencioso — não bloqueia a ação principal
            error_log('Erro ao registrar auditoria: ' . $e->getMessage());
            return false;
        }
    }
    
    /**
     * Atalho para registrar login bem-sucedido
     */
    public static function login_sucesso(int $usuario_id, string $email): void {
        self::registrar(
            $usuario_id,
            'login_sucesso',
            'autenticacao',
            "Login bem-sucedido: {$email}"
        );
    }
    
    /**
     * Atalho para registrar tentativa de login falhada
     */
    public static function login_falha(string $email, string $motivo): void {
        self::registrar(
            null,
            'login_falha',
            'autenticacao',
            "Tentativa de login falhou: {$email} — {$motivo}"
        );
    }
    
    /**
     * Atalho para registrar criação de usuário
     */
    public static function usuario_criado(int $usuario_id, array $dados): void {
        self::registrar(
            $usuario_id,
            'usuario_criado',
            'usuarios',
            "Novo usuário criado: {$dados['email']}",
            null,
            $dados
        );
    }
    
    /**
     * Atalho para registrar edição de usuário
     */
    public static function usuario_editado(int $usuario_id, array $antigos, array $novos): void {
        self::registrar(
            $usuario_id,
            'usuario_editado',
            'usuarios',
            "Usuário editado: ID {$novos['id']}",
            $antigos,
            $novos
        );
    }
    
    /**
     * Atalho para registrar ativação/desativação de usuário
     */
    public static function usuario_toggle(int $usuario_id, int $usuario_id_afetado, bool $ativo): void {
        $status = $ativo ? 'ativado' : 'desativado';
        self::registrar(
            $usuario_id,
            'usuario_' . ($ativo ? 'ativado' : 'desativado'),
            'usuarios',
            "Usuário {$status}: ID {$usuario_id_afetado}"
        );
    }
    
    /**
     * Atalho para registrar criação de grupo
     */
    public static function grupo_criado(int $usuario_id, array $dados): void {
        self::registrar(
            $usuario_id,
            'grupo_criado',
            'grupos',
            "Novo grupo criado: {$dados['nome']}",
            null,
            $dados
        );
    }
    
    /**
     * Atalho para registrar edição de grupo
     */
    public static function grupo_editado(int $usuario_id, array $antigos, array $novos): void {
        self::registrar(
            $usuario_id,
            'grupo_editado',
            'grupos',
            "Grupo editado: {$novos['nome']}",
            $antigos,
            $novos
        );
    }
    
    /**
     * Atalho para registrar ativação/desativação de grupo
     */
    public static function grupo_toggle(int $usuario_id, int $grupo_id, string $nome_grupo, bool $ativo): void {
        $status = $ativo ? 'ativado' : 'desativado';
        self::registrar(
            $usuario_id,
            'grupo_' . ($ativo ? 'ativado' : 'desativado'),
            'grupos',
            "Grupo {$status}: {$nome_grupo}"
        );
    }
    
    /**
     * Atalho para registrar adição de usuário a grupo
     */
    public static function usuario_adicionado_grupo(int $usuario_id, string $email_usuario, string $nome_grupo): void {
        self::registrar(
            $usuario_id,
            'usuario_adicionado_grupo',
            'grupos',
            "Usuário {$email_usuario} adicionado ao grupo {$nome_grupo}"
        );
    }
    
    /**
     * Atalho para registrar remoção de usuário de grupo
     */
    public static function usuario_removido_grupo(int $usuario_id, string $email_usuario, string $nome_grupo): void {
        self::registrar(
            $usuario_id,
            'usuario_removido_grupo',
            'grupos',
            "Usuário {$email_usuario} removido do grupo {$nome_grupo}"
        );
    }
}
