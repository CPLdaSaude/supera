-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 17/09/2026 às 18:26
-- Versão do servidor: 11.8.9-MariaDB-log
-- Versão do PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `u345492777_inscricao`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `adesoes`
--

CREATE TABLE `adesoes` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome_fantasia` varchar(255) NOT NULL,
  `sem_cnpj` tinyint(1) NOT NULL,
  `cnpj` varchar(20) DEFAULT NULL,
  `razao_social` varchar(255) DEFAULT NULL,
  `cnae_principal` varchar(350) DEFAULT NULL,
  `cnaes_secundarios` longtext DEFAULT NULL,
  `endereco` varchar(255) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `complemento` varchar(100) DEFAULT NULL,
  `bairro` varchar(100) NOT NULL,
  `cidade` varchar(100) NOT NULL,
  `estado` char(2) NOT NULL,
  `cep` varchar(10) NOT NULL,
  `rep_nome` varchar(255) NOT NULL,
  `rep_estado_civil` varchar(50) NOT NULL,
  `rep_cargo` varchar(100) NOT NULL,
  `rep_rg` varchar(20) NOT NULL,
  `rep_cpf` varchar(14) NOT NULL,
  `rep_celular` varchar(15) NOT NULL,
  `rep_email` varchar(255) NOT NULL,
  `adm_nome` varchar(255) NOT NULL,
  `adm_email` varchar(255) NOT NULL,
  `adm_celular` varchar(15) NOT NULL,
  `fin_nome` varchar(255) NOT NULL,
  `fin_email` varchar(255) NOT NULL,
  `fin_celular` varchar(15) NOT NULL,
  `supera_vinculo` enum('sim','nao') NOT NULL,
  `ativo` tinyint(1) DEFAULT 0,
  `ct` tinyint(1) NOT NULL DEFAULT 0,
  `incluido_agenda_grupo` tinyint(1) NOT NULL DEFAULT 0,
  `plano` varchar(20) DEFAULT NULL,
  `criado_em` datetime NOT NULL,
  `dados_conferidos` tinyint(1) NOT NULL DEFAULT 0,
  `filiacao_concluida` tinyint(1) NOT NULL DEFAULT 0,
  `contrato_gerado` tinyint(1) NOT NULL DEFAULT 0,
  `data_conferencia` datetime DEFAULT NULL,
  `data_geracao_contrato` datetime DEFAULT NULL,
  `contrato_social_arquivo` varchar(255) DEFAULT NULL,
  `documento_identificacao_arquivo` varchar(255) DEFAULT NULL,
  `val_vinculo_supera` int(11) DEFAULT NULL COMMENT '1=OK, 0=Pendente, 2=Irregular (Vínculo com SUPERA Parque)',
  `val_cnpj` int(11) DEFAULT NULL COMMENT '1=OK, 0=Pendente, 2=Irregular (Validação de CNPJ)',
  `val_area_saude` int(11) DEFAULT NULL COMMENT '1=OK, 0=Pendente, 2=Irregular (Enquadramento em Área da Saúde)',
  `motivo_rejeicao` text DEFAULT NULL COMMENT 'Motivo caso alguma validação seja Não',
  `arquivo_termo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `adesoes`
--

