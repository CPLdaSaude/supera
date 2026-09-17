<?php
// ============================================================
//  LIB/GRUPOSEMAIL.PHP — Envio de emails para grupos
//  Caminho: public_html/login/lib/GruposEmail.php
// ============================================================

class GruposEmail {
    
    /**
     * Envia email para todos os usuários de um grupo
     * 
     * @param string $nome_grupo Nome do grupo (ex: 'administrativo')
     * @param string $assunto Assunto do email
     * @param string $corpo Corpo do email (pode ser HTML ou texto)
     * @param string|null $remetente Email do remetente (default: EMAIL_FROM)
     * @return array ['sucesso' => int, 'falha' => int, 'emails' => array]
     */
    public static function enviar(
        string $nome_grupo,
        string $assunto,
        string $corpo,
        ?string $remetente = null
    ): array {
        $remetente = $remetente ?? EMAIL_FROM;
        $resultado = [
            'sucesso' => 0,
            'falha'   => 0,
            'emails'  => []
        ];
        
        try {
            // Busca o grupo
            $stmt = db()->prepare("
                SELECT id FROM auth_grupos 
                WHERE LOWER(nome) = LOWER(:nome) AND ativo = 1
                LIMIT 1
            ");
            $stmt->execute([':nome' => $nome_grupo]);
            $grupo = $stmt->fetch();
            
            if (!$grupo) {
                return $resultado; // Grupo não encontrado
            }
            
            // Busca todos os usuários ativos do grupo
            $stmt = db()->prepare("
                SELECT DISTINCT u.email, u.nome
                FROM auth_usuarios u
                INNER JOIN auth_usuarios_grupos ug ON ug.usuario_id = u.id
                WHERE ug.grupo_id = :grupo_id
                AND u.ativo = 1
                ORDER BY u.email ASC
            ");
            $stmt->execute([':grupo_id' => $grupo['id']]);
            $usuarios = $stmt->fetchAll();
            
            // Envia email para cada usuário
            foreach ($usuarios as $usuario) {
                $email = $usuario['email'];
                $nome = $usuario['nome'];
                
                // Prepara headers
                $headers = "From: " . EMAIL_FROM_NAME . " <" . $remetente . ">\r\n"
                         . "Reply-To: " . EMAIL_FROM . "\r\n"
                         . "Content-Type: text/html; charset=UTF-8\r\n"
                         . "X-Mailer: PHP/" . phpversion();
                
                // Tenta enviar
                if (mail($email, $assunto, $corpo, $headers)) {
                    $resultado['sucesso']++;
                    $resultado['emails'][] = ['email' => $email, 'status' => 'enviado'];
                } else {
                    $resultado['falha']++;
                    $resultado['emails'][] = ['email' => $email, 'status' => 'falha'];
                }
            }
            
        } catch (PDOException $e) {
            error_log('Erro ao enviar email para grupo: ' . $e->getMessage());
        }
        
        return $resultado;
    }
    
    /**
     * Retorna lista de emails de um grupo (útil para BCC)
     * 
     * @param string $nome_grupo Nome do grupo
     * @return array Lista de emails
     */
    public static function obter_emails(string $nome_grupo): array {
        $emails = [];
        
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
            $emails = array_column($stmt->fetchAll(), 'email');
        } catch (PDOException $e) {
            error_log('Erro ao obter emails do grupo: ' . $e->getMessage());
        }
        
        return $emails;
    }
    
    /**
     * Retorna lista de usuários de um grupo
     * 
     * @param string $nome_grupo Nome do grupo
     * @return array Lista de usuários com id, nome, email
     */
    public static function obter_usuarios(string $nome_grupo): array {
        $usuarios = [];
        
        try {
            $stmt = db()->prepare("
                SELECT DISTINCT u.id, u.nome, u.email
                FROM auth_usuarios u
                INNER JOIN auth_usuarios_grupos ug ON ug.usuario_id = u.id
                INNER JOIN auth_grupos g ON g.id = ug.grupo_id
                WHERE LOWER(g.nome) = LOWER(:nome)
                AND u.ativo = 1
                AND g.ativo = 1
                ORDER BY u.nome ASC
            ");
            $stmt->execute([':nome' => $nome_grupo]);
            $usuarios = $stmt->fetchAll();
        } catch (PDOException $e) {
            error_log('Erro ao obter usuários do grupo: ' . $e->getMessage());
        }
        
        return $usuarios;
    }
}