INSERT INTO `adesoes` (`id`, `nome_fantasia`, `sem_cnpj`, `cnpj`, `razao_social`, `cnae_principal`, `cnaes_secundarios`, `endereco`, `numero`, `complemento`, `bairro`, `cidade`, `estado`, `cep`, `rep_nome`, `rep_estado_civil`, `rep_cargo`, `rep_rg`, `rep_cpf`, `rep_celular`, `rep_email`, `adm_nome`, `adm_email`, `adm_celular`, `fin_nome`, `fin_email`, `fin_celular`, `supera_vinculo`, `ativo`, `ct`, `incluido_agenda_grupo`, `plano`, `criado_em`, `dados_conferidos`, `filiacao_concluida`, `contrato_gerado`, `data_conferencia`, `data_geracao_contrato`, `contrato_social_arquivo`, `documento_identificacao_arquivo`, `val_vinculo_supera`, `val_cnpj`, `val_area_saude`, `motivo_rejeicao`, `arquivo_termo`) VALUES
(4, 'Lumar Moveis', 0, '04921503000150', 'LUMAR INDUSTRIA DE MOVEIS HOSPITALARES LTDA', NULL, NULL, 'Rua Angelo Miessa', '286', '276A', 'Tanquinho', 'Ribeirão preto', 'SP', '14075-710', 'Renato Valente da Silva', 'Casado(a)', 'Socio', '44.507.393-7', '359.540.308-80', '(16) 99177-0381', 'renato@lumarhospitalar.com.br', 'Renato Valente da Silva', 'renato@lumarhospitalar.com.br', '(16) 99177-0381', 'Renato Valente da Silva', 'renato@lumarhospitalar.com.br', '(16) 99177-0381', 'nao', 0, 0, 0, '12x_250', '2026-05-13 12:35:41', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'Consulta Já', 0, '40798922000100', NULL, NULL, NULL, 'Raul Peixoto', '433', NULL, 'Centro', 'Ribeirão Preto', 'SP', '14026-220', 'Valdecir Roberto Mermejo', 'Solteiro(a)', 'Ceo', '15.467.455', '090.359.738-10', '(16) 98115-4872', 'valdecir.mermejo@consultaja.com', 'Valdecir Roberto Mermejo', 'valdecir.mermejo@consultaja.com', '(16) 98115-4872', 'Valdecir Roberto Mermejo', 'valdecir.mermejo@consultaja.com', '(16) 98115-4872', 'sim', 0, 0, 0, NULL, '2026-05-13 12:39:02', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'ÓBVIO Laboratório', 0, '57485911000173', 'OBVIO LABORATORIO LTDA', NULL, NULL, 'Av. Drª. Nadir Águiar', '1805', 'Sala 109 - Prédio 2', 'Jardim Dr. Paulo Gomes Romeo', 'RIBEIRÃO PRETO', 'SP', '14056-680', 'Fernando Mandia Grossi', 'Casado(a)', 'Sócio Gestor de Negócio e Inovação', '18.064.988', '085.915.798-95', '(16) 99227-0022', 'obviolaboratorio@gmail.com', 'Fernando Mandia Grossi', 'obviolaboratorio@gmail.com', '(16) 99227-0022', 'Fernando Mandia Grossi', 'obviolaboratorio@gmail.com', '(16) 99227-0022', 'sim', 0, 0, 0, NULL, '2026-05-13 14:42:35', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'Nanosens Ltda', 0, '25407581000101', 'NANOSENS LTDA.', NULL, NULL, 'Avenida Doutora Nadir Aguiar', '1805', 'predio 1 sala 12', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056-680', 'João Francisco Pelegrino dos Reis', 'Casado(a)', 'Sócio-administrador', '44.896.757-1', '359.401.288-31', '(16) 99799-3332', 'joao.reis@nanosens.com.br', 'João Francisco Pelegrino dos Reis', 'joao.reis@nanosens.com.br', '(16) 99799-3332', 'João Francisco Pelegrino dos Reis', 'joao.reis@nanosens.com.br', '(16) 99799-3332', 'sim', 0, 0, 0, NULL, '2026-05-13 15:28:50', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'Diasci Diagnostico Cientifico e Solucoes Tecnologicas Avancadas LTDA', 0, '48346156000155', NULL, NULL, NULL, 'Avenida Doutora Nadir Aguiar, 1805', '1805', 'Bloco 02 sala 203', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056-680', 'Cristiano Ceron Jayme', 'Solteiro(a)', 'Socio e pesquisador', '47.410.229-4', '355.463.238-41', '(16) 98115-6641', 'cristiano@diasci.com', 'Cristiano Ceron Jayme', 'cristiano@diasci.com', '(16) 98115-6641', 'Cristiano Ceron Jayme', 'cristiano@diasci.com', '(16) 98115-6641', 'sim', 0, 0, 0, NULL, '2026-05-13 15:31:53', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'Lychnoflora', 0, '09393664000132', NULL, NULL, NULL, 'Avenida Virgílio Soeira', '2450', NULL, 'Supera Parque', 'Ribeirão Preto', 'SP', '14057-526', 'Elaine Aparecida da Cunha', 'Casado(a)', 'Diretora', '22.316.161-5', '162.181.418-10', '(16) 99218-3017', 'elaine@lychnoflora.com.br', 'Elaine Aparecida da Cunha', 'elaine@lychnoflora.com.br', '(16) 99218-3017', 'Elaine Aparecida da Cunha', 'elaine@lychnoflora.com.br', '(16) 99218-3017', 'sim', 0, 0, 0, NULL, '2026-05-13 16:25:22', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'EG Mont - Corpworking', 0, '04682391000122', NULL, NULL, NULL, 'RUA CERQUEIRA CÉSAR', '1625', NULL, 'JARDIM SUMARÉ', 'RIBEIRÃO PRETO', 'SP', '14025-120', 'EDUARDO GOUVEIA MONTEIRO', 'Casado(a)', 'Sócio-Administrador', '11.966.698-4', '075.551.378-95', '(16) 99961-2003', 'eduardo@egmont.com.br', 'EDUARDO GOUVEIA MONTEIRO', 'eduardo@egmont.com.br', '(16) 99961-2003', 'EDUARDO GOUVEIA MONTEIRO', 'eduardo@egmont.com.br', '(16) 99961-2003', 'sim', 0, 0, 0, NULL, '2026-05-13 16:43:43', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'IA SENSE', 0, '43168221000186', 'MORAES E DE GROOTE CENTRO DE INTELIGENCIA ARTIFICIAL E VISAO COMPUTACIONAL LTDA', NULL, NULL, 'Centro Empresarial Zanini - Av. Marginal João Olézio Marques', '3563', 'Sala 501', 'Chácaras Recreio Planalto', 'Sertãozinho', 'SP', '14176-003', 'Eder Aparecido de Paula', 'Casado(a)', 'Diretor Executivo', '26.833.893-0', '281.511.698-77', '(16) 98804-5520', 'eder.paula@iasense.com.br', 'Vanessa Cristina Pardinho Rosseti', 'vanessa.rosseti@iasense.com.br', '(16) 99702-6280', 'Vanessa Cristina Pardinho Rosseti', 'vanessa.rosseti@iasense.com.br', '(16) 99702-6280', 'sim', 0, 0, 0, NULL, '2026-05-13 17:15:49', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'Lola Vet Health', 0, '65223518000130', NULL, NULL, NULL, 'Rua Maria Spagnol Gabaldo', '1700', 'apto 303', 'quinta da primavera', 'Ribeirão Preto', 'SP', '14022-100', 'Bruno Ferreira Ervilha', 'Casado(a)', 'Sócio / CEO', '12.208.008', '081.965.346-20', '(16) 99610-4994', 'bruno@bfervilha.com.br', 'Bruno Ferreira Ervilha', 'bruno@bfervilha.com.br', '(16) 99610-4994', 'Bruno Ferreira Ervilha', 'bruno@bfervilha.com.br', '(16) 99610-4994', 'sim', 0, 0, 0, NULL, '2026-05-14 12:59:58', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(13, 'EVOTECH IMP E EXP DE EQUIPAMENTOS MED', 0, '34623259000100', NULL, NULL, NULL, 'RUA VEREADOR MIGUEL CURY', '22', 'GALPAO 08', 'DISTRITO INDUSTRIAL', 'CRAVINHOS', 'SP', '14140-000', 'CARLOS HENRIQUE BANHOS', 'Casado(a)', 'DIRETOR, SOCIO ADMINISTRADOR', '15.979.106', '087.260.888-35', '(16) 98250-2108', 'cbanhos@grupoevotech.com.br', 'CARLOS HENRIQUE BANHOS', 'cbanhos@grupoevotech.com.br', '(16) 98250-2108', 'JULIANA DE OLIVEIRA BORGO GIROTTO', 'financeiro@grupoevotech.com.br', '(16) 99298-5457', 'nao', 0, 0, 0, '12x_250', '2026-05-14 18:17:30', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(14, 'YOSEN', 0, '29456226000183', 'YOSEN INDUSTRIA E COMERCIO DE PRODUTOS PARA SAUDE LTDA', NULL, NULL, 'Av. dra. Nadir Aguiar', '1805', NULL, 'Jamil Paulo Gomes Romeo', 'Ribeirao Preto', 'SP', '14026-680', 'Gustavo Cadurim', 'Casado(a)', 'CEO', '24.556.357-x', '282.008.278-52', '(16) 98167-1833', 'gustavo@yosen.com.br', 'Gustavo Cadurim', 'gustavo@yosen.com.br', '(16) 98167-1833', 'Gustavo Cadurim', 'gustavo@yosen.com.br', '(16) 98167-1833', 'sim', 0, 0, 0, NULL, '2026-05-18 14:01:24', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(15, 'DOUTOR FISIOLOGIA CRIACAO, COMUNICACAO E DIVULGACAO DE CONTEÚDO CIENTÍFICO ESPECIALIZADO LTDA', 0, '39147856000120', NULL, NULL, NULL, 'Avenida Doutora Nadir Aguiar', '1805', 'sala 211, predio 2', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056-680', 'Isabelle Rodrigues dos Santos', 'Casado(a)', 'Sócia e Diretora de Operações', '48.716.857-4', '410.591.578-96', '(16) 98137-9365', 'isabelle.rodrigues@drfisiologia.com.br', 'Isabelle Rodrigues dos Santos', 'isabelle.rodrigues@drfisiologia.com.br', '(16) 98137-9365', 'Isabelle Rodrigues dos Santos', 'isabelle.rodrigues@drfisiologia.com.br', '(16) 98137-9365', 'sim', 0, 0, 0, NULL, '2026-05-27 18:13:15', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(16, 'EditBio Biotecnologia', 0, '56320228000113', 'EDITBIO BIOTECNOLOGIA LTDA', NULL, NULL, 'Av. Dra. Nadir Aguiar', '1805', 'Prédio 2, sala 212', 'Jardim Dr. Paulo Romeu Gomes', 'Ribeirão Preto', 'SP', '14056-680', 'Nerry Tatiana Cecilio Sanches Peres', 'Casado(a)', 'Sócio-administrador', '44.164.506-9', '338.646.278-26', '(16) 99168-8467', 'tcecilio@editbio.com.br', 'Nerry Tatiana Cecilio Sanches Peres', 'tcecilio@editbio.com.br', '(16) 99168-8467', 'Nerry Tatiana Cecilio Sanches Peres', 'tcecilio@editbio.com.br', '(16) 99168-8467', 'sim', 0, 0, 0, NULL, '2026-06-08 12:27:42', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(22, 'Desenvolve Tech LTDA', 1, '50620759000145', NULL, NULL, NULL, 'Avenida Presidente Castelo Branco', '2525', 'Sala 161', 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095000', 'Diego Roberto Meloni', 'casado', 'Sócio-Administrador', '33426276', '32917224851', '16981339093', 'administrativo@grupodesenvolve.com.br', 'Diego Roberto Meloni', 'administrativo@grupodesenvolve.com.br', '16981339093', 'Diego Roberto Meloni', 'administrativo@grupodesenvolve.com.br', '16981339093', 'sim', 0, 0, 0, '', '2026-06-24 12:50:34', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(23, 'AMS Tech', 1, '57569611000172', NULL, NULL, NULL, 'Rua Fernão Sales', '768', 'CASA 01 SALA AB', 'Campos Elíseos', 'Ribeirão Preto', 'SP', '14080540', 'Adriano Reis da Silva Junior', 'casado', 'Founder/CTO', '531629004', '48508035802', '16992339717', 'jr.adrianogm@gmail.com', 'Adriano Reis da Silva Junior', 'jr.adrianogm@gmail.com', '16992339717', 'Adriano Reis da Silva Junior', 'jr.adrianogm@gmail.com', '16992339717', 'sim', 0, 1, 0, NULL, '2026-06-24 13:23:49', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(24, 'NEOGENYS Diagnóstico Molecular ', 1, '35716107000115', NULL, NULL, NULL, 'Avenida Doutora Nadir Aguiar', '1805', 'Prédio 2, 1º andar, sala 209 ', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056680', 'Ricardo Bonfim Silva', 'casado', 'Sócio fundador', '623094800', '01202177590', '16982651005', 'ricardo.bonfim@neogenys.com.br', 'Ricardo Bonfim Silva', 'ricardo.bonfim@neogenys.com.br', '16982651005', 'Ricardo Bonfim Silva', 'ricardo.bonfim@neogenys.com.br', '16982651005', 'sim', 0, 0, 0, '', '2026-06-24 13:33:02', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(25, 'STEPS Tecnologia em saúde', 1, '48567089000107', NULL, NULL, NULL, 'Rua João Lacal', '456', 'Casa', 'Jardim Nova Yorque', 'Araçatuba', 'SP', '16018293', 'MATHEUS HENRIQUE MAIOLINI DUCATTI', 'casado', 'Presidente', '38.738.625-7', '44319201884', '18992040194', 'matheus@plataformasteps.com.br', 'MATHEUS HENRIQUE MAIOLINI DUCATTI', 'matheus@plataformasteps.com.br', '18992040194', 'MATHEUS HENRIQUE MAIOLINI DUCATTI', 'matheus@plataformasteps.com.br', '18992040194', 'sim', 0, 0, 0, NULL, '2026-06-24 14:10:40', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, 'DGLab', 1, '23010629000118', NULL, NULL, NULL, 'Avenida Doutora Nadir Aguiar', '1805', 'Salas 310 e 311', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056680', 'Daniel Blasioli Dentillo', 'casado', 'Diretor', '282584067', '27835957884', '16981184766', 'daniel@dglab.com.br', 'Daniel Blasioli Dentillo', 'daniel@dglab.com.br', '16981184766', 'Daniel Blasioli Dentillo', 'daniel@dglab.com.br', '16981184766', 'sim', 0, 0, 0, NULL, '2026-06-24 15:23:57', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(34, 'OrganoSync', 0, '64221382000166', NULL, NULL, NULL, 'Avenida Virgílio Soeira', '2150', 'SALA 04 ANEXO CONTANIER PARK CONJ MODULO 4J', 'SUPERA - Parque de Inovação e Tecnologia de Ribeirão Preto', 'Ribeirão Preto', 'SP', '14057526', 'THAIS MORE MILAN', 'solteiro', 'Sócia gestora e executiva', '470029195', '43075138860', '16992953117', 'thaismmilan@gmail.com', 'THAIS MORE MILAN', 'thaismmilan@gmail.com', '16992953117', 'THAIS MORE MILAN', 'thaismmilan@gmail.com', '16992953117', 'sim', 0, 0, 0, NULL, '2026-06-24 19:38:36', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(35, 'Highlab Engenharia e Consultoria Ltda', 0, '47182104000128', NULL, NULL, NULL, 'Rua Capri', '423', 'Sl 504', 'Pagani', 'Palhoça', 'SC', '88132229', 'Rafael Aquiyama de Oliveira', 'uniao_estavel', 'Fundador e CEO', '460498186', '31028048882', '16992326090', 'rafael@highlab.eng.br', 'Rafael Aquiyama de Oliveira', 'rafael@highlab.eng.br', '16992326090', 'Rafael Aquiyama de Oliveira', 'rafael@highlab.eng.br', '16992326090', 'sim', 0, 0, 0, '', '2026-06-25 01:40:10', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(36, 'Bonilha Advogados', 0, '34304938000117', NULL, NULL, NULL, 'Rua José Bianchi', '555', 'Cj. 1114', 'Nova Ribeirânia', 'Ribeirão Preto', 'SP', '14096730', 'ALEXANDRE GARCIA DE NEGREIROS BONILHA', 'solteiro', 'Sócio Fundador', '486379036', '39827826867', '16993719999', 'a.bonilhaadv@gmail.com', 'ALEXANDRE GARCIA DE NEGREIROS BONILHA', 'a.bonilhaadv@gmail.com', '16993719999', 'ALEXANDRE GARCIA DE NEGREIROS BONILHA', 'a.bonilhaadv@gmail.com', '16993719999', 'sim', 0, 1, 0, NULL, '2026-06-30 12:33:16', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(37, 'DELTRONIX MEDICAL DEVICES', 0, '56014475000191', NULL, NULL, NULL, 'Rua Barão de Cotegipe', '776', NULL, 'Vila Tibério', 'Ribeirão Preto', 'SP', '14050420', 'Carlos Alberto Paulin', 'uniao_estavel', 'CEO', '18200430', '09716337892', '16981936006', 'diretoria@deltronix.com.br', 'Carlos Alberto Paulin', 'diretoria@deltronix.com.br', '16981936006', 'Carlos Alberto Paulin', 'diretoria@deltronix.com.br', '16981936006', 'sim', 0, 1, 0, NULL, '2026-07-02 17:45:46', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(38, 'ByMyCell', 0, '40439752000178', NULL, NULL, NULL, 'Rua Martinico Prado', '555', 'Piso Térreo', 'Vila Tibério', 'Ribeirão Preto', 'SP', '14050050', 'Stela Virgilio', 'solteiro', 'Sócia proprietária', '440969293', '35377583833', '16994664643', 'stela@bymycell.com', 'Stela Virgilio', 'stela@bymycell.com', '16994664643', 'Stela Virgilio', 'stela@bymycell.com', '16994664643', 'sim', 0, 1, 0, NULL, '2026-07-06 18:04:19', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(39, 'Licitato', 0, '66637564000148', 'LICITATO IA LTDA', NULL, NULL, 'Avenida Bandeirantes', '3900', '', 'Vila Monte Alegre', 'Ribeirão Preto', 'SP', '14049900', 'Filipe Lourenção Simonetti', 'solteiro', 'Product Manager', '440873940', '41498725899', '16997543160', 'filipe.l.simonetti@gmail.com', 'Filipe Lourenção Simonetti', 'filipe.l.simonetti@gmail.com', '16997543160', 'Filipe Lourenção Simonetti', 'filipe.l.simonetti@gmail.com', '16997543160', 'sim', 0, 0, 0, '', '2026-07-06 21:07:38', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(40, 'Serx.app', 0, '53969699000169', NULL, NULL, NULL, 'Avenida Doutora Nadir Aguiar', '1805', 'SALA 01', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056680', 'FLAVIO BARBOSA', 'casado', 'CEO', '347702065', '80867391120', '16981863781', 'flavio2020@gmail.com', 'FLAVIO BARBOSA', 'flavio2020@gmail.com', '16981863781', 'FLAVIO BARBOSA', 'flavio2020@gmail.com', '16981863781', 'sim', 0, 0, 0, '', '2026-07-06 21:21:44', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(41, 'teste NOVOALTERADO', 0, '54035688000174', NULL, NULL, NULL, 'Rua Jordão Fávero', '4545', NULL, 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', 'teste', 'solteiro', 'teste', '34234', '24708351860', '11111111111', 'fred@engataevai.com.br', 'teste', 'fred@engataevai.com.br', '11111111111', 'teste', 'fred@engataevai.com.br', '11111111111', 'nao', 0, 1, 0, NULL, '2026-07-08 13:59:23', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(42, 'teste222', 1, NULL, NULL, NULL, NULL, 'Rua Jordão Fávero', '111', NULL, 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', 'testão', 'casado', 'representante legal', '234234', '24708351860', '11111111111', 'fredfilho.consultoria@gmail.com', 'testão', 'fredfilho.consultoria@gmail.com', '11111111111', 'testão', 'fredfilho.consultoria@gmail.com', '11111111111', 'sim', 0, 1, 0, NULL, '2026-07-08 14:05:29', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(43, 'teste com inclusao resultado zero', 1, NULL, NULL, NULL, NULL, 'Rua Jordão Fáveroasdf', '234234', '234234', 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', '234234', 'casado', '234234', '234234234', '24708351860', '13123123123', 'fredfilhopva@gmail.com', '234234', 'fredfilhopva@gmail.com', '13123123123', '234234', 'fredfilhopva@gmail.com', '13123123123', 'sim', 0, 0, 0, '', '2026-07-10 17:49:42', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(44, 'teste ver se bota zero', 1, NULL, NULL, NULL, NULL, 'Rua Jordão Fávero', '5454', NULL, 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', 'hehehe', 'solteiro', 'asdfasdf', '234234234', '24708351860', '33333333333', 'fredfilhopva@gmail.com', 'hehehe', 'fredfilhopva@gmail.com', '33333333333', 'hehehe', 'fredfilhopva@gmail.com', '33333333333', 'nao', 0, 0, 0, '2x_1350', '2026-07-10 18:12:26', 0, 0, 0, NULL, NULL, 'contrato_6a51360a513df.pdf', 'doc_rep_6a51360a517b1.pdf', NULL, NULL, NULL, NULL, NULL),
(45, 'Teste Empresa Novo Formato', 0, '54035688000174', 'CASA DE SAUDE DR TAVES LTDA', NULL, NULL, 'Rua Jordão Fávero', '1111', '11', 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', 'Rep Legal Teste', 'divorciado', 'teste carg', '11111', '24708351860', '11111111111', 'fredfilho.consultoria@gmail.com', 'Rep Legal Teste', 'fredfilho.consultoria@gmail.com', '11111111111', 'Rep Legal Teste', 'fredfilho.consultoria@gmail.com', '11111111111', 'nao', 1, 1, 1, '2x_1350', '2026-07-15 01:10:38', 1, 1, 0, '2026-08-04 15:41:36', NULL, 'contrato_6a56de0e0885e.pdf', 'doc_rep_6a56de0e08d7b.pdf', NULL, 1, NULL, '', NULL),
(46, 'Empresa vinculada ao supera', 1, NULL, NULL, NULL, NULL, 'Rua Jordão Fávero', '1111', '111', 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', 'Pessoa Vinculada Supera', 'divorciado', 'teste', '1111', '24708351860', '11111111111', 'fredfilhopva@gmail.com', 'Pessoa Vinculada Supera', 'fredfilhopva@gmail.com', '11111111111', 'Pessoa Vinculada Supera', 'fredfilhopva@gmail.com', '11111111111', 'sim', 0, 0, 0, NULL, '2026-07-15 01:30:47', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(47, 'Empresa Não Vinculada', 1, NULL, NULL, NULL, NULL, 'Rua Jordão Fávero', '1111', '', 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', 'Pessoa Não Vinculada', 'viuvo', 'asdfasdf', '212121', '24708351860', '11111111111', 'fredfilhopva@gmail.com', 'Pessoa Não Vinculada', 'fredfilhopva@gmail.com', '11111111111', 'Pessoa Não Vinculada', 'fredfilhopva@gmail.com', '11111111111', 'nao', 0, 0, 0, '2x_1350', '2026-07-15 01:32:54', 0, 0, 0, NULL, NULL, 'contrato_6a56e34666235.pdf', 'doc_rep_6a56e34666c6d.pdf', NULL, NULL, NULL, NULL, NULL),
(48, 'In situ Terapia Celular', 0, '23060520000195', NULL, NULL, NULL, 'Avenida Doutora Nadir Aguiar', '1805', 'Prédio 2 sala 313', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056680', 'Carolina Caliari Oliveira', 'casado', 'CEO', '322895595', '28589965805', '16988322540', 'carolina@insitu.com.br', 'Carolina Caliari Oliveira', 'carolina@insitu.com.br', '16988322540', 'Carolina Caliari Oliveira', 'carolina@insitu.com.br', '16988322540', 'sim', 0, 1, 0, NULL, '2026-07-20 21:38:12', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(49, 'Zutti', 0, '22981841000160', NULL, NULL, NULL, 'Avenida Doutora Nadir Aguiar', '1805', 'Prédio 1 sala 315', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056680', 'Murilo Dotti Garcia', 'casado', 'CEO', '34395421-7', '40502474882', '16997462010', 'comercial@zutticosmeticos.com', 'Murilo Dotti Garcia', 'comercial@zutticosmeticos.com', '16997462010', 'Murilo Dotti Garcia', 'comercial@zutticosmeticos.com', '16997462010', 'sim', 0, 0, 0, '', '2026-07-23 11:59:11', 0, 0, 0, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL),
(50, 'Samtec', 0, '04459117000199', NULL, NULL, NULL, 'Rua General Augusto Soares dos Santos', '465', 'Portaria 1', 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095240', 'Andre F Ignacio', 'casado', 'CEO', '282504552', '22142104827', '16981371094', 'andre@samtec.com.br', 'Andre F Ignacio', 'andre@samtec.com.br', '16981371094', 'Renata Souza', 'dfinanceiro@samtec.com.br', '16981920241', 'nao', 0, 0, 0, '1x_2640', '2026-07-23 19:56:05', 0, 0, 0, NULL, NULL, 'contrato_6a6271d509afe.pdf', 'doc_rep_6a6271d50a95d.pdf', NULL, NULL, NULL, NULL, NULL),
(51, 'Teste de Empresa Sem Vínculo', 0, '54035688000174', 'CASA DE SAUDE DR TAVES LTDA', '8610101 - Atividades de atendimento hospitalar, exceto pronto-socorro e unidades para atendimento a urgências', NULL, 'Rua Jordão Fávero', '555', '62', 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', 'Teste Rep Legal', 'divorciado', 'teste garrara', '2222222', '24708351860', '11111111111', 'fred@engataevai.com.br', 'Zezo Adm', 'teste@teste.com', '22222222222', 'Mirso Financeiro', 'teste@teste.com', '11111111121', 'nao', 0, 1, 0, '12x_250', '2026-07-28 15:44:07', 1, 0, 0, '2026-08-04 15:48:03', NULL, 'contrato_6a68f8779551d.pdf', 'doc_rep_6a68f87795a69.pdf', NULL, 1, NULL, '', NULL),
(52, 'teste novo', 0, '00394460005887', NULL, NULL, NULL, 'Rua Jordão Fávero', '34', '34', 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', 'testetestes', 'divorciado', 'testes', '321321321', '24708351860', '11111111111', 'teste@g.com', 'testetestes', 'teste@g.com', '11111111111', 'testetestes', 'teste@g.com', '11111111111', 'sim', 0, 0, 0, '', '2026-08-05 14:51:02', 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, NULL),
(53, 'testsetseaset', 0, '00394460005887', NULL, NULL, NULL, 'Rua Jordão Fávero', '34234', '', 'Parque Industrial Lagoinha', 'Ribeirão Preto', 'SP', '14095060', 'asfasdfasdf', 'casado', 'asdfasdf', '123123', '24708351860', '11111111111', 'fredfilhopva@gmail.com', 'asfasdfasdf', 'fredfilhopva@gmail.com', '11111111111', 'asfasdfasdf', 'fredfilhopva@gmail.com', '11111111111', 'sim', 0, 0, 0, '', '2026-08-05 14:51:54', 0, 0, 0, NULL, NULL, NULL, NULL, 1, 0, 1, NULL, 'Termo_testsetseaset_20260914_134124.pdf'),
(54, 'empresa fora supera teste', 0, '45160729000163', 'rENGATA E VAI ENSINO EM ESTRATEGIA LTDA', '8599699 - Outras atividades de ensino não especificadas anteriormente', '6311900 - Tratamento de dados, provedores de serviços de aplicação e serviços de hospedagem na internet\r\n8219999 - Preparação de documentos e serviços especializados de apoio administrativo não especificados anteriormente\r\n8230001 - Serviços de organização de feiras, congressos, exposições e festas\r\n8599603 - Treinamento em informática\r\n9001999 - Artes cênicas, espetáculos e atividades complementares não especificadas anteriormente', 'Rua Anadir Sampaio Lico', '65465', NULL, 'Jardim José Sampaio Júnior', 'Ribeirão Preto', 'SP', '14065090', 'fasfasdfsdf', 'casado', 'asdfsadf', '321321', '24708351860', '11111111111', 'fredfilhopva@gmail.com', 'fasfasdfsdf', 'fredfilhopva@gmail.com', '11111111111', 'fasfasdfsdf', 'fredfilhopva@gmail.com', '11111111111', 'nao', 1, 1, 1, '2x_1350', '2026-08-05 14:53:54', 1, 0, 0, '2026-09-14 13:39:49', NULL, 'contrato_6a7378b23fba2.pdf', 'doc_rep_6a7378b23fd8b.pdf', 0, 1, 0, '', NULL),
(55, 'Allevare Health', 1, NULL, NULL, NULL, NULL, 'Avenida Doutora Nadir Aguiar', '1805', '', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056680', 'Josue de Deus Gusmão Junior', 'solteiro', 'CEO/Founder', '691684401', '05089243166', '11989389770', 'josuegusmao19@gmail.com', 'Josue de Deus Gusmão Junior', 'josuegusmao19@gmail.com', '11989389770', 'Josue de Deus Gusmão Junior', 'josuegusmao19@gmail.com', '11989389770', 'sim', 0, 0, 0, '', '2026-08-20 16:47:29', 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, NULL),
(56, 'Stem Vision', 1, NULL, NULL, NULL, NULL, 'Avenida Emílio Trevisan', '550', 'Apto 52 B', 'Bom Jardim', 'São José do Rio Preto', 'SP', '15084067', 'Tania Martin Guilherme', 'casado', 'Sócia da startup', '13216236-2', '16973415865', '17988287378', 'taniamartinguilherme@gmail.com', 'Tania Martin Guilherme', 'taniamartinguilherme@gmail.com', '17988287378', 'Tania Martin Guilherme', 'taniamartinguilherme@gmail.com', '17988287378', 'sim', 0, 0, 0, '', '2026-08-21 14:46:34', 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, NULL),
(57, 'VesCell', 0, '65864007000105', NULL, NULL, NULL, 'Avenida Doutora Nadir Aguiar', '1805', '', 'Jardim Doutor Paulo Gomes Romeo', 'Ribeirão Preto', 'SP', '14056680', 'Waldir César Ferreira de Oliveira', 'casado', 'Sócio fundador', '44431767-3', '42630377822', '16993786547', 'oliveiraswaldir@gmail.com', 'Waldir César Ferreira de Oliveira', 'oliveiraswaldir@gmail.com', '16993786547', 'Waldir César Ferreira de Oliveira', 'oliveiraswaldir@gmail.com', '16993786547', 'sim', 0, 0, 0, '', '2026-08-21 14:47:21', 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, NULL),
(58, 'Fetal 3D', 0, '59765069000159', NULL, NULL, NULL, 'Rua João Gomes Frossard', '315', '', 'Nova Aliança', 'Ribeirão Preto', 'SP', '14026586', 'Javier Lecca Espinoza', 'solteiro', 'CEO', 'G270178', '23880208832', '16997784698', 'javierlecca19kindle@gmail.com', 'Javier Lecca Espinoza', 'javierlecca19kindle@gmail.com', '16997784698', 'Javier Lecca Espinoza', 'javierlecca19kindle@gmail.com', '16997784698', 'sim', 0, 0, 0, '', '2026-08-28 09:47:03', 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, NULL),
(59, 'Alma Tropical', 0, '43371206000130', NULL, NULL, NULL, 'Rua Antonio Martins de Barros', '83', '', 'Santa Cruz', 'Batatais', 'SP', '14305176', 'Tatiane Piazza Martins da Silva', 'casado', 'CEO', '46917267-8', '45402010854', '16991959995', 'atendimento@almatropical.com.br', 'Tatiane Piazza Martins da Silva', 'atendimento@almatropical.com.br', '16991959995', 'Tatiane Piazza Martins da Silva', 'atendimento@almatropical.com.br', '16991959995', 'sim', 0, 0, 0, '', '2026-08-29 09:43:31', 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, NULL),
(60, 'GIGANTE PRODUTOS MEDICOS', 0, '62413869000115', NULL, NULL, NULL, 'Rua Martins Pena', '93', '', 'Campos Elíseos', 'Ribeirão Preto', 'SP', '14080620', 'ERICA VERNILE PEREIRA VEZONO', 'casado', 'DIRETORA FINANCEIRA', '18294531 SSP SP', '13877158870', '16992094030', 'erica@gigante.com.br', 'ERICA VERNILE PEREIRA VEZONO', 'erica@gigante.com.br', '16992094030', 'ERICA VERNILE PEREIRA VEZONO', 'erica@gigante.com.br', '16992094030', 'nao', 0, 0, 0, '12x_250', '2026-09-09 16:14:38', 0, 0, 0, NULL, NULL, 'contrato_6aa1b01e5ccdb.pdf', 'doc_rep_6aa1b01e5dd71.pdf', 0, 0, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `ct_servicos`
--

CREATE TABLE `ct_servicos` (
  `id` int(10) UNSIGNED NOT NULL,
  `empresa_id` int(10) UNSIGNED NOT NULL,
  `tipo_servico_id` int(10) UNSIGNED NOT NULL,
  `data_servico` date NOT NULL,
  `descricao` text DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `numero_documento` varchar(80) DEFAULT NULL,
  `valor_tabela` decimal(12,2) NOT NULL,
  `percentual_desconto` decimal(5,2) NOT NULL DEFAULT 10.00,
  `valor_desconto` decimal(12,2) NOT NULL,
  `valor_cobrado` decimal(12,2) NOT NULL,
  `status` char(1) NOT NULL DEFAULT 'A',
  `registrado_por` int(10) UNSIGNED NOT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` datetime DEFAULT NULL,
  `cancelado_em` datetime DEFAULT NULL,
  `cancelado_por` int(10) UNSIGNED DEFAULT NULL,
  `motivo_cancelamento` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `ct_servicos`
--

INSERT INTO `ct_servicos` (`id`, `empresa_id`, `tipo_servico_id`, `data_servico`, `descricao`, `observacoes`, `numero_documento`, `valor_tabela`, `percentual_desconto`, `valor_desconto`, `valor_cobrado`, `status`, `registrado_por`, `criado_em`, `atualizado_em`, `cancelado_em`, `cancelado_por`, `motivo_cancelamento`) VALUES
(1, 10, 2, '2026-07-23', 'fsdfasdfasdf', NULL, NULL, 100000.00, 10.00, 10000.00, 90000.00, 'A', 1, '2026-07-23 14:03:27', NULL, NULL, NULL, NULL),
(2, 36, 1, '2026-07-24', 'asdasdf', NULL, NULL, 1000.00, 10.00, 100.00, 900.00, 'A', 1, '2026-07-25 00:50:12', NULL, NULL, NULL, NULL),
(3, 36, 2, '2026-07-27', 'teste', NULL, NULL, 100000.00, 10.00, 99050.00, 950.00, 'A', 1, '2026-07-27 00:47:26', NULL, NULL, NULL, NULL),
(4, 45, 2, '2026-08-05', 'asasdf', NULL, NULL, 10000.00, 10.00, 5000.00, 5000.00, 'C', 1, '2026-08-05 14:49:11', '2026-08-05 14:49:31', '2026-08-05 14:49:31', 1, 'eu quis');

-- --------------------------------------------------------

--
-- Estrutura para tabela `ct_servicos_historico`
--

CREATE TABLE `ct_servicos_historico` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `servico_id` int(10) UNSIGNED NOT NULL,
  `empresa_id` int(10) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `acao` varchar(30) NOT NULL,
  `descricao_acao` text DEFAULT NULL,
  `dados_anteriores` longtext DEFAULT NULL,
  `dados_novos` longtext DEFAULT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `ct_servicos_historico`
--

INSERT INTO `ct_servicos_historico` (`id`, `servico_id`, `empresa_id`, `usuario_id`, `acao`, `descricao_acao`, `dados_anteriores`, `dados_novos`, `criado_em`) VALUES
(1, 1, 10, 1, 'criacao', 'Serviço criado', NULL, '{\"empresa_id\":10,\"tipo_servico_id\":2,\"tipo_servico\":\"Ensaios Acreditados\",\"data_servico\":\"2026-07-23\",\"descricao\":\"fsdfasdfasdf\",\"valor_tabela\":100000,\"valor_cobrado\":90000,\"valor_desconto\":10000,\"status\":\"A\"}', '2026-07-23 14:03:27'),
(2, 2, 36, 1, 'criacao', 'Serviço criado', NULL, '{\"empresa_id\":36,\"tipo_servico_id\":1,\"tipo_servico\":\"Calibrações\",\"data_servico\":\"2026-07-24\",\"descricao\":\"asdasdf\",\"valor_tabela\":1000,\"valor_cobrado\":900,\"valor_desconto\":100,\"status\":\"A\"}', '2026-07-25 00:50:12'),
(3, 3, 36, 1, 'criacao', 'Serviço criado', NULL, '{\"empresa_id\":36,\"tipo_servico_id\":2,\"tipo_servico\":\"Ensaios Acreditados\",\"data_servico\":\"2026-07-27\",\"descricao\":\"teste\",\"valor_tabela\":100000,\"valor_cobrado\":950,\"valor_desconto\":99050,\"status\":\"A\"}', '2026-07-27 00:47:26'),
(4, 4, 45, 1, 'criacao', 'Serviço criado', NULL, '{\"empresa_id\":45,\"tipo_servico_id\":2,\"tipo_servico\":\"Ensaios Acreditados\",\"data_servico\":\"2026-08-05\",\"descricao\":\"asasdf\",\"valor_tabela\":10000,\"valor_cobrado\":5000,\"valor_desconto\":5000,\"status\":\"A\"}', '2026-08-05 14:49:11'),
(5, 4, 45, 1, 'cancelamento', 'Serviço cancelado: eu quis', '{\"id\":4,\"empresa_id\":45,\"tipo_servico_id\":2,\"data_servico\":\"2026-08-05\",\"descricao\":\"asasdf\",\"observacoes\":null,\"numero_documento\":null,\"valor_tabela\":\"10000.00\",\"percentual_desconto\":\"10.00\",\"valor_desconto\":\"5000.00\",\"valor_cobrado\":\"5000.00\",\"status\":\"A\",\"registrado_por\":1,\"criado_em\":\"2026-08-05 14:49:11\",\"atualizado_em\":null,\"cancelado_em\":null,\"cancelado_por\":null,\"motivo_cancelamento\":null,\"nome_fantasia\":\"Teste Empresa Novo Formato\",\"tipo_nome\":\"Ensaios Acreditados\"}', '{\"status\":\"C\",\"motivo_cancelamento\":\"eu quis\",\"cancelado_por\":1}', '2026-08-05 14:49:31');

-- --------------------------------------------------------

--
-- Estrutura para tabela `ct_tipos_servico`
--

CREATE TABLE `ct_tipos_servico` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(120) NOT NULL,
  `descricao` text DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `ordem` int(11) NOT NULL DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `ct_tipos_servico`
--

INSERT INTO `ct_tipos_servico` (`id`, `nome`, `descricao`, `observacoes`, `ativo`, `ordem`, `criado_em`, `atualizado_em`) VALUES
(1, 'Calibrações', NULL, NULL, 1, 1, '2026-07-13 14:38:16', NULL),
(2, 'Ensaios Acreditados', NULL, NULL, 1, 2, '2026-07-13 14:38:16', NULL),
(3, 'Outros', NULL, NULL, 1, 999, '2026-07-13 14:38:16', NULL);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `adesoes`
--
ALTER TABLE `adesoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_adesoes_ct` (`ct`);

--
-- Índices de tabela `ct_servicos`
--
ALTER TABLE `ct_servicos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_empresa` (`empresa_id`),
  ADD KEY `idx_tipo` (`tipo_servico_id`),
  ADD KEY `idx_data` (`data_servico`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_usuario` (`registrado_por`);

--
-- Índices de tabela `ct_servicos_historico`
--
ALTER TABLE `ct_servicos_historico`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_servico` (`servico_id`),
  ADD KEY `idx_empresa` (`empresa_id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_data` (`criado_em`);

--
-- Índices de tabela `ct_tipos_servico`
--
ALTER TABLE `ct_tipos_servico`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_nome` (`nome`),
  ADD KEY `idx_ativo` (`ativo`),
  ADD KEY `idx_ordem` (`ordem`),
  ADD KEY `idx_nome` (`nome`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `adesoes`
--
ALTER TABLE `adesoes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT de tabela `ct_servicos`
--
ALTER TABLE `ct_servicos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `ct_servicos_historico`
--
ALTER TABLE `ct_servicos_historico`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `ct_tipos_servico`
--
ALTER TABLE `ct_tipos_servico`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
