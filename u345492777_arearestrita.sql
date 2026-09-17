-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 17/09/2026 às 18:25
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
-- Banco de dados: `u345492777_arearestrita`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `auth_auditoria`
--

CREATE TABLE `auth_auditoria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED DEFAULT NULL,
  `acao` varchar(100) NOT NULL,
  `modulo` varchar(50) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `dados_antigos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_antigos`)),
  `dados_novos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_novos`)),
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `criado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `auth_auditoria`
--

INSERT INTO `auth_auditoria` (`id`, `usuario_id`, `acao`, `modulo`, `descricao`, `dados_antigos`, `dados_novos`, `ip`, `user_agent`, `criado_em`) VALUES
(1, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 17:38:25'),
(2, 1, 'acesso_modulo', 'conferencia', 'Acessou módulo Conferência', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 17:41:34'),
(3, 1, 'acesso_modulo', 'conferencia', 'Acessou módulo Conferência', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 17:41:53'),
(4, 1, 'acesso_modulo', 'conferencia', 'Acessou módulo Conferência', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:01:46'),
(5, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:02:00'),
(6, 1, 'acesso_modulo', 'conferencia', 'Acessou módulo Conferência', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:13:30'),
(7, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:35:35'),
(8, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:35:44'),
(9, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:35:45'),
(10, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:35:53'),
(11, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #11', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:35:58'),
(12, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 0 para adesão #11', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:36:10'),
(13, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #11', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:36:11'),
(14, 1, 'irregularidade_conferencia', 'conferencia_supera', 'Comunicou irregularidade para adesão #11: teste', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:36:17'),
(15, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:36:19'),
(16, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:38:21'),
(17, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #11', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:40:56'),
(18, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:41:40'),
(19, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:42:29'),
(20, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 0 para adesão #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:42:32'),
(21, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:42:32'),
(22, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:42:34'),
(23, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:42:38'),
(24, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:43:04'),
(25, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #5', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:43:06'),
(26, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #5', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:43:08'),
(27, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #5', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:43:08'),
(28, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #5', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:44:16'),
(29, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #5', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:44:16'),
(30, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #5', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:44:19'),
(31, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #5', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:44:19'),
(32, 1, 'confirmacao_conferencia', 'conferencia_supera', 'Confirmou e enviou termo para adesão #5', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:44:26'),
(33, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 18:44:28'),
(34, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:06:52'),
(35, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:02'),
(36, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 0 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:05'),
(37, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:05'),
(38, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 0 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:10'),
(39, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:10'),
(40, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:13'),
(41, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 0 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:15'),
(42, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:15'),
(43, 1, 'irregularidade_conferencia', 'conferencia_supera', 'Comunicou irregularidade para adesão #42: teste', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:32'),
(44, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:34'),
(45, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:07:56'),
(46, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:09:18'),
(47, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 0 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:09:22'),
(48, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:09:22'),
(49, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 0 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:10:41'),
(50, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:10:41'),
(51, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:10:43'),
(52, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:10:45'),
(53, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:10:47'),
(54, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:10:47'),
(55, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:11:31'),
(56, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:11:31'),
(57, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:11:37'),
(58, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:11:37'),
(59, 1, 'confirmacao_conferencia', 'conferencia_supera', 'Confirmou e enviou termo para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:12:54'),
(60, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:12:56'),
(61, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:15:03'),
(62, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:25:42'),
(63, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:25:47'),
(64, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:25:50'),
(65, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:25:50'),
(66, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:25:52'),
(67, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:25:52'),
(68, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 0 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:02'),
(69, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:02'),
(70, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:05'),
(71, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:06'),
(72, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:12'),
(73, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:12'),
(74, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 0 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:13'),
(75, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:14'),
(76, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:17'),
(77, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:17'),
(78, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:19'),
(79, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:19'),
(80, 1, 'revisao_conferencia', 'conferencia_supera', 'Revisou todas as validações para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:22'),
(81, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:22'),
(82, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:27'),
(83, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:27'),
(84, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:29'),
(85, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:29'),
(86, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:31'),
(87, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:31'),
(88, 1, 'confirmacao_conferencia', 'conferencia_supera', 'Confirmou e enviou termo para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:35'),
(89, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:26:36'),
(90, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:06'),
(91, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:09'),
(92, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:10'),
(93, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:17'),
(94, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:20'),
(95, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:20'),
(96, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 0 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:22'),
(97, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:22'),
(98, 1, 'irregularidade_conferencia', 'conferencia_supera', 'Comunicou irregularidade para adesão #42: teste irregularidade 08-07 11h27', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:34'),
(99, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:27:36'),
(100, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:30:13'),
(101, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:30:19'),
(102, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:30:22'),
(103, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:30:24'),
(104, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:30:48'),
(105, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:32:26'),
(106, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:32:31'),
(107, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:32:31'),
(108, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 0 para adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:07'),
(109, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:07'),
(110, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:12'),
(111, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:12'),
(112, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:14'),
(113, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:15'),
(114, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 0 para adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:16'),
(115, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:16'),
(116, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:19'),
(117, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:19'),
(118, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:20'),
(119, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:20'),
(120, 1, 'revisao_conferencia', 'conferencia_supera', 'Revisou todas as validações para adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:30'),
(121, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:30'),
(122, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 0 para adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:32'),
(123, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:36:32'),
(124, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:51:30'),
(125, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:51:37'),
(126, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:52:21'),
(127, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:52:53'),
(128, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:52:56'),
(129, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:55:46'),
(130, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:05'),
(131, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:07'),
(132, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:10'),
(133, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:13'),
(134, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #15', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:24'),
(135, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #15', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:34'),
(136, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #15', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:34'),
(137, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:47'),
(138, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #16', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:50'),
(139, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #16', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:51'),
(140, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #16', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:56:51'),
(141, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:57:02'),
(142, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:57:39'),
(143, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:03:20'),
(144, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:03:23'),
(145, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:03:31'),
(146, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:03:40'),
(147, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:03:44'),
(148, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:03:46'),
(149, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #11', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:03:53'),
(150, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:03:56'),
(151, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #10', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:01'),
(152, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #10', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:19'),
(153, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #10', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:19'),
(154, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:32'),
(155, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #35', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:34'),
(156, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #35', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:36'),
(157, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #35', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:36'),
(158, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #35', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:49'),
(159, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #35', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:49'),
(160, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #35', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:51'),
(161, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #35', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:13:51'),
(162, 1, 'revisao_conferencia', 'conferencia_supera', 'Revisou todas as validações para adesão #35', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:14:25'),
(163, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #35', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:14:25'),
(164, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:14:28'),
(165, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:14:37'),
(166, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:14:42'),
(167, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:14:54'),
(168, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:14:58'),
(169, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:15:04'),
(170, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:15:45'),
(171, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:15:49'),
(172, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:15:49'),
(173, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:15:53'),
(174, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:15:53'),
(175, 1, 'confirmacao_conferencia', 'conferencia_supera', 'Confirmou e enviou termo para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:15:58'),
(176, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:15:59'),
(177, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:16:31'),
(178, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:16:44'),
(179, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:16:45'),
(180, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:17:11'),
(181, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #22', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:17:28'),
(182, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #22', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:17:30'),
(183, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #22', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:17:30'),
(184, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:17:41'),
(185, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #10', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:17:48'),
(186, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:18:03'),
(187, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #34', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:18:06'),
(188, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #34', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:18:07'),
(189, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #34', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:18:07');
INSERT INTO `auth_auditoria` (`id`, `usuario_id`, `acao`, `modulo`, `descricao`, `dados_antigos`, `dados_novos`, `ip`, `user_agent`, `criado_em`) VALUES
(190, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #34', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:18:13'),
(191, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #34', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:18:13'),
(192, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 0 para adesão #34', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:19:05'),
(193, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #34', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:19:05'),
(194, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:22:19'),
(195, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:22:22'),
(196, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 15:22:46'),
(197, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:20'),
(198, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:25'),
(199, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:31'),
(200, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:31'),
(201, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:37'),
(202, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:37'),
(203, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:46'),
(204, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:46'),
(205, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:52'),
(206, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:52'),
(207, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:55'),
(208, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:24:56'),
(209, 1, 'confirmacao_conferencia', 'conferencia_supera', 'Confirmou e enviou termo para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:25:00'),
(210, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:25:02'),
(211, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:26:07'),
(212, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:26:11'),
(213, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:26:11'),
(214, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:26:12'),
(215, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:26:12'),
(216, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:27:38'),
(217, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #12', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:27:38'),
(218, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:29:37'),
(219, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:38:14'),
(220, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #39', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:38:20'),
(221, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #39', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:38:23'),
(222, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #39', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:38:23'),
(223, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #39', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:38:42'),
(224, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #39', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:38:42'),
(225, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 0 para adesão #39', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:38:44'),
(226, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #39', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:38:44'),
(227, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:39:03'),
(228, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:39:06'),
(229, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:39:09'),
(230, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:39:09'),
(231, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 0 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:39:10'),
(232, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:39:10'),
(233, 1, 'irregularidade_conferencia', 'conferencia_supera', 'Comunicou irregularidade para adesão #42: teste irregularidade', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:39:18'),
(234, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:39:20'),
(235, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:42:05'),
(236, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:45:52'),
(237, 1, 'template_criado', 'email_templates', 'Template criado: Inconsistência Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:48:05'),
(238, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 16:55:36'),
(239, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:16:13'),
(240, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:03'),
(241, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:09'),
(242, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:38'),
(243, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:39'),
(244, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #23', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:45'),
(245, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:45'),
(246, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:48'),
(247, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:50'),
(248, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #5', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:53'),
(249, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:53'),
(250, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:54'),
(251, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #16', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:58'),
(252, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:17:58'),
(253, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:18:00'),
(254, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #34', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:18:05'),
(255, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:18:05'),
(256, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:18:06'),
(257, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #10', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:18:10'),
(258, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:18:10'),
(259, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:18:26'),
(260, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:18:38'),
(261, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:18:41'),
(262, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:19:57'),
(263, 1, 'template_desativado', 'email_templates', 'Template desativado: Inconsistência Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:24:15'),
(264, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:29:19'),
(265, 1, 'grupo_criado', 'grupos', 'Novo grupo criado: Conferência SUPERA', NULL, '{\"id\":8,\"nome\":\"Conferência SUPERA\",\"descricao\":\"Usuários que fazem a conferência dos dados das empresas inscritas no Polo que já são do ecossistema SUPERA.\"}', '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:30:37'),
(266, 1, 'template_editado', 'email_templates', 'Template editado: Inconsistência Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:32:30'),
(267, 1, 'template_ativado', 'email_templates', 'Template ativado: Inconsistência Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:32:35'),
(268, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:36:46'),
(269, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:36:50'),
(270, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:39:52'),
(271, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:39:53'),
(272, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:39:55'),
(273, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:39:55'),
(274, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:39:57'),
(275, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:39:58'),
(276, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:39:59'),
(277, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 17:59:18'),
(278, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:00:51'),
(279, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:01:01'),
(280, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:01:05'),
(281, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #29', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:01:11'),
(282, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:01:11'),
(283, 1, 'template_desativado', 'email_templates', 'Template desativado: Inconsistência Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:01:48'),
(284, 1, 'template_editado', 'email_templates', 'Template editado: irregularidade_conferencia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:02:02'),
(285, 1, 'template_editado', 'email_templates', 'Template editado: irregularidade_conferencia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:02:08'),
(286, 1, 'template_editado', 'email_templates', 'Template editado: nova_inscricao_supera', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:02:13'),
(287, 1, 'template_editado', 'email_templates', 'Template editado: nova_inscricao_nao_supera', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:02:19'),
(288, 1, 'template_editado', 'email_templates', 'Template editado: nova_inscricao_supera', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:02:23'),
(289, 1, 'template_editado', 'email_templates', 'Template editado: irregularidade_conferencia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:02:53'),
(290, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:37'),
(291, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:39'),
(292, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:40'),
(293, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:42'),
(294, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:42'),
(295, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:43'),
(296, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:44'),
(297, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:45'),
(298, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:46'),
(299, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:47'),
(300, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:04:48'),
(301, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:07:02'),
(302, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:07:08'),
(303, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:07:12'),
(304, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:07:14'),
(305, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:15:49'),
(306, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:33:13'),
(307, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:33:18'),
(308, 1, 'ct_servico_registrado', 'centro_tecnologia', 'Serviço registrado para EG Mont - Corpworking: teste deteste', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:36:05'),
(309, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:36:53'),
(310, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:36:59'),
(311, 1, 'ct_servico_registrado', 'centro_tecnologia', 'Serviço registrado para EG Mont - Corpworking: testete', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:37:27'),
(312, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:37:29'),
(313, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:38:07'),
(314, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:38:13'),
(315, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:44:37'),
(316, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:44:41'),
(317, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:49:40'),
(318, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:52:10'),
(319, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:52:15'),
(320, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:53:21'),
(321, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:54:50'),
(322, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:54:54'),
(323, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:54:59'),
(324, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #36', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:55:04'),
(325, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:55:04'),
(326, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:55:08'),
(327, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #11', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:55:13'),
(328, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:55:13'),
(329, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:55:20'),
(330, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:56:33'),
(331, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:56:36'),
(332, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:56:40'),
(333, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 18:56:42'),
(334, 1, 'template_editado', 'email_templates', 'Template editado: irregularidade_conferencia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:00:06'),
(335, 1, 'template_editado', 'email_templates', 'Template editado: irregularidade_conferencia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:00:11'),
(336, 1, 'template_editado', 'email_templates', 'Template editado: irregularidade_conferencia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:01:27'),
(337, 1, 'template_editado', 'email_templates', 'Template editado: irregularidade_conferencia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:01:55'),
(338, 1, 'template_editado', 'email_templates', 'Template editado: irregularidade_conferencia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:02:04'),
(339, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:05:57'),
(340, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:03'),
(341, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:06'),
(342, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #24', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:09'),
(343, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #24', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:17'),
(344, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #24', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:17'),
(345, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:23'),
(346, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #6', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:26'),
(347, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #6', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:27'),
(348, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #6', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:27'),
(349, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:39'),
(350, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 19:06:53'),
(351, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:46:07'),
(352, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:46:24'),
(353, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:46:28'),
(354, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:47:11'),
(355, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:47:17'),
(356, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:47:18'),
(357, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:47:19'),
(358, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:50:35'),
(359, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:53:38'),
(360, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:53:40'),
(361, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 16:53:52'),
(362, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:04:51'),
(363, 1, 'template_editado', 'email_templates', 'Template editado: Inconsistência Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:05:09'),
(364, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:08:08'),
(365, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:08:15'),
(366, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:08:18'),
(367, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:08:21'),
(368, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:08:24'),
(369, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:08:29'),
(370, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:08:32'),
(371, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #22', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:08:38'),
(372, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:08:43'),
(373, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #24', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:09:14'),
(374, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:09:21'),
(375, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:10:28'),
(376, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:11:07'),
(377, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:11:09'),
(378, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:14:59');
INSERT INTO `auth_auditoria` (`id`, `usuario_id`, `acao`, `modulo`, `descricao`, `dados_antigos`, `dados_novos`, `ip`, `user_agent`, `criado_em`) VALUES
(379, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:15:21'),
(380, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:15:26'),
(381, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:15:31'),
(382, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:16:29'),
(383, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:17:22'),
(384, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:19:12'),
(385, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:19:16'),
(386, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:19:19'),
(387, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:19:50'),
(388, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:19:56'),
(389, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:19:58'),
(390, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:19:59'),
(391, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:20:01'),
(392, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #14', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:20:08'),
(393, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:20:14'),
(394, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #7', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:20:17'),
(395, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:21:05'),
(396, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #39', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:23:12'),
(397, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:23:32'),
(398, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:23:36'),
(399, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:23:39'),
(400, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:24:19'),
(401, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:24:49'),
(402, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #39', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:25:26'),
(403, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:28:15'),
(404, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:28:19'),
(405, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:28:27'),
(406, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:28:28'),
(407, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:32:36'),
(408, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:35:11'),
(409, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:35:14'),
(410, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:36:03'),
(411, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:36:05'),
(412, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #9', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:36:22'),
(413, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:36:25'),
(414, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #6', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:36:27'),
(415, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:36:30'),
(416, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #7', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:36:31'),
(417, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:36:42'),
(418, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:36:50'),
(419, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:41:13'),
(420, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:42:07'),
(421, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:42:07'),
(422, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 0 para adesão #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:42:14'),
(423, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:42:14'),
(424, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:42:24'),
(425, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:42:27'),
(426, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:43:01'),
(427, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:43:01'),
(428, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:43:10'),
(429, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #40', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:43:10'),
(430, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:43:16'),
(431, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:43:26'),
(432, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:54:46'),
(433, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:58:51'),
(434, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 17:59:17'),
(435, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #8', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:00:49'),
(436, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:00:54'),
(437, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:00:57'),
(438, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #43', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:00:59'),
(439, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:00:59'),
(440, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #43', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:02'),
(441, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:02'),
(442, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #43', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:03'),
(443, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:03'),
(444, 1, 'confirmacao_conferencia', 'conferencia_supera', 'Confirmou e enviou termo para adesão #43', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:07'),
(445, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:08'),
(446, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #39', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:18'),
(447, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #39', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:26'),
(448, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #39', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:26'),
(449, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 2 para adesão #39', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:27'),
(450, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #39', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:27'),
(451, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:31'),
(452, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:39'),
(453, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:42'),
(454, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #24', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:49'),
(455, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #24', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:54'),
(456, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #24', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:54'),
(457, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 2 para adesão #24', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:55'),
(458, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #24', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:55'),
(459, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:01:59'),
(460, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #22', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:02:05'),
(461, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #22', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:02:11'),
(462, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #22', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:02:11'),
(463, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 2 para adesão #22', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:02:12'),
(464, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #22', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:02:12'),
(465, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:02:14'),
(466, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:06:29'),
(467, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:06:43'),
(468, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:06:46'),
(469, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 18:06:48'),
(470, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 23:19:05'),
(471, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:a0f3:4c3c:1334:54dd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-10 23:19:12'),
(472, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:23:59'),
(473, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:24:03'),
(474, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:24:06'),
(475, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:24:06'),
(476, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:24:07'),
(477, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:24:07'),
(478, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:28:43'),
(479, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:28:45'),
(480, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:28:48'),
(481, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:28:48'),
(482, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:28:52'),
(483, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:28:52'),
(484, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:29:03'),
(485, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:33:19'),
(486, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:33:19'),
(487, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:33:22'),
(488, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:33:25'),
(489, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:33:27'),
(490, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:33:32'),
(491, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:33:32'),
(492, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:33:33'),
(493, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:33:33'),
(494, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:35:45'),
(495, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:35:47'),
(496, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:35:54'),
(497, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:35:55'),
(498, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:35:56'),
(499, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:36:00'),
(500, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:36:00'),
(501, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:39:03'),
(502, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:43:41'),
(503, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:43:44'),
(504, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:43:47'),
(505, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:43:47'),
(506, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:43:52'),
(507, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:43:56'),
(508, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:43:59'),
(509, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:44:00'),
(510, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:44:38'),
(511, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:44:44'),
(512, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:44:44'),
(513, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:44:47'),
(514, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:44:48'),
(515, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:48:59'),
(516, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:52:46'),
(517, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:52:55'),
(518, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:52:58'),
(519, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:52:58'),
(520, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:53:01'),
(521, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:53:01'),
(522, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:04'),
(523, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:05'),
(524, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:06'),
(525, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:08'),
(526, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:11'),
(527, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:11'),
(528, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 2 para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:12'),
(529, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:12'),
(530, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:15'),
(531, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:24'),
(532, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:27'),
(533, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:27'),
(534, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:28'),
(535, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 15:58:28'),
(536, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:00:31'),
(537, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:12:44'),
(538, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:12:51'),
(539, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #41', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:13:00'),
(540, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:13:00'),
(541, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #41', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:13:04'),
(542, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:13:04'),
(543, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:25:34'),
(544, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:25:36'),
(545, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:25:38'),
(546, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:33:00'),
(547, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:59:20'),
(548, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 16:59:21'),
(549, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 17:22:11'),
(550, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 17:34:27'),
(551, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #43', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 17:34:29'),
(552, 1, 'confirmacao_conferencia', 'conferencia_supera', 'Confirmou e enviou termo para adesão #43 (teste com inclusao resultado zero)', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 17:34:35');
INSERT INTO `auth_auditoria` (`id`, `usuario_id`, `acao`, `modulo`, `descricao`, `dados_antigos`, `dados_novos`, `ip`, `user_agent`, `criado_em`) VALUES
(553, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:d4e7:b11a:91a7:c5af', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 17:34:38'),
(554, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:51:31'),
(555, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:51:37'),
(556, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:53:23'),
(557, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:53:24'),
(558, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:53:33'),
(559, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:53:36'),
(560, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:53:36'),
(561, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:53:38'),
(562, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:53:38'),
(563, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:59:13'),
(564, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:59:18'),
(565, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 22:59:21'),
(566, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:08:12'),
(567, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:08:14'),
(568, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:11:13'),
(569, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:11:15'),
(570, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:11:17'),
(571, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:12:35'),
(572, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:12:43'),
(573, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:15:19'),
(574, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:15:21'),
(575, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:16:35'),
(576, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:17:22'),
(577, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:17:25'),
(578, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:39:01'),
(579, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:40:11'),
(580, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:40:12'),
(581, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:40:14'),
(582, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:40:36'),
(583, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:43:26'),
(584, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:45:11'),
(585, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:56:36'),
(586, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:56:51'),
(587, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-11 23:57:12'),
(588, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:02:46'),
(589, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:02:50'),
(590, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:03:13'),
(591, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:03:16'),
(592, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:03:20'),
(593, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:03:28'),
(594, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:03:31'),
(595, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:18:14'),
(596, 1, 'usuario_adicionado_grupo', 'grupos', 'Usuário polodasaude@superaparque.com.br adicionado ao grupo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:18:24'),
(597, 1, 'usuario_adicionado_grupo', 'grupos', 'Usuário fredfilho.consultoria@gmail.com adicionado ao grupo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:18:32'),
(598, 1, 'usuario_removido_grupo', 'grupos', 'Usuário polodasaude@superaparque.com.br removido do grupo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:18:41'),
(599, 1, 'template_ativado', 'email_templates', 'Template ativado: Inconsistência Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:21:35'),
(600, 1, 'template_desativado', 'email_templates', 'Template desativado: Inconsistência Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:22:17'),
(601, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:23:17'),
(602, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:23:19'),
(603, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:23:23'),
(604, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:23:23'),
(605, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 2 para adesão #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:23:24'),
(606, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:23:24'),
(607, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:24:15'),
(608, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:25:43'),
(609, 5, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:418c:d4fd:c8fd:59b0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 00:34:40'),
(610, 1, 'usuario_adicionado_grupo', 'grupos', 'Usuário fred@engataevai.com.br adicionado ao grupo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:20:38'),
(611, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:20:56'),
(612, 5, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:21:18'),
(613, 5, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #42', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:21:23'),
(614, 5, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:21:23'),
(615, 5, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 2 para adesão #42', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:21:25'),
(616, 5, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:21:25'),
(617, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:25:17'),
(618, 5, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:25:59'),
(619, 5, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #41', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:26:06'),
(620, 5, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:26:06'),
(621, 5, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #41', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:26:08'),
(622, 5, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:26:08'),
(623, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:26:11'),
(624, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:27:17'),
(625, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:27:19'),
(626, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:27:22'),
(627, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:28:29'),
(628, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:28:33'),
(629, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:28:35'),
(630, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:28:37'),
(631, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:28:39'),
(632, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:28:41'),
(633, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:28:43'),
(634, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:28:46'),
(635, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:31:07'),
(636, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:32:41'),
(637, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:34:22'),
(638, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:53:43'),
(639, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:53:56'),
(640, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:54:14'),
(641, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:54:31'),
(642, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:55:23'),
(643, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:58:49'),
(644, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 16:58:51'),
(645, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 17:01:41'),
(646, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 17:01:47'),
(647, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 17:02:15'),
(648, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 17:11:09'),
(649, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:801:e0fa:ec7c:bf03:4705', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-12 17:14:34'),
(650, 5, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 14:24:56'),
(651, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 14:25:26'),
(652, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 14:25:27'),
(653, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 16:55:46'),
(654, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 16:55:48'),
(655, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-07-13 16:59:47'),
(656, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:02:58'),
(657, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:10:38'),
(658, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:10:43'),
(659, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:10:47'),
(660, 1, 'ct_servico_registrado', 'centro_tecnologia', 'Serviço #1 registrado para Bonilha Advogados: Calibrações', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:11:07'),
(661, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:11:45'),
(662, 1, 'ct_servico_registrado', 'centro_tecnologia', 'Serviço #2 registrado para Bonilha Advogados: Ensaios Acreditados', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:12:03'),
(663, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:12:05'),
(664, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:12:16'),
(665, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:12:30'),
(666, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:12:50'),
(667, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:13:06'),
(668, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:13:17'),
(669, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:13:18'),
(670, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:13:20'),
(671, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:13:26'),
(672, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #25', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:13:31'),
(673, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:13:31'),
(674, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:13:34'),
(675, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:26:59'),
(676, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:27:10'),
(677, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:27:16'),
(678, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:27:18'),
(679, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:27:23'),
(680, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 17:30:22'),
(681, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 18:07:33'),
(682, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 18:07:35'),
(683, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 18:07:39'),
(684, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 18:07:45'),
(685, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 18:07:57'),
(686, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 18:08:12'),
(687, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 18:08:15'),
(688, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-13 18:08:22'),
(689, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:28:42'),
(690, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:43:05'),
(691, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da adesão ID: 42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:46:24'),
(692, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:46:29'),
(693, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da adesão ID: 42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:46:31'),
(694, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:49:37'),
(695, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da adesão ID: 42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:49:39'),
(696, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:50:19'),
(697, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da adesão ID: 42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:53:00'),
(698, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:53:20'),
(699, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da adesão ID: 42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:53:29'),
(700, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:53:38'),
(701, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da adesão ID: 42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:53:42'),
(702, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:56:18'),
(703, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:28'),
(704, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:30'),
(705, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:35'),
(706, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:35'),
(707, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 2 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:38'),
(708, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:38'),
(709, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:41'),
(710, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:41'),
(711, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:44'),
(712, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:44'),
(713, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:45'),
(714, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:45'),
(715, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:47'),
(716, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:58:47'),
(717, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 17:59:06'),
(718, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:00:53'),
(719, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:00:58'),
(720, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:00:58'),
(721, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:05:27'),
(722, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:26'),
(723, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:29'),
(724, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:39'),
(725, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:39'),
(726, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:44'),
(727, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:44'),
(728, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 2 para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:46'),
(729, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:46'),
(730, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:49'),
(731, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:52'),
(732, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:59'),
(733, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-14 18:13:59'),
(734, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-23 14:02:57');
INSERT INTO `auth_auditoria` (`id`, `usuario_id`, `acao`, `modulo`, `descricao`, `dados_antigos`, `dados_novos`, `ip`, `user_agent`, `criado_em`) VALUES
(735, 1, 'ct_servico_registrado', 'centro_tecnologia', 'Serviço #1 registrado para EG Mont - Corpworking: Ensaios Acreditados', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-23 14:03:27'),
(736, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-23 14:03:29'),
(737, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-23 14:03:34'),
(738, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-23 14:03:37'),
(739, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-23 14:03:53'),
(740, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:12:25'),
(741, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:12:31'),
(742, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:12:35'),
(743, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:42:31'),
(744, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #38', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:22'),
(745, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #38', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:26'),
(746, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #38', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:26'),
(747, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 2 para adesão #38', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:30'),
(748, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #38', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:30'),
(749, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:41'),
(750, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:46'),
(751, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #42', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:48'),
(752, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:48'),
(753, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 2 para adesão #42', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:49'),
(754, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #42', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:46:49'),
(755, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:47:36'),
(756, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:47:44'),
(757, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:47:48'),
(758, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:48:54'),
(759, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:49:58'),
(760, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:50:00'),
(761, 1, 'ct_servico_registrado', 'centro_tecnologia', 'Serviço #2 registrado para Bonilha Advogados: Calibrações', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:50:12'),
(762, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:50:15'),
(763, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:50:36'),
(764, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:50:38'),
(765, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:50:41'),
(766, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:52:03'),
(767, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:d996:309e:86a7:b2e1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-25 00:52:59'),
(768, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:41:27'),
(769, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:41:33'),
(770, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:41:41'),
(771, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:41:55'),
(772, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:42:06'),
(773, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:42:12'),
(774, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:42:13'),
(775, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:42:13'),
(776, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:42:17'),
(777, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:42:20'),
(778, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:42:23'),
(779, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:42:28'),
(780, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:42:32'),
(781, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:43:29'),
(782, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:43:30'),
(783, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:43:33'),
(784, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:45:10'),
(785, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:45:12'),
(786, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:45:48'),
(787, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 16:46:39'),
(788, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 17:05:34'),
(789, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 17:05:48'),
(790, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 17:05:54'),
(791, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 17:06:27'),
(792, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 17:06:36'),
(793, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 17:21:13'),
(794, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #36', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 17:21:16'),
(795, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-26 17:24:04'),
(796, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:35:48'),
(797, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:35:51'),
(798, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:35:56'),
(799, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:36:02'),
(800, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:36:07'),
(801, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:36:27'),
(802, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:36:36'),
(803, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:36:39'),
(804, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:36:47'),
(805, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #34', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:01'),
(806, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:01'),
(807, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:03'),
(808, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #16', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:07'),
(809, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:07'),
(810, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:09'),
(811, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:14'),
(812, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:14'),
(813, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:17'),
(814, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #41', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:21'),
(815, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:21'),
(816, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:25'),
(817, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #44', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:30'),
(818, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:30'),
(819, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:42'),
(820, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:37:46'),
(821, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:38:35'),
(822, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:38:46'),
(823, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:38:47'),
(824, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 02:56:37'),
(825, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:00:08'),
(826, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:00:11'),
(827, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:00:17'),
(828, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:01:47'),
(829, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:01:49'),
(830, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:01:52'),
(831, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #48', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:01:55'),
(832, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #48', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:01:58'),
(833, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #48', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:01:58'),
(834, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 2 para adesão #48', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:02:00'),
(835, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #48', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:02:00'),
(836, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:02:05'),
(837, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:31:06'),
(838, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:31:10'),
(839, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:31:15'),
(840, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:31:24'),
(841, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:31:27'),
(842, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:31:30'),
(843, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:31:35'),
(844, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:32:17'),
(845, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:32:56'),
(846, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:33:00'),
(847, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:33:08'),
(848, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:33:10'),
(849, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:34:59'),
(850, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:35:02'),
(851, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:35:05'),
(852, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:35:10'),
(853, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:35:55'),
(854, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:36:00'),
(855, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:36:05'),
(856, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:36:19'),
(857, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:36:20'),
(858, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:37:23'),
(859, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:39:04'),
(860, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:39:51'),
(861, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:40:53'),
(862, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:40:55'),
(863, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:40:57'),
(864, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:40:59'),
(865, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:41:17'),
(866, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:41:30'),
(867, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:41:36'),
(868, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:43:25'),
(869, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:43:31'),
(870, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:43:36'),
(871, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #42', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:43:46'),
(872, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:43:46'),
(873, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:43:51'),
(874, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #37', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:43:58'),
(875, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:43:58'),
(876, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:44:02'),
(877, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #23', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:44:08'),
(878, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:44:08'),
(879, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #23', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:45:42'),
(880, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:45:42'),
(881, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:45:45'),
(882, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #38', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:45:50'),
(883, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:45:50'),
(884, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:45:53'),
(885, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #48', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:45:57'),
(886, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:45:57'),
(887, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:46:05'),
(888, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #36', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:46:13'),
(889, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:46:13'),
(890, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:46:23'),
(891, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:46:26'),
(892, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:46:31'),
(893, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:46:34'),
(894, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:46:38'),
(895, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:47:12'),
(896, 1, 'ct_servico_registrado', 'centro_tecnologia', 'Serviço #3 registrado para Bonilha Advogados: Ensaios Acreditados', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:47:26'),
(897, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:48:30'),
(898, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:48:51'),
(899, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:48:57'),
(900, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:33'),
(901, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:37'),
(902, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:37'),
(903, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:41'),
(904, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:41'),
(905, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:42'),
(906, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:42'),
(907, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:45'),
(908, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:45'),
(909, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj = 1 para adesão #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:50'),
(910, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:50'),
(911, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:51'),
(912, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #46', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:49:51');
INSERT INTO `auth_auditoria` (`id`, `usuario_id`, `acao`, `modulo`, `descricao`, `dados_antigos`, `dados_novos`, `ip`, `user_agent`, `criado_em`) VALUES
(913, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:50:07'),
(914, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:52:25'),
(915, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:52:39'),
(916, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:52:40'),
(917, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:52:51'),
(918, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 03:53:16'),
(919, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:09:49'),
(920, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:10:30'),
(921, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:10:35'),
(922, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:10:38'),
(923, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:10:44'),
(924, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:11:05'),
(925, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:11:07'),
(926, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:11:09'),
(927, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:11:25'),
(928, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:11:30'),
(929, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:11:34'),
(930, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:11:38'),
(931, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:11:40'),
(932, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:12:10'),
(933, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:12:22'),
(934, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:12:30'),
(935, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #41', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:13:04'),
(936, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:13:04'),
(937, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #41', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:14:10'),
(938, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:14:10'),
(939, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #41', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:15:45'),
(940, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:15:45'),
(941, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:15:50'),
(942, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:15:59'),
(943, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:26:37'),
(944, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:26:40'),
(945, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:01'),
(946, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:05'),
(947, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_cnpj =  para adesão #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:11'),
(948, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:11'),
(949, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:16'),
(950, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:16'),
(951, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 2 para adesão #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:18'),
(952, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:18'),
(953, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:21'),
(954, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:21'),
(955, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:23'),
(956, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #29', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:27:23'),
(957, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:31:16'),
(958, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:31:29'),
(959, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:31:35'),
(960, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:46:52'),
(961, 1, 'template_ativado', 'email_templates', 'Template ativado: Inconsistência Conferência SUPERA', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:48:23'),
(962, 1, 'usuario_adicionado_grupo', 'grupos', 'Usuário fredfilho.consultoria@gmail.com adicionado ao grupo Jurídico', NULL, NULL, '2804:7f0:4802:8449:28ab:b9d1:a84b:487d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 04:48:46'),
(963, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 14:24:43'),
(964, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 14:24:46'),
(965, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 14:24:50'),
(966, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 14:34:04'),
(967, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 16:48:52'),
(968, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 16:48:53'),
(969, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-27 16:49:01'),
(970, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:25:55'),
(971, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:25:59'),
(972, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:26:04'),
(973, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:26:19'),
(974, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:26:23'),
(975, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:27:58'),
(976, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:28:17'),
(977, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:28:23'),
(978, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:28:26'),
(979, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:41:51'),
(980, 1, 'usuario_editado', 'usuarios', 'Usuário editado: ID 6', '{\"id\":6,\"nome\":\"Tila Tequila\",\"email\":\"fredfilhopva@gmail.com\",\"tipo_id\":4}', '{\"id\":6,\"nome\":\"Tila Tequila\",\"email\":\"fredfilhopva@gmail.com\",\"tipo_id\":3}', '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:42:10'),
(981, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:45:02'),
(982, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:45:25'),
(983, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:46:29'),
(984, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:46:38'),
(985, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:46:51'),
(986, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 18:47:03'),
(987, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:00:18'),
(988, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:00:24'),
(989, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:00:30'),
(990, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:00:40'),
(991, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:00:40'),
(992, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:00:42'),
(993, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:00:47'),
(994, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:00:51'),
(995, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:04:44'),
(996, 6, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:06:18'),
(997, 6, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 19:06:20'),
(998, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-30 14:50:46'),
(999, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-30 14:50:49'),
(1000, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-30 14:51:32'),
(1001, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #4', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-30 14:51:36'),
(1002, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 16:40:46'),
(1003, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 16:40:47'),
(1004, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 16:40:50'),
(1005, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 16:41:06'),
(1006, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 16:41:19'),
(1007, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 16:41:23'),
(1008, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #4', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 16:41:27'),
(1009, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 16:41:53'),
(1010, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:40:20'),
(1011, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:40:21'),
(1012, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:40:26'),
(1013, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:40:51'),
(1014, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:40:56'),
(1015, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:40:59'),
(1016, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:03'),
(1017, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:10'),
(1018, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:10'),
(1019, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:12'),
(1020, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:17'),
(1021, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:25'),
(1022, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:25'),
(1023, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:30'),
(1024, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:51'),
(1025, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #4', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:41:54'),
(1026, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:42:57'),
(1027, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:43:00'),
(1028, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:43:29'),
(1029, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 17:45:33'),
(1030, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:07:26'),
(1031, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:07:27'),
(1032, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:07:30'),
(1033, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #41', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:08:48'),
(1034, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:09:16'),
(1035, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:09:29'),
(1036, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:18:19'),
(1037, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:21:44'),
(1038, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:24:21'),
(1039, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:25:58'),
(1040, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:28:28'),
(1041, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:29:43'),
(1042, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:29:47'),
(1043, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:30:26'),
(1044, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:30:29'),
(1045, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:30:37'),
(1046, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:32:47'),
(1047, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:32:48'),
(1048, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 18:32:50'),
(1049, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:26:06'),
(1050, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:26:08'),
(1051, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:26:12'),
(1052, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:39:02'),
(1053, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:39:04'),
(1054, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:39:09'),
(1055, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:39:31'),
(1056, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:39:54'),
(1057, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:40:08'),
(1058, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:40:10'),
(1059, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:40:25'),
(1060, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:40:50'),
(1061, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:40:52'),
(1062, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:40:55'),
(1063, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:41:02'),
(1064, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:41:36'),
(1065, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:41:36'),
(1066, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:42:23'),
(1067, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:42:23'),
(1068, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:42:34'),
(1069, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:42:37'),
(1070, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:42:43'),
(1071, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:42:51'),
(1072, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:42:53'),
(1073, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:42:56'),
(1074, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:43:08'),
(1075, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:43:11'),
(1076, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:43:13'),
(1077, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:43:20'),
(1078, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:43:23'),
(1079, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:43:33'),
(1080, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:44:02'),
(1081, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:45:18'),
(1082, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:45:21'),
(1083, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:46:06'),
(1084, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:46:24'),
(1085, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:46:25'),
(1086, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:46:54'),
(1087, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:47:25'),
(1088, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:47:26'),
(1089, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:48:03'),
(1090, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:48:03'),
(1091, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:51:25'),
(1092, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:51:25'),
(1093, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:51:29'),
(1094, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:51:29'),
(1095, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:51:29'),
(1096, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:51:36'),
(1097, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:51:52'),
(1098, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:51:52'),
(1099, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:52:03'),
(1100, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:52:03'),
(1101, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:52:13'),
(1102, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:52:13'),
(1103, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:52:26'),
(1104, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:52:26'),
(1105, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:52:32');
INSERT INTO `auth_auditoria` (`id`, `usuario_id`, `acao`, `modulo`, `descricao`, `dados_antigos`, `dados_novos`, `ip`, `user_agent`, `criado_em`) VALUES
(1106, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:52:32'),
(1107, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:54:20'),
(1108, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:54:20'),
(1109, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:55:06'),
(1110, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:55:06'),
(1111, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:55:14'),
(1112, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:55:14'),
(1113, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:55:16'),
(1114, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:55:24'),
(1115, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:55:54'),
(1116, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:55:54'),
(1117, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:56:01'),
(1118, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:56:01'),
(1119, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:56:05'),
(1120, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:56:05'),
(1121, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:56:09'),
(1122, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:56:09'),
(1123, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:56:14'),
(1124, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:56:14'),
(1125, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:56:51'),
(1126, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 18:59:00'),
(1127, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 19:09:10'),
(1128, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:16:21'),
(1129, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:16:22'),
(1130, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:16:38'),
(1131, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:18:01'),
(1132, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:18:09'),
(1133, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #49', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:18:17'),
(1134, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 2 para adesão #49', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:18:32'),
(1135, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #49', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:18:32'),
(1136, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #49', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:18:38'),
(1137, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #49', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:18:38'),
(1138, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #49', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:18:43'),
(1139, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #49', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:18:43'),
(1140, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:19:39'),
(1141, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:27:02'),
(1142, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:27:03'),
(1143, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:27:08'),
(1144, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:27:24'),
(1145, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:30:41'),
(1146, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:32:57'),
(1147, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:33:01'),
(1148, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:33:03'),
(1149, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:33:05'),
(1150, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:33:12'),
(1151, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:44:35'),
(1152, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:44:37'),
(1153, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:46:46'),
(1154, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:46:51'),
(1155, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:46:52'),
(1156, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:46:55'),
(1157, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:48:55'),
(1158, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:49:31'),
(1159, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:49:31'),
(1160, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:49:38'),
(1161, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:49:38'),
(1162, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:49:46'),
(1163, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:49:46'),
(1164, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:51:37'),
(1165, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:51:54'),
(1166, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:51:55'),
(1167, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:52:04'),
(1168, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:52:26'),
(1169, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:52:28'),
(1170, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:53:35'),
(1171, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:53:41'),
(1172, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 16:53:43'),
(1173, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:47:03'),
(1174, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:47:04'),
(1175, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:47:07'),
(1176, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:47:25'),
(1177, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:47:29'),
(1178, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:47:44'),
(1179, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:48:17'),
(1180, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:48:19'),
(1181, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:48:21'),
(1182, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:48:30'),
(1183, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:48:37'),
(1184, 1, 'acesso_contrato_juridico', 'juridico', 'Acessou contrato da empresa #45', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:48:39'),
(1185, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:48:56'),
(1186, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:49:01'),
(1187, 1, 'ct_servico_registrado', 'centro_tecnologia', 'Serviço #4 registrado para Teste Empresa Novo Formato: Ensaios Acreditados', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:49:11'),
(1188, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:49:13'),
(1189, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:49:19'),
(1190, 1, 'ct_servico_cancelado', 'centro_tecnologia', 'Serviço #4 cancelado para Teste Empresa Novo Formato. Motivo: eu quis', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:49:31'),
(1191, 1, 'acesso_historico_ct', 'centro_tecnologia', 'Acessou histórico de serviços do Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 17:49:31'),
(1192, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:23:03'),
(1193, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:23:04'),
(1194, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:23:08'),
(1195, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:23:47'),
(1196, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #54', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:24:08'),
(1197, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:24:08'),
(1198, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:27:08'),
(1199, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:27:16'),
(1200, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #51', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:27:28'),
(1201, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:27:28'),
(1202, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:28:45'),
(1203, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:28:49'),
(1204, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #54', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:29:05'),
(1205, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:29:05'),
(1206, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:38:23'),
(1207, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:38:25'),
(1208, 1, 'template_desativado', 'email_templates', 'Template desativado: Serviço do CT registrado', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:39:16'),
(1209, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:39:16'),
(1210, 1, 'template_ativado', 'email_templates', 'Template ativado: Serviço do CT registrado', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:39:18'),
(1211, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:39:18'),
(1212, 1, 'template_editado', 'email_templates', 'Editou template: irregularidade_conferencia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:40:37'),
(1213, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:40:38'),
(1214, 1, 'template_editado', 'email_templates', 'Editou template: Contrato assinado recebido', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:41:40'),
(1215, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:41:41'),
(1216, 1, 'template_editado', 'email_templates', 'Editou template: Master encaminhou ao Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:42:11'),
(1217, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:42:12'),
(1218, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:43:41'),
(1219, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:46:05'),
(1220, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:46:10'),
(1221, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:47:02'),
(1222, 1, 'usuario_adicionado_grupo', 'grupos', 'Usuário polodasaude@superaparque.com.br adicionado ao grupo Membros SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:48:23'),
(1223, 1, 'usuario_removido_grupo', 'grupos', 'Usuário polodasaude@superaparque.com.br removido do grupo Membros SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:48:24'),
(1224, 1, 'usuario_adicionado_grupo', 'grupos', 'Usuário polodasaude@superaparque.com.br adicionado ao grupo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:48:29'),
(1225, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:49:15'),
(1226, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:49:20'),
(1227, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-05 18:49:40'),
(1228, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:30:34'),
(1229, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:30:38'),
(1230, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:31:06'),
(1231, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:31:10'),
(1232, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:31:12'),
(1233, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:31:14'),
(1234, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:31:17'),
(1235, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:31:30'),
(1236, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:31:50'),
(1237, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:32:08'),
(1238, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:32:10'),
(1239, 1, 'template_desativado', 'email_templates', 'Template desativado: Confirmação — Empresa externa', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:32:58'),
(1240, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:32:58'),
(1241, 1, 'template_ativado', 'email_templates', 'Template ativado: Confirmação — Empresa externa', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:32:59'),
(1242, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:32:59'),
(1243, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 13:33:27'),
(1244, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:50:56'),
(1245, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:52:16'),
(1246, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:52:22'),
(1247, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:52:39'),
(1248, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:57:34'),
(1249, 1, 'grupo_usuarios_atualizados', 'auth_grupos', 'Atualizou o grupo \"Governança\" com 3 usuário(s).', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:57:48'),
(1250, 1, 'grupo_usuarios_atualizados', 'auth_grupos', 'Atualizou o grupo \"Jurídico\" com 4 usuário(s).', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:57:58'),
(1251, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:58:26'),
(1252, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:58:30'),
(1253, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:59:03'),
(1254, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:59:08'),
(1255, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:59:11'),
(1256, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:59:19'),
(1257, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:59:22'),
(1258, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:59:27'),
(1259, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:59:29'),
(1260, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 14:59:34'),
(1261, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 15:00:44'),
(1262, 1, 'acesso_modulo', 'centro_tecnologia', 'Acessou módulo Centro de Tecnologia', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 15:00:50'),
(1263, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 15:00:57'),
(1264, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 15:01:00'),
(1265, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 15:01:27'),
(1266, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 15:01:33'),
(1267, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:47:01'),
(1268, 1, 'grupo_usuarios_atualizados', 'auth_grupos', 'Atualizou o grupo \"Conferência SUPERA\" com 4 usuário(s).', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:47:14'),
(1269, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:47:18'),
(1270, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:47:23'),
(1271, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:47:33'),
(1272, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:48:37'),
(1273, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:52:37'),
(1274, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:52:44'),
(1275, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:53:27'),
(1276, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:53:29'),
(1277, 1, 'template_criado', 'email_templates', 'Criou template: Empresa habilitada para o CT', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:57:48'),
(1278, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:57:48'),
(1279, 1, 'template_editado', 'email_templates', 'Editou template: Empresa habilitada para o CT', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:59:22'),
(1280, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 16:59:23'),
(1281, 1, 'template_editado', 'email_templates', 'Editou template: Empresa habilitada para o CT', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:00:45'),
(1282, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:00:46'),
(1283, 1, 'template_editado', 'email_templates', 'Editou template: Empresa habilitada para o CT', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:08:49'),
(1284, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:08:50'),
(1285, 1, 'template_criado', 'email_templates', 'Criou template: Empresa retirada do CT', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:10:11'),
(1286, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:10:12'),
(1287, 1, 'template_editado', 'email_templates', 'Editou template: Empresa retirada do CT', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:12:39'),
(1288, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:12:39'),
(1289, 1, 'template_editado', 'email_templates', 'Editou template: Empresa retirada do CT', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:13:06'),
(1290, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:13:07'),
(1291, 1, 'template_editado', 'email_templates', 'Editou template: ok Empresa habilitada para o CT', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:13:50'),
(1292, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:13:50'),
(1293, 1, 'template_editado', 'email_templates', 'Editou template: ok Empresa retirada do CT', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:13:59'),
(1294, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:14:00'),
(1295, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:14:02'),
(1296, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:14:05'),
(1297, 1, 'template_editado', 'email_templates', 'Editou template: ok Master encaminhou ao SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:17:03'),
(1298, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:17:04'),
(1299, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:33:07'),
(1300, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:33:14'),
(1301, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:33:20');
INSERT INTO `auth_auditoria` (`id`, `usuario_id`, `acao`, `modulo`, `descricao`, `dados_antigos`, `dados_novos`, `ip`, `user_agent`, `criado_em`) VALUES
(1302, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:33:21'),
(1303, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:43:33'),
(1304, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 17:43:44'),
(1305, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-06 18:01:31'),
(1306, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-21 13:45:04'),
(1307, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-21 13:46:07'),
(1308, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-21 13:46:40'),
(1309, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:36:15'),
(1310, 1, 'usuario_editado', 'usuarios', 'Usuário editado: ID 4', '{\"id\":4,\"nome\":\"Ju Ortega\",\"email\":\"juliana.ortega@superaparque.com.br\",\"is_master\":0}', '{\"id\":4,\"nome\":\"Ju Ortega\",\"email\":\"juliana.ortega@superaparque.com.br\",\"grupos_ids\":[1]}', '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:36:50'),
(1311, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:38:10'),
(1312, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:38:18'),
(1313, 1, 'acesso_juridico', 'juridico', 'Acessou fila do Jurídico', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:38:33'),
(1314, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:39:03'),
(1315, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:39:08'),
(1316, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:39:19'),
(1317, 1, 'master_cadastro_editado', 'master_cadastro', 'Master editou cadastro da adesão #54', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:39:49'),
(1318, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou Master Cadastro', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:39:49'),
(1319, 1, 'acesso_master_cadastro', 'master_cadastro', 'Acessou relação de cadastros', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:40:07'),
(1320, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:40:44'),
(1321, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #56', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:40:48'),
(1322, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:40:52'),
(1323, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #53', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:40:56'),
(1324, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera =  para adesão #53', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:41:00'),
(1325, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #53', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:41:00'),
(1326, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_vinculo_supera = 1 para adesão #53', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:41:01'),
(1327, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #53', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:41:01'),
(1328, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude =  para adesão #53', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:41:08'),
(1329, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #53', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:41:08'),
(1330, 1, 'validacao_conferencia', 'conferencia_supera', 'Validação val_area_saude = 1 para adesão #53', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:41:10'),
(1331, 1, 'visualizacao_detalhes', 'conferencia_supera', 'Visualizou detalhes da inscrição SUPERA #53', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:41:10'),
(1332, 1, 'acesso_modulo', 'conferencia_supera', 'Acessou módulo Conferência SUPERA', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:41:26'),
(1333, 1, 'acesso_modulo', 'master', 'Acessou módulo Master', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:43:40'),
(1334, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:43:44'),
(1335, 1, 'template_editado', 'email_templates', 'Editou template: Termo SUPERA ao representante', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:53:26'),
(1336, 1, 'acesso_email_templates', 'email_templates', 'Acessou a central de eventos de e-mail', NULL, NULL, '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 16:53:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `auth_convites`
--

CREATE TABLE `auth_convites` (
  `id` int(10) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `token` varchar(100) NOT NULL,
  `expira_em` datetime NOT NULL,
  `usado` tinyint(1) NOT NULL DEFAULT 0,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `auth_convites`
--

INSERT INTO `auth_convites` (`id`, `usuario_id`, `token`, `expira_em`, `usado`, `criado_em`) VALUES
(2, 3, '7d48e198b0aeaea1a1629fbb853fc43a6142e1ff35568dce0a06c238799ad211', '2026-06-23 13:34:37', 1, '2026-06-20 16:34:37'),
(3, 4, 'ff68611f97d1f352b957e5cc19fde7c27fff653099e508d25f1157151a8aeba1', '2026-06-27 15:46:18', 1, '2026-06-24 18:46:18'),
(4, 5, '88332c6a25bb75c3e63adb9c6be53c5c360aa5dcd41c7f434221d488e94b42fd', '2026-07-14 21:32:35', 1, '2026-07-12 00:32:35'),
(5, 6, 'eedc932104e782bcfaa613cad4087eac9052dbe0f51b4d5686421f2208b1b4ba', '2026-07-14 21:43:35', 0, '2026-07-12 00:43:35'),
(6, 7, 'd78f44e5512772476ec724abb49bb1b8db93de8b9129253eb9d0418ee757bca6', '2026-07-14 21:53:13', 0, '2026-07-12 00:53:13'),
(7, 8, '9681b7f9748b8212408809bb9e1463f8ad332f7d205413e17db7ef81f095a993', '2026-07-29 13:55:05', 0, '2026-07-26 13:55:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `auth_grupos`
--

CREATE TABLE `auth_grupos` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `usar_em_permissoes` tinyint(1) NOT NULL DEFAULT 1,
  `usar_em_emails` tinyint(1) NOT NULL DEFAULT 1,
  `criado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `auth_grupos`
--

INSERT INTO `auth_grupos` (`id`, `nome`, `descricao`, `ativo`, `usar_em_permissoes`, `usar_em_emails`, `criado_em`) VALUES
(1, 'Administrativo', 'Equipe administrativa do Polo', 1, 1, 1, '2026-07-02 17:35:44'),
(2, 'Financeiro', 'Equipe de finanças', 1, 1, 1, '2026-07-02 17:35:44'),
(3, 'Jurídico', 'Equipe jurídica', 1, 1, 1, '2026-07-02 17:35:44'),
(4, 'Centro de Tecnologia', 'Equipe de tecnologia', 1, 1, 1, '2026-07-02 17:35:44'),
(5, 'Governança', 'Equipe de governança', 1, 1, 1, '2026-07-02 17:35:44'),
(6, 'Parceiros', 'Parceiros externos', 1, 1, 1, '2026-07-02 17:35:44'),
(7, 'Membros SUPERA', 'Membros do programa SUPERA', 1, 1, 1, '2026-07-02 17:35:44'),
(8, 'Conferência SUPERA', 'Usuários que fazem a conferência dos dados das empresas inscritas no Polo que já são do ecossistema SUPERA.', 1, 1, 1, '2026-07-08 17:30:37'),
(9, 'Membro', 'Membro associado', 0, 1, 1, '2026-08-06 14:48:29');

-- --------------------------------------------------------

--
-- Estrutura para tabela `auth_grupo_permissoes`
--

CREATE TABLE `auth_grupo_permissoes` (
  `id` int(10) UNSIGNED NOT NULL,
  `grupo_id` int(10) UNSIGNED NOT NULL,
  `modulo_id` int(10) UNSIGNED NOT NULL,
  `pode_ver` tinyint(1) NOT NULL DEFAULT 0,
  `pode_editar` tinyint(1) NOT NULL DEFAULT 0,
  `atualizado_em` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `auth_grupo_permissoes`
--

INSERT INTO `auth_grupo_permissoes` (`id`, `grupo_id`, `modulo_id`, `pode_ver`, `pode_editar`, `atualizado_em`) VALUES
(1, 1, 1, 1, 1, '2026-08-06 14:48:29'),
(2, 1, 2, 1, 1, '2026-08-06 14:48:29'),
(3, 1, 3, 1, 1, '2026-08-06 14:48:29'),
(4, 1, 4, 1, 1, '2026-08-06 14:48:29'),
(5, 1, 5, 1, 1, '2026-08-06 14:48:29'),
(6, 1, 6, 1, 1, '2026-08-06 14:48:29'),
(7, 3, 3, 1, 1, '2026-08-06 14:48:29'),
(8, 4, 4, 1, 1, '2026-08-06 14:48:29'),
(9, 8, 1, 0, 0, '2026-08-06 14:48:29'),
(10, 8, 2, 0, 0, '2026-08-06 14:48:29'),
(11, 8, 3, 0, 0, '2026-08-06 14:48:29'),
(12, 8, 4, 0, 0, '2026-08-06 14:48:29'),
(13, 8, 5, 0, 0, '2026-08-06 14:48:29'),
(14, 9, 1, 0, 0, '2026-08-06 14:48:29'),
(15, 9, 2, 1, 0, '2026-08-06 14:48:29'),
(16, 9, 3, 0, 0, '2026-08-06 14:48:29'),
(17, 9, 4, 0, 0, '2026-08-06 14:48:29'),
(18, 9, 5, 0, 0, '2026-08-06 14:48:29'),
(19, 9, 6, 0, 0, '2026-08-06 14:48:29');

-- --------------------------------------------------------

--
-- Estrutura para tabela `auth_modulos`
--

CREATE TABLE `auth_modulos` (
  `id` int(10) UNSIGNED NOT NULL,
  `slug` varchar(80) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `icone` varchar(80) DEFAULT NULL,
  `rota` varchar(255) NOT NULL,
  `ordem` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `ativo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `auth_modulos`
--

INSERT INTO `auth_modulos` (`id`, `slug`, `nome`, `icone`, `rota`, `ordem`, `ativo`) VALUES
(1, 'adesoes', 'Adesões', '📋', '/login/modulos/adesoes/', 1, 1),
(2, 'conferencia', 'Conferência', '🔎', 'https://polodasauderp.com.br/login/modulos/conferencia/', 0, 1),
(3, 'juridico', 'Jurídico', '⚖️', '/login/modulos/juridico/', 30, 1),
(4, 'centro_tecnologia', 'Centro de Tecnologia', '💻', 'https://polodasauderp.com.br/login/modulos/centro_tecnologia/', 3, 1),
(5, 'master', 'Master', '🚧', 'https://polodasauderp.com.br/login/modulos/master', 1, 1),
(6, 'kanban', 'Fluxo de Inscrições', '🗂️', '/login/modulos/kanban/', 20, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `auth_sessoes`
--

CREATE TABLE `auth_sessoes` (
  `id` int(10) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `session_id` varchar(128) NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(512) DEFAULT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp(),
  `expira_em` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `auth_sessoes`
--

INSERT INTO `auth_sessoes` (`id`, `usuario_id`, `session_id`, `ip`, `user_agent`, `criado_em`, `expira_em`) VALUES
(8, 3, '3drpbb945tdhpdhierq5cdoeqn', '2804:7f0:4801:2e29:c08a:552b:5662:b434', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-20 16:35:28', '2026-06-20 21:35:28'),
(15, 4, '63bhetoi1fuph6vg6liibquqom', '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-24 18:47:49', '2026-06-24 23:47:49'),
(51, 6, 'o1imn2r5kl96upksn2q6dfqq77', '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-28 16:06:15', '2026-07-29 00:06:15'),
(64, 1, '8mlps52agtsm042udaqnfg3d5u', '143.107.159.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-14 13:36:09', '2026-09-14 21:36:09');

-- --------------------------------------------------------

--
-- Estrutura para tabela `auth_tokens_recuperacao`
--

CREATE TABLE `auth_tokens_recuperacao` (
  `id` int(10) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `token` varchar(100) NOT NULL,
  `expira_em` datetime NOT NULL,
  `usado` tinyint(1) NOT NULL DEFAULT 0,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `auth_tokens_recuperacao`
--

INSERT INTO `auth_tokens_recuperacao` (`id`, `usuario_id`, `token`, `expira_em`, `usado`, `criado_em`) VALUES
(2, 5, '8158d38bd8d8285ef03f93b0d153d5d750a25e776fbdf2c45b6d180f7781ac75', '2026-07-24 22:38:05', 1, '2026-07-25 00:38:05'),
(3, 5, '52ba7558d111214443260bac8b702f25689020d6257f0c0f977075806fe228ef', '2026-07-24 22:40:30', 1, '2026-07-25 00:40:30'),
(4, 6, '8dd317ccb58017e80594289530c65558177b87bb948828d398fa7760cfb65cd8', '2026-07-26 14:51:21', 1, '2026-07-26 13:51:21'),
(5, 6, 'd166ad9128e4357565a353fbc4bd6d7fd45014da3ddc0b5df0564e6e4d4b0826', '2026-07-28 17:05:14', 1, '2026-07-28 16:05:14');

-- --------------------------------------------------------

--
-- Estrutura para tabela `auth_usuarios`
--

CREATE TABLE `auth_usuarios` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(180) NOT NULL,
  `email` varchar(255) NOT NULL,
  `is_master` tinyint(1) NOT NULL DEFAULT 0,
  `senha_hash` varchar(255) DEFAULT NULL,
  `google_id` varchar(100) DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `primeiro_acesso` tinyint(1) NOT NULL DEFAULT 1,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `auth_usuarios`
--

INSERT INTO `auth_usuarios` (`id`, `nome`, `email`, `is_master`, `senha_hash`, `google_id`, `ativo`, `primeiro_acesso`, `criado_em`, `atualizado_em`) VALUES
(1, 'Fred Fernandes', 'polodasaude@superaparque.com.br', 1, '$2y$12$5nwI43eBEPe3bTtlM/KPQ.cLkZMCirgBZOhxILRDxuGqZ3r0tz9NG', NULL, 1, 1, '2026-06-18 17:06:18', '2026-08-06 16:39:27'),
(3, 'teste', 'fredfilho.consultoria@gmail.com', 0, '$2y$12$9kaYopy1oMVwCP/ic91SV.Dy.UK.Oka5RgEgsLPkvsFDSvQZCPuUq', NULL, 1, 0, '2026-06-20 16:34:37', '2026-06-20 16:35:04'),
(4, 'Ju Ortega', 'juliana.ortega@superaparque.com.br', 0, '$2y$12$7vglKXF0isF6pcaQVnhbu.lS5fyiH07id1XUtuiUfhs4YJH5XwBpO', NULL, 1, 0, '2026-06-24 18:46:18', '2026-06-24 18:47:33'),
(5, 'Zé da Manga', 'fred@engataevai.com.br', 0, '$2y$12$glM.HPQyNtLdRXXi3NZ65uGtmSo5diP6HBSI8yKXJhwntNyhCuhti', NULL, 1, 0, '2026-07-12 00:32:35', '2026-07-25 00:40:51'),
(6, 'Tila Tequila', 'fredfilhopva@gmail.com', 0, '$2y$12$sMoPc/wFv8h1Wc7qDGm3Au/giOeSaGiqpwIPiw0V27lIc1CPmZUkC', NULL, 1, 0, '2026-07-12 00:43:35', '2026-07-28 16:05:45'),
(7, 'Spinka', 'fred.fernandes@superaparque.com.br', 0, NULL, NULL, 1, 1, '2026-07-12 00:53:13', '2026-07-26 13:50:02'),
(8, 'Fred USP', 'fredfernandes@alumni.usp.br', 0, NULL, NULL, 1, 1, '2026-07-26 13:55:05', '2026-07-26 13:55:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `auth_usuarios_grupos`
--

CREATE TABLE `auth_usuarios_grupos` (
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `grupo_id` int(10) UNSIGNED NOT NULL,
  `adicionado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `auth_usuarios_grupos`
--

INSERT INTO `auth_usuarios_grupos` (`usuario_id`, `grupo_id`, `adicionado_em`) VALUES
(1, 8, '2026-08-06 16:47:14'),
(3, 1, '2026-08-06 14:48:29'),
(3, 3, '2026-08-06 14:57:58'),
(3, 4, '2026-07-12 00:18:32'),
(4, 1, '2026-09-14 16:36:50'),
(5, 8, '2026-08-06 16:47:14'),
(6, 3, '2026-08-06 14:57:58'),
(6, 5, '2026-08-06 14:57:48'),
(6, 8, '2026-08-06 16:47:14'),
(7, 5, '2026-08-06 14:57:48'),
(7, 8, '2026-08-06 16:47:14'),
(8, 3, '2026-08-06 14:57:58');

-- --------------------------------------------------------

--
-- Estrutura para tabela `conferencia_supera`
--

CREATE TABLE `conferencia_supera` (
  `id` int(10) UNSIGNED NOT NULL,
  `empresa_id` int(10) UNSIGNED NOT NULL,
  `data_conferencia` datetime DEFAULT NULL,
  `resultado` enum('ok','dados_incorretos','documentos_incorretos') DEFAULT NULL,
  `motivo_rejeicao` text DEFAULT NULL,
  `conferido_por` int(10) UNSIGNED DEFAULT NULL,
  `termo_gerado` tinyint(1) DEFAULT 0,
  `data_geracao_termo` datetime DEFAULT NULL,
  `arquivo_termo_pdf` varchar(255) DEFAULT NULL,
  `data_assinatura_empresa` date DEFAULT NULL,
  `data_assinatura_fipase` date DEFAULT NULL,
  `status` enum('pendente','conferido_ok','rejeitado','termo_gerado','assinado_empresa','assinado_fipase','concluido') DEFAULT 'pendente',
  `criado_em` timestamp NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ct_servicos`
--

CREATE TABLE `ct_servicos` (
  `id` int(10) UNSIGNED NOT NULL,
  `empresa_id` int(10) UNSIGNED NOT NULL,
  `data_servico` date NOT NULL,
  `tipo_servico` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `valor_tabela` decimal(10,2) NOT NULL,
  `percentual_desconto` decimal(5,2) DEFAULT 10.00,
  `valor_desconto` decimal(10,2) NOT NULL,
  `valor_pago` decimal(10,2) NOT NULL,
  `registrado_por` int(10) UNSIGNED DEFAULT NULL,
  `criado_em` timestamp NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `ct_servicos`
--

INSERT INTO `ct_servicos` (`id`, `empresa_id`, `data_servico`, `tipo_servico`, `descricao`, `valor_tabela`, `percentual_desconto`, `valor_desconto`, `valor_pago`, `registrado_por`, `criado_em`, `atualizado_em`) VALUES
(1, 10, '2026-07-08', 'teste deteste', 'asdfsdf asd', 15000.00, 10.00, 1500.00, 13500.00, 1, '2026-07-08 18:36:05', '2026-07-08 18:36:05'),
(2, 10, '2026-07-12', 'testete', 'testse', 254000.12, 10.00, 25400.01, 228600.11, 1, '2026-07-08 18:37:27', '2026-07-08 18:37:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `email_envios_historico`
--

CREATE TABLE `email_envios_historico` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `evento_codigo` varchar(80) NOT NULL,
  `template_id` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('enviado','falha','ignorado') NOT NULL,
  `destinatarios_json` longtext DEFAULT NULL,
  `assunto` varchar(255) DEFAULT NULL,
  `erro` text DEFAULT NULL,
  `contexto_json` longtext DEFAULT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `email_envios_historico`
--

INSERT INTO `email_envios_historico` (`id`, `evento_codigo`, `template_id`, `status`, `destinatarios_json`, `assunto`, `erro`, `contexto_json`, `criado_em`) VALUES
(1, 'ct_servico_registrado', 18, 'falha', '[]', 'Serviço do CT registrado — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"Teste Empresa Novo Formato\",\"tipo_servico\":\"Ensaios Acreditados\",\"data_servico\":\"05/08/2026\",\"valor_tabela\":\"R$ 10.000,00\",\"valor_cobrado\":\"R$ 5.000,00\",\"economia\":\"R$ 5.000,00\",\"usuario\":\"Fred Fernandes\",\"data_hora\":\"05/08/2026 14:49\",\"link\":\"https://www.polodasauderp.com.br/login/modulos/centro_tecnologia/servicos.php?empresa_id=45\"}', '2026-08-05 14:49:11'),
(2, 'inscricao_admin', 7, 'falha', '[]', 'Nova adesão — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"teste novo\",\"razao_social\":\"\",\"cnpj\":\"00.394.460/0058-87\",\"representante\":\"testetestes\",\"email_representante\":\"teste@g.com\",\"id\":\"52\",\"data_hora\":\"05/08/2026 14:51\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=52\",\"nome\":\"testetestes\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-05 14:51:02'),
(3, 'inscricao_representante_supera', 8, 'enviado', '[{\"email\":\"teste@g.com\",\"nome\":\"testetestes\"}]', 'Recebemos o interesse da teste novo no Polo da Saúde', NULL, '{\"empresa\":\"teste novo\",\"razao_social\":\"\",\"cnpj\":\"00.394.460/0058-87\",\"representante\":\"testetestes\",\"email_representante\":\"teste@g.com\",\"id\":\"52\",\"data_hora\":\"05/08/2026 14:51\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=52\",\"nome\":\"testetestes\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-05 14:51:03'),
(4, 'inscricao_admin', 7, 'falha', '[]', 'Nova adesão — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"testsetseaset\",\"razao_social\":\"\",\"cnpj\":\"00.394.460/0058-87\",\"representante\":\"asfasdfasdf\",\"email_representante\":\"fredfilhopva@gmail.com\",\"id\":\"53\",\"data_hora\":\"05/08/2026 14:51\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=53\",\"nome\":\"asfasdfasdf\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-05 14:51:54'),
(5, 'inscricao_representante_supera', 8, 'enviado', '[{\"email\":\"fredfilhopva@gmail.com\",\"nome\":\"asfasdfasdf\"}]', 'Recebemos o interesse da testsetseaset no Polo da Saúde', NULL, '{\"empresa\":\"testsetseaset\",\"razao_social\":\"\",\"cnpj\":\"00.394.460/0058-87\",\"representante\":\"asfasdfasdf\",\"email_representante\":\"fredfilhopva@gmail.com\",\"id\":\"53\",\"data_hora\":\"05/08/2026 14:51\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=53\",\"nome\":\"asfasdfasdf\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-05 14:51:55'),
(6, 'inscricao_admin', 7, 'falha', '[]', 'Nova adesão — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"empresa fora supera teste\",\"razao_social\":\"\",\"cnpj\":\"00.394.460/0058-87\",\"representante\":\"fasfasdfsdf\",\"email_representante\":\"fredfilhopva@gmail.com\",\"id\":\"54\",\"data_hora\":\"05/08/2026 14:53\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=54\",\"nome\":\"fasfasdfsdf\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-05 14:53:54'),
(7, 'inscricao_representante_externa', 9, 'enviado', '[{\"email\":\"fredfilhopva@gmail.com\",\"nome\":\"fasfasdfsdf\"}]', 'Recebemos o interesse da empresa fora supera teste no Polo da Saúde', NULL, '{\"empresa\":\"empresa fora supera teste\",\"razao_social\":\"\",\"cnpj\":\"00.394.460/0058-87\",\"representante\":\"fasfasdfsdf\",\"email_representante\":\"fredfilhopva@gmail.com\",\"id\":\"54\",\"data_hora\":\"05/08/2026 14:53\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=54\",\"nome\":\"fasfasdfsdf\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-05 14:53:55'),
(8, 'ct_empresa_habilitada', NULL, 'ignorado', '[]', NULL, 'Nenhum template ativo configurado para o evento.', '{\"empresa\":\"empresa fora supera teste\",\"razao_social\":\"MINISTERIO DA FAZENDA\",\"cnpj\":\"00394460005887\",\"usuario\":\"Fred Fernandes\",\"data_hora\":\"05/08/2026 15:24\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=54\"}', '2026-08-05 15:24:08'),
(9, 'empresa_ativada', NULL, 'ignorado', '[]', NULL, 'Nenhum template ativo configurado para o evento.', '{\"empresa\":\"empresa fora supera teste\",\"razao_social\":\"MINISTERIO DA FAZENDA\",\"cnpj\":\"00394460005887\",\"usuario\":\"Fred Fernandes\",\"data_hora\":\"05/08/2026 15:24\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=54\"}', '2026-08-05 15:24:08'),
(10, 'inscricao_admin', 7, 'falha', '[]', 'Nova adesão — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"Allevare Health\",\"razao_social\":\"\",\"cnpj\":\"\",\"representante\":\"Josue de Deus Gusmão Junior\",\"email_representante\":\"josuegusmao19@gmail.com\",\"id\":\"55\",\"data_hora\":\"20/08/2026 16:47\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=55\",\"nome\":\"Josue de Deus Gusmão Junior\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-20 16:47:29'),
(11, 'inscricao_representante_supera', 8, 'enviado', '[{\"email\":\"josuegusmao19@gmail.com\",\"nome\":\"Josue de Deus Gusmão Junior\"}]', 'Recebemos o interesse da Allevare Health no Polo da Saúde', NULL, '{\"empresa\":\"Allevare Health\",\"razao_social\":\"\",\"cnpj\":\"\",\"representante\":\"Josue de Deus Gusmão Junior\",\"email_representante\":\"josuegusmao19@gmail.com\",\"id\":\"55\",\"data_hora\":\"20/08/2026 16:47\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=55\",\"nome\":\"Josue de Deus Gusmão Junior\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-20 16:47:30'),
(12, 'inscricao_admin', 7, 'falha', '[]', 'Nova adesão — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"Stem Vision\",\"razao_social\":\"\",\"cnpj\":\"\",\"representante\":\"Tania Martin Guilherme\",\"email_representante\":\"taniamartinguilherme@gmail.com\",\"id\":\"56\",\"data_hora\":\"21/08/2026 14:46\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=56\",\"nome\":\"Tania Martin Guilherme\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-21 14:46:34'),
(13, 'inscricao_representante_supera', 8, 'enviado', '[{\"email\":\"taniamartinguilherme@gmail.com\",\"nome\":\"Tania Martin Guilherme\"}]', 'Recebemos o interesse da Stem Vision no Polo da Saúde', NULL, '{\"empresa\":\"Stem Vision\",\"razao_social\":\"\",\"cnpj\":\"\",\"representante\":\"Tania Martin Guilherme\",\"email_representante\":\"taniamartinguilherme@gmail.com\",\"id\":\"56\",\"data_hora\":\"21/08/2026 14:46\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=56\",\"nome\":\"Tania Martin Guilherme\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-21 14:46:35'),
(14, 'inscricao_admin', 7, 'falha', '[]', 'Nova adesão — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"VesCell\",\"razao_social\":\"\",\"cnpj\":\"65.864.007/0001-05\",\"representante\":\"Waldir César Ferreira de Oliveira\",\"email_representante\":\"oliveiraswaldir@gmail.com\",\"id\":\"57\",\"data_hora\":\"21/08/2026 14:47\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=57\",\"nome\":\"Waldir César Ferreira de Oliveira\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-21 14:47:21'),
(15, 'inscricao_representante_supera', 8, 'enviado', '[{\"email\":\"oliveiraswaldir@gmail.com\",\"nome\":\"Waldir César Ferreira de Oliveira\"}]', 'Recebemos o interesse da VesCell no Polo da Saúde', NULL, '{\"empresa\":\"VesCell\",\"razao_social\":\"\",\"cnpj\":\"65.864.007/0001-05\",\"representante\":\"Waldir César Ferreira de Oliveira\",\"email_representante\":\"oliveiraswaldir@gmail.com\",\"id\":\"57\",\"data_hora\":\"21/08/2026 14:47\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=57\",\"nome\":\"Waldir César Ferreira de Oliveira\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-21 14:47:21'),
(16, 'inscricao_admin', 7, 'falha', '[]', 'Nova adesão — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"Fetal 3D\",\"razao_social\":\"\",\"cnpj\":\"59.765.069/0001-59\",\"representante\":\"Javier Lecca Espinoza\",\"email_representante\":\"javierlecca19kindle@gmail.com\",\"id\":\"58\",\"data_hora\":\"28/08/2026 09:47\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=58\",\"nome\":\"Javier Lecca Espinoza\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-28 09:47:03'),
(17, 'inscricao_representante_supera', 8, 'enviado', '[{\"email\":\"javierlecca19kindle@gmail.com\",\"nome\":\"Javier Lecca Espinoza\"}]', 'Recebemos o interesse da Fetal 3D no Polo da Saúde', NULL, '{\"empresa\":\"Fetal 3D\",\"razao_social\":\"\",\"cnpj\":\"59.765.069/0001-59\",\"representante\":\"Javier Lecca Espinoza\",\"email_representante\":\"javierlecca19kindle@gmail.com\",\"id\":\"58\",\"data_hora\":\"28/08/2026 09:47\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=58\",\"nome\":\"Javier Lecca Espinoza\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-28 09:47:03'),
(18, 'inscricao_admin', 7, 'falha', '[]', 'Nova adesão — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"Alma Tropical\",\"razao_social\":\"\",\"cnpj\":\"43.371.206/0001-30\",\"representante\":\"Tatiane Piazza Martins da Silva\",\"email_representante\":\"atendimento@almatropical.com.br\",\"id\":\"59\",\"data_hora\":\"29/08/2026 09:43\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=59\",\"nome\":\"Tatiane Piazza Martins da Silva\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-29 09:43:31'),
(19, 'inscricao_representante_supera', 8, 'enviado', '[{\"email\":\"atendimento@almatropical.com.br\",\"nome\":\"Tatiane Piazza Martins da Silva\"}]', 'Recebemos o interesse da Alma Tropical no Polo da Saúde', NULL, '{\"empresa\":\"Alma Tropical\",\"razao_social\":\"\",\"cnpj\":\"43.371.206/0001-30\",\"representante\":\"Tatiane Piazza Martins da Silva\",\"email_representante\":\"atendimento@almatropical.com.br\",\"id\":\"59\",\"data_hora\":\"29/08/2026 09:43\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=59\",\"nome\":\"Tatiane Piazza Martins da Silva\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-08-29 09:43:32'),
(20, 'inscricao_admin', 7, 'falha', '[]', 'Nova adesão — {{empresa}}', 'Nenhum destinatário ativo encontrado para o template.', '{\"empresa\":\"GIGANTE PRODUTOS MEDICOS\",\"razao_social\":\"\",\"cnpj\":\"62.413.869/0001-15\",\"representante\":\"ERICA VERNILE PEREIRA VEZONO\",\"email_representante\":\"erica@gigante.com.br\",\"id\":\"60\",\"data_hora\":\"09/09/2026 16:14\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=60\",\"nome\":\"ERICA VERNILE PEREIRA VEZONO\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-09-09 16:14:38'),
(21, 'inscricao_representante_externa', 9, 'enviado', '[{\"email\":\"erica@gigante.com.br\",\"nome\":\"ERICA VERNILE PEREIRA VEZONO\"}]', 'Recebemos o interesse da GIGANTE PRODUTOS MEDICOS no Polo da Saúde', NULL, '{\"empresa\":\"GIGANTE PRODUTOS MEDICOS\",\"razao_social\":\"\",\"cnpj\":\"62.413.869/0001-15\",\"representante\":\"ERICA VERNILE PEREIRA VEZONO\",\"email_representante\":\"erica@gigante.com.br\",\"id\":\"60\",\"data_hora\":\"09/09/2026 16:14\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=60\",\"nome\":\"ERICA VERNILE PEREIRA VEZONO\",\"link_regimento\":\"https://www.polodasauderp.com.br/regimento\"}', '2026-09-09 16:14:39'),
(22, 'master_conferencia_aprovada_juridico', 14, 'falha', '[{\"email\":\"fredfernandes@alumni.usp.br\",\"nome\":\"Fred USP\"},{\"email\":\"fredfilho.consultoria@gmail.com\",\"nome\":\"teste\"},{\"email\":\"fredfilhopva@gmail.com\",\"nome\":\"Tila Tequila\"}]', 'Nova empresa para contrato — {{empresa}}', 'Class \"PHPMailer\\PHPMailer\\PHPMailer\" not found', '{\"empresa\":\"empresa fora supera teste\",\"razao_social\":\"rENGATA E VAI ENSINO EM ESTRATEGIA LTDA\",\"cnpj\":\"45160729000163\",\"usuario\":\"Fred Fernandes\",\"data_hora\":\"14/09/2026 13:39\",\"link\":\"https://www.polodasauderp.com.br/login/modulos/juridico/\"}', '2026-09-14 13:39:49'),
(23, 'supera_termo_gerado_representante', 17, 'enviado', '[{\"email\":\"fredfilhopva@gmail.com\",\"nome\":\"asfasdfasdf\"}]', 'Termo de Adesão — Polo da Saúde', NULL, '{\"nome\":\"asfasdfasdf\",\"empresa\":\"testsetseaset\",\"data_hora\":\"14/09/2026 13:41\"}', '2026-09-14 13:41:25'),
(24, 'supera_conferencia_aprovada', NULL, 'ignorado', '[]', NULL, 'Nenhum template ativo configurado para o evento.', '{\"empresa\":\"testsetseaset\",\"cnpj\":\"00394460005887\",\"usuario\":\"Sistema\",\"data_hora\":\"14/09/2026 13:41\",\"link\":\"https://www.polodasauderp.com.br/login/admin/master_cadastro_editar.php?id=53\"}', '2026-09-14 13:41:25');

-- --------------------------------------------------------

--
-- Estrutura para tabela `email_eventos`
--

CREATE TABLE `email_eventos` (
  `codigo` varchar(80) NOT NULL,
  `nome` varchar(180) NOT NULL,
  `descricao` text NOT NULL,
  `destinatario_automatico_nome` varchar(180) DEFAULT NULL,
  `destinatario_automatico_descricao` text DEFAULT NULL,
  `variaveis_json` longtext NOT NULL,
  `destinatario_padrao` enum('grupos','contexto','grupos_contexto') NOT NULL DEFAULT 'grupos',
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `email_eventos`
--

INSERT INTO `email_eventos` (`codigo`, `nome`, `descricao`, `destinatario_automatico_nome`, `destinatario_automatico_descricao`, `variaveis_json`, `destinatario_padrao`, `ativo`, `criado_em`, `atualizado_em`) VALUES
('ct_empresa_desabilitada', 'Empresa retirada do CT', 'Disparado quando o Master altera CT de 1 para 0.', NULL, NULL, '[\"empresa\", \"cnpj\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('ct_empresa_habilitada', 'Empresa habilitada para o CT', 'Disparado quando o Master altera CT de 0 para 1.', NULL, NULL, '[\"empresa\", \"cnpj\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('ct_servico_registrado', 'Serviço do CT registrado', 'Disparado após o registro bem-sucedido de um serviço.', NULL, NULL, '[\"empresa\", \"tipo_servico\", \"data_servico\", \"valor_tabela\", \"valor_cobrado\", \"economia\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('empresa_ativada', 'Empresa ativada', 'Disparado quando o Master altera ativo de 0 para 1.', NULL, NULL, '[\"empresa\", \"cnpj\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('empresa_desativada', 'Empresa desativada', 'Disparado quando o Master altera ativo de 1 para 0.', NULL, NULL, '[\"empresa\", \"cnpj\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('inscricao_admin', 'Nova inscrição — administração', 'Disparado quando o formulário /aderir é concluído; avisa os grupos administrativos.', NULL, NULL, '[\"empresa\", \"razao_social\", \"cnpj\", \"representante\", \"email_representante\", \"id\", \"link\", \"data_hora\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('inscricao_representante_externa', 'Confirmação de inscrição — empresa externa', 'Disparado ao representante legal após inscrição de empresa não vinculada ao SUPERA.', 'Representante legal da empresa', 'Utiliza o endereço informado no campo rep_email da inscrição.', '[\"nome\", \"empresa\", \"link_regimento\"]', 'contexto', 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
('inscricao_representante_supera', 'Confirmação de inscrição — empresa SUPERA', 'Disparado ao representante legal após inscrição de empresa vinculada ao SUPERA.', 'Representante legal da empresa', 'Utiliza o endereço informado no campo rep_email da inscrição.', '[\"nome\", \"empresa\", \"link_regimento\"]', 'contexto', 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
('juridico_contrato_gerado', 'Contrato jurídico gerado', 'Disparado após gerar e salvar o contrato; envia os PDFs ao Jurídico.', NULL, NULL, '[\"empresa\", \"numero_contrato\", \"data_contrato\", \"usuario\", \"data_hora\", \"dados_empresa\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('juridico_enviado_solar', 'Processo enviado ao Solar', 'Disparado após registrar o número do processo Solar.', NULL, NULL, '[\"empresa\", \"numero_contrato\", \"numero_processo\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('juridico_processo_finalizado', 'Processo Solar finalizado', 'Disparado após anexar o PDF final do processo Solar.', NULL, NULL, '[\"empresa\", \"numero_contrato\", \"numero_processo\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('master_conferencia_aprovada_juridico', 'Master encaminhou ao Jurídico', 'Disparado quando o Master marca dados conferidos para empresa externa.', NULL, NULL, '[\"empresa\", \"razao_social\", \"cnpj\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('master_conferencia_aprovada_supera', 'Master encaminhou à Conferência SUPERA', 'Disparado quando o Master marca dados conferidos para empresa SUPERA.', NULL, NULL, '[\"empresa\", \"razao_social\", \"cnpj\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('master_conferencia_irregular', 'Master identificou pendência', 'Disparado quando o Master marca CNPJ não conferente ou informa motivo de rejeição.', NULL, NULL, '[\"empresa\", \"cnpj\", \"motivo\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('recuperacao_senha', 'Recuperação de senha', 'Disparado quando um usuário solicita redefinição de senha.', 'Usuário que solicitou a recuperação', 'Utiliza o e-mail do usuário que solicitou a redefinição da senha.', '[\"nome\", \"link\", \"validade_minutos\"]', 'contexto', 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
('supera_conferencia_aprovada', 'Conferência SUPERA aprovada', 'Disparado internamente quando o termo SUPERA é gerado.', NULL, NULL, '[\"empresa\", \"cnpj\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('supera_conferencia_irregular', 'Conferência SUPERA identificou irregularidade', 'Disparado quando a Conferência SUPERA rejeita vínculo ou área da saúde.', NULL, NULL, '[\"empresa\", \"cnpj\", \"motivo\", \"usuario\", \"data_hora\", \"link\"]', 'grupos', 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
('supera_termo_gerado_representante', 'Termo SUPERA gerado', 'Disparado quando o termo de adesão é gerado; enviado ao representante legal com PDF.', 'Representante legal da empresa', 'Utiliza o endereço informado no campo rep_email da inscrição.', '[\"nome\", \"empresa\", \"data_hora\"]', 'contexto', 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
('suporte_solicitado', 'Solicitação de suporte', 'Disparado pelo formulário de suporte da área restrita.', 'Equipe de suporte do Polo da Saúde', 'Utiliza o endereço de suporte definido no config_polo.php.', '[\"email\", \"celular\", \"mensagem\", \"data_hora\"]', 'contexto', 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
('usuario_primeiro_acesso', 'Convite de primeiro acesso', 'Disparado na criação ou reenvio de convite de usuário.', 'Usuário que está sendo convidado', 'Utiliza o e-mail do usuário cadastrado em auth_usuarios.', '[\"nome\", \"link\", \"validade_horas\"]', 'contexto', 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07');

-- --------------------------------------------------------

--
-- Estrutura para tabela `email_templates`
--

CREATE TABLE `email_templates` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `tipo_gatilho` varchar(50) NOT NULL,
  `assunto` varchar(255) NOT NULL,
  `conteudo_html` longtext NOT NULL,
  `grupos_destinatarios` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`grupos_destinatarios`)),
  `destinatario_tipo` enum('grupos','contexto','grupos_contexto') NOT NULL DEFAULT 'grupos',
  `enviar_destinatario_automatico` tinyint(1) NOT NULL DEFAULT 0,
  `enviar_masters` tinyint(1) NOT NULL DEFAULT 0,
  `ativo` tinyint(1) DEFAULT 1,
  `criado_em` timestamp NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `email_templates`
--

INSERT INTO `email_templates` (`id`, `nome`, `descricao`, `tipo_gatilho`, `assunto`, `conteudo_html`, `grupos_destinatarios`, `destinatario_tipo`, `enviar_destinatario_automatico`, `enviar_masters`, `ativo`, `criado_em`, `atualizado_em`) VALUES
(1, 'Inconsistência Conferência SUPERA', 'Aviso de inconsistência de dados em cadastro de empresas', 'fesa', 'Inconsistência em dados de empresa cadastrada no Polo da Saúde', 'undefined teste', '[\"Centro de Tecnologia\",\"Conferência SUPERA\"]', 'grupos', 0, 0, 1, '2026-07-08 16:48:05', '2026-07-27 04:48:23'),
(2, 'nova_inscricao_supera', 'Enviado quando uma empresa se inscreve marcando que é vinculada ao SUPERA', 'inscricao_supera', 'Nova inscrição de empresa vinculada ao SUPERA no Polo da Saúde', 'undefined', '[\"Administrativo\"]', 'grupos', 0, 0, 1, '2026-07-08 17:54:44', '2026-07-08 18:02:13'),
(3, 'nova_inscricao_nao_supera', 'Enviado quando uma empresa se inscreve marcando que NÃO é vinculada ao SUPERA', 'inscricao_nao_supera', 'Nova inscrição de empresa no Polo da Saúde', 'undefined', '[\"Administrativo\"]', 'grupos', 0, 0, 1, '2026-07-08 17:54:44', '2026-07-08 18:02:19'),
(4, 'irregularidade_conferencia', 'Enviado quando uma empresa apresenta irregularidade na Conferência SUPERAd', 'master_conferencia_irregular', 'Aviso: Irregularidade na inscrição de {{nome_fantasia}}', 'undefined\r\ntestsetass', '[\"Conferência SUPERA\"]', 'grupos', 0, 0, 1, '2026-07-08 17:54:44', '2026-08-05 18:40:37'),
(5, 'Contrato assinado recebido', 'Avisa os Masters quando o Jurídico inclui o contrato assinado', 'juridico_processo_finalizado', 'Contrato assinado recebido — {{empresa}}', '<p>O contrato <strong>{{numero_contrato}}</strong> da empresa <strong>{{empresa}}</strong> foi anexado.</p><p><a href=\"{{link}}\">Abrir o processo</a></p>ffffffffffffffffff', '[\"Centro de Tecnologia\"]', 'grupos', 0, 0, 1, '2026-07-27 02:51:11', '2026-08-05 18:41:40'),
(6, 'Contrato jurídico gerado', 'Enviado ao grupo Jurídico com contrato, documentos cadastrais e dados para o Solar.', 'juridico_contrato_gerado', 'Contrato {{numero_contrato}} gerado — {{empresa}}', '<p>Foi gerado o contrato <strong>{{numero_contrato}}</strong> da empresa <strong>{{empresa}}</strong>.</p><p>Gerado por {{usuario}}, em {{data_hora}}.</p><p>O contrato, o contrato social e o documento do responsável legal seguem anexos para inserção no Solar.</p><h3>Dados para preenchimento no Solar</h3><pre style=\"white-space:pre-wrap;font-family:Verdana,Arial,sans-serif\">{{dados_empresa}}</pre><p><a href=\"{{link}}\">Abrir processo jurídico</a></p>', '[\"Jurídico\"]', 'grupos', 0, 0, 1, '2026-07-28 18:14:20', '2026-07-28 18:14:20'),
(7, 'Nova inscrição — Administração', 'Avisa os Masters sobre uma nova inscrição.', 'inscricao_admin', 'Nova adesão — {{empresa}}', '<p>Foi realizada uma nova inscrição.</p><p><strong>Empresa:</strong> {{empresa}}<br><strong>Razão social:</strong> {{razao_social}}<br><strong>CNPJ:</strong> {{cnpj}}<br><strong>Representante:</strong> {{representante}}<br><strong>E-mail:</strong> {{email_representante}}<br><strong>ID:</strong> {{id}}</p><p><a href=\"{{link}}\">Abrir cadastro</a></p>', '[\"Master\"]', 'grupos', 0, 0, 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
(8, 'Confirmação — SUPERA', 'Confirma a inscrição ao representante de empresa SUPERA.', 'inscricao_representante_supera', 'Recebemos o interesse da {{empresa}} no Polo da Saúde', '<p>Olá, <strong>{{nome}}</strong>,</p><p>Ficamos muito satisfeitos com o interesse da <strong>{{empresa}}</strong> em participar do Polo da Saúde.</p><p>Os dados informados, a situação de vínculo com o SUPERA Parque e os requisitos previstos no Regimento estão sendo analisados.</p><p>Se estiver tudo certo, o próximo e-mail será enviado com o Termo de Adesão e as orientações para assinatura.</p>', '[]', 'contexto', 1, 0, 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
(9, 'Confirmação — Empresa externa', 'Confirma a inscrição ao representante de empresa externa.', 'inscricao_representante_externa', 'Recebemos o interesse da {{empresa}} no Polo da Saúde', '<p>Olá, <strong>{{nome}}</strong>,</p><p>Ficamos muito satisfeitos com o interesse da <strong>{{empresa}}</strong> em participar do Polo da Saúde.</p><p>Os dados, documentos e requisitos previstos no Regimento serão conferidos.</p><p>Se estiver tudo certo, o Departamento Jurídico elaborará o contrato e o documento será encaminhado para assinatura pelo Solar BPM.</p>', '[]', 'contexto', 1, 0, 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
(10, 'Convite de primeiro acesso', 'Envia o link inicial ao usuário.', 'usuario_primeiro_acesso', 'Seu acesso à área restrita do Polo da Saúde', '<p>Olá, <strong>{{nome}}</strong>,</p><p>Seu acesso foi criado. Use o link abaixo para definir sua senha:</p><p><a href=\"{{link}}\">Criar senha e acessar</a></p><p>O link é válido por {{validade_horas}} horas.</p>', '[]', 'contexto', 1, 0, 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
(11, 'Recuperação de senha', 'Envia link de redefinição.', 'recuperacao_senha', 'Redefinição de senha — Polo da Saúde', '<p>Olá, <strong>{{nome}}</strong>,</p><p>Recebemos uma solicitação para redefinir sua senha.</p><p><a href=\"{{link}}\">Criar nova senha</a></p><p>O link expira em {{validade_minutos}} minutos.</p><p>Se você não solicitou a alteração, ignore esta mensagem.</p>', '[]', 'contexto', 1, 0, 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
(12, 'Solicitação de suporte', 'Encaminha o formulário de suporte.', 'suporte_solicitado', 'Suporte — Área Restrita · Polo da Saúde', '<p>Nova solicitação de suporte.</p><p><strong>E-mail:</strong> {{email}}<br><strong>Celular:</strong> {{celular}}<br><strong>Data:</strong> {{data_hora}}</p><p><strong>Mensagem:</strong><br>{{mensagem}}</p>', '[]', 'contexto', 1, 0, 1, '2026-08-05 17:40:25', '2026-08-06 17:30:07'),
(13, 'ok Master encaminhou ao SUPERA', 'Avisa a Conferência SUPERA.', 'master_conferencia_aprovada_supera', 'Nova inscrição para Conferência SUPERA — {{empresa}}', '<p>A empresa <strong>{{empresa}}</strong> fez sua inscrição no Polo da Saúde e foi feita a conferência preliminar de seus dados.</p><p><a href=\"{{link}}\">Por gentileza, acesse a Conferência SUPERA para validar as informações e gerar o termo de adesão</a></p><p>Mensagem gerada pelo sistema automatizado do Polo da Saúde em {{data_hora}}.</p>', '[1,8]', 'grupos', 0, 0, 1, '2026-08-05 17:40:25', '2026-08-06 17:17:03'),
(14, 'Master encaminhou ao Jurídico', 'Avisa o Jurídico.', 'master_conferencia_aprovada_juridico', 'Nova empresa para contrato — {{empresa}}', '<p>Os dados da empresa <strong>{{empresa}}</strong> foram conferidos pelo Master.</p><p><a href=\"{{link}}\">Abrir módulo Jurídico</a></p>ffffffffff', '[\"Jurídico\"]', 'grupos', 0, 0, 1, '2026-08-05 17:40:25', '2026-08-05 18:42:11'),
(15, 'Pendência identificada pelo Master', 'Avisa os Masters sobre pendência.', 'master_conferencia_irregular', 'Pendência na inscrição — {{empresa}}', '<p>Foi identificada uma pendência na inscrição de <strong>{{empresa}}</strong>.</p><p><strong>Motivo:</strong> {{motivo}}</p><p><a href=\"{{link}}\">Abrir cadastro</a></p>', '[\"Master\"]', 'grupos', 0, 0, 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
(16, 'Irregularidade SUPERA', 'Avisa os Masters sobre irregularidade.', 'supera_conferencia_irregular', 'Irregularidade na Conferência SUPERA — {{empresa}}', '<p>A Conferência SUPERA identificou irregularidade em <strong>{{empresa}}</strong>.</p><p><strong>Motivo:</strong> {{motivo}}</p><p><a href=\"{{link}}\">Abrir cadastro Master</a></p>', '[\"Master\"]', 'grupos', 0, 0, 1, '2026-08-05 17:40:25', '2026-08-05 17:40:25'),
(17, 'Termo SUPERA ao representante', 'Envia o termo de adesão em PDF.', 'supera_termo_gerado_representante', 'Termo de Adesão — Polo da Saúde', '<p>Olá, <strong>{{nome}}</strong>,</p><p>É com muita alegria que damos as boas-vindas à <strong>{{empresa}}</strong> ao Polo da Saúde da Região Metropolitana de Ribeirão Preto!</p><p>Enviamos em anexo o Termo de Adesão. Pedimos a gentileza de que o representante legal da empresa assine o documento por meio da assinatura Gov.br e retorne o contrato assinado para o e-mail <strong>mailto:polo@polodasauderp.com.br</strong>.</p><p>Estamos à inteira disposição para esclarecer qualquer dúvida que possa surgir.</p><p>Atenciosamente,</p><br><br>', '[1]', 'grupos_contexto', 1, 1, 1, '2026-08-05 17:40:25', '2026-09-14 16:53:26'),
(18, 'Serviço do CT registrado', 'Avisa Masters sobre novo serviço.', 'ct_servico_registrado', 'Serviço do CT registrado — {{empresa}}', '<p>Foi registrado um serviço do Centro de Tecnologia.</p><p><strong>Empresa:</strong> {{empresa}}<br><strong>Serviço:</strong> {{tipo_servico}}<br><strong>Data:</strong> {{data_servico}}<br><strong>Valor de tabela:</strong> {{valor_tabela}}<br><strong>Valor cobrado:</strong> {{valor_cobrado}}<br><strong>Economia:</strong> {{economia}}</p><p><a href=\"{{link}}\">Abrir histórico</a></p>', '[\"Master\"]', 'grupos', 0, 0, 1, '2026-08-05 17:40:25', '2026-08-05 18:39:18'),
(19, 'ok Empresa habilitada para o CT', 'Disparado quando uma empresa é marcada como habilitada para o Centro de Tecnologia', 'ct_empresa_habilitada', 'Empresa {{empresa}} habilitada para desconto pelo Polo da Saúde', '<p>Prezados responsáveis pelo Centro de Tecnologia.</p>\r\n\r\n<p>Comunicamos que a empresa {{empresa}}, inscrita no CNPJ sob o número {{cnpj}} fez sua adesão ao Polo da Saúde e está habilitada a receber o desconto de 10% (dez por cento) sobre os serviços realizados no Centro de Tecnologia.</p>\r\n\r\n<p>Mensagem gerada pelo sistema automatizado do Polo da Saúde em {{data_hora}}.</p>', '[1,4]', 'grupos', 0, 0, 1, '2026-08-06 16:57:48', '2026-08-06 17:13:50'),
(20, 'ok Empresa retirada do CT', 'Disparado quando a empresa é desmarcada como habilitada para os descontos do CT', 'ct_empresa_desabilitada', 'Empresa {{empresa}} NÃO está habilitada para desconto pelo Polo da Saúde', '<p>Prezados responsáveis pelo Centro de Tecnologia.</p>\r\n\r\n<p>Comunicamos que a empresa {{empresa}}, inscrita no CNPJ sob o número {{cnpj}} <strong>não está mais habilitada a receber desconto</strong> sobre os serviços do CT em virtude de irregularidade perante o Polo da Saúde.</p>\r\n\r\n<p>Mensagem gerada pelo sistema automatizado do Polo da Saúde em {{data_hora}}.</p>', '[1,4]', 'grupos', 0, 0, 1, '2026-08-06 17:10:11', '2026-08-06 17:13:59');

-- --------------------------------------------------------

--
-- Estrutura para tabela `email_template_grupos`
--

CREATE TABLE `email_template_grupos` (
  `template_id` int(10) UNSIGNED NOT NULL,
  `grupo_id` int(10) UNSIGNED NOT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `email_template_grupos`
--

INSERT INTO `email_template_grupos` (`template_id`, `grupo_id`, `criado_em`) VALUES
(1, 4, '2026-08-06 13:27:42'),
(1, 8, '2026-08-06 13:27:42'),
(2, 1, '2026-08-06 13:27:42'),
(3, 1, '2026-08-06 13:27:42'),
(4, 8, '2026-08-06 13:27:42'),
(5, 4, '2026-08-06 13:27:42'),
(6, 3, '2026-08-06 13:27:42'),
(13, 1, '2026-08-06 14:17:03'),
(13, 8, '2026-08-06 14:17:03'),
(14, 3, '2026-08-06 13:27:42'),
(17, 1, '2026-09-14 13:53:26'),
(19, 1, '2026-08-06 14:13:50'),
(19, 4, '2026-08-06 14:13:50'),
(20, 1, '2026-08-06 14:13:59'),
(20, 4, '2026-08-06 14:13:59');

-- --------------------------------------------------------

--
-- Estrutura para tabela `inscricao_historico`
--

CREATE TABLE `inscricao_historico` (
  `id` int(10) UNSIGNED NOT NULL,
  `empresa_id` int(10) UNSIGNED NOT NULL,
  `evento` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `dados_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_json`)),
  `usuario_id` int(10) UNSIGNED DEFAULT NULL,
  `criado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `juridico_contratos`
--

CREATE TABLE `juridico_contratos` (
  `id` int(10) UNSIGNED NOT NULL,
  `empresa_id` int(10) UNSIGNED NOT NULL,
  `numero_contrato` varchar(50) DEFAULT NULL,
  `numero_processo` varchar(100) DEFAULT NULL,
  `data_contrato` date DEFAULT NULL,
  `data_geracao_pdf` datetime DEFAULT NULL,
  `data_envio_solar` datetime DEFAULT NULL,
  `data_assinatura_solar` date DEFAULT NULL,
  `arquivo_pdf` varchar(255) DEFAULT NULL,
  `arquivo_processo_solar` varchar(255) DEFAULT NULL,
  `data_conclusao` datetime DEFAULT NULL,
  `versao_atual` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `drive_file_id_atual` varchar(255) DEFAULT NULL,
  `drive_url_atual` varchar(500) DEFAULT NULL,
  `data_assinatura_empresa` date DEFAULT NULL,
  `data_assinatura_fipase` date DEFAULT NULL,
  `status` enum('aguardando_juridico','rascunho','gerado','enviado','enviado_solar','assinado_empresa','assinado_fipase','assinado','concluido','cancelado') NOT NULL DEFAULT 'rascunho',
  `observacoes` text DEFAULT NULL,
  `criado_por` int(10) UNSIGNED DEFAULT NULL,
  `atualizado_por` int(10) UNSIGNED DEFAULT NULL,
  `criado_em` timestamp NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `juridico_contratos_versoes`
--

CREATE TABLE `juridico_contratos_versoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `contrato_id` int(10) UNSIGNED NOT NULL,
  `empresa_id` int(10) UNSIGNED NOT NULL,
  `numero_versao` int(10) UNSIGNED NOT NULL,
  `numero_contrato` varchar(50) NOT NULL,
  `data_contrato` date NOT NULL,
  `template_documento_id` varchar(150) NOT NULL,
  `plano_codigo` varchar(20) DEFAULT NULL,
  `plano_descricao` varchar(50) DEFAULT NULL,
  `dados_documento_json` longtext NOT NULL,
  `nome_arquivo_pdf` varchar(255) NOT NULL,
  `caminho_arquivo_local` varchar(500) DEFAULT NULL,
  `drive_file_id` varchar(255) DEFAULT NULL,
  `drive_url` varchar(500) DEFAULT NULL,
  `hash_sha256` char(64) DEFAULT NULL,
  `motivo_regeneracao` text DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'gerado',
  `erro_detalhes` text DEFAULT NULL,
  `gerado_por` int(10) UNSIGNED NOT NULL,
  `gerado_em` datetime NOT NULL DEFAULT current_timestamp(),
  `email_juridico_enviado_em` datetime DEFAULT NULL,
  `email_destinatarios` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `kanban_movimentacoes`
--

CREATE TABLE `kanban_movimentacoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `empresa_id` int(10) UNSIGNED NOT NULL,
  `coluna_anterior` varchar(40) DEFAULT NULL,
  `coluna_nova` varchar(40) NOT NULL,
  `movimentado_por` int(10) UNSIGNED DEFAULT NULL,
  `origem` varchar(80) DEFAULT NULL,
  `movimentado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `kanban_movimentacoes`
--

INSERT INTO `kanban_movimentacoes` (`id`, `empresa_id`, `coluna_anterior`, `coluna_nova`, `movimentado_por`, `origem`, `movimentado_em`) VALUES
(37, 4, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(38, 5, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(39, 6, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(40, 7, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(41, 8, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(42, 9, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(43, 10, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(44, 11, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(45, 12, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(46, 13, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(47, 14, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(48, 15, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(49, 16, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(50, 22, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(51, 23, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(52, 24, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(53, 25, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(54, 29, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(55, 34, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(56, 35, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(57, 36, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(58, 37, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(59, 38, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(60, 39, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(61, 40, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(62, 41, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(63, 42, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(64, 43, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(65, 44, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(66, 45, NULL, 'concluido', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(67, 46, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(68, 47, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(69, 48, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(70, 49, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(71, 50, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(72, 51, NULL, 'juridico', 1, 'visualizacao_kanban', '2026-08-04 16:09:15'),
(73, 45, 'concluido', 'juridico', 1, 'visualizacao_kanban', '2026-08-05 13:16:14'),
(74, 52, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-05 15:37:56'),
(75, 53, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-05 15:37:56'),
(76, 54, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-08-05 15:37:56'),
(77, 55, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-09-14 13:37:12'),
(78, 56, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-09-14 13:37:12'),
(79, 57, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-09-14 13:37:12'),
(80, 58, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-09-14 13:37:12'),
(81, 59, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-09-14 13:37:12'),
(82, 60, NULL, 'validacao', 1, 'visualizacao_kanban', '2026-09-14 13:37:12');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `auth_auditoria`
--
ALTER TABLE `auth_auditoria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `auth_convites`
--
ALTER TABLE `auth_convites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_convite_token` (`token`),
  ADD KEY `fk_convite_usuario` (`usuario_id`);

--
-- Índices de tabela `auth_grupos`
--
ALTER TABLE `auth_grupos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `idx_nome_grupo` (`nome`);

--
-- Índices de tabela `auth_grupo_permissoes`
--
ALTER TABLE `auth_grupo_permissoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_grupo_modulo` (`grupo_id`,`modulo_id`),
  ADD KEY `idx_gp_modulo` (`modulo_id`);

--
-- Índices de tabela `auth_modulos`
--
ALTER TABLE `auth_modulos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_modulo_slug` (`slug`);

--
-- Índices de tabela `auth_sessoes`
--
ALTER TABLE `auth_sessoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_sessao_sid` (`session_id`),
  ADD KEY `fk_sessao_usuario` (`usuario_id`);

--
-- Índices de tabela `auth_tokens_recuperacao`
--
ALTER TABLE `auth_tokens_recuperacao`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_token` (`token`),
  ADD KEY `fk_token_usuario` (`usuario_id`);

--
-- Índices de tabela `auth_usuarios`
--
ALTER TABLE `auth_usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_usuario_email` (`email`),
  ADD UNIQUE KEY `uk_usuario_googleid` (`google_id`);

--
-- Índices de tabela `auth_usuarios_grupos`
--
ALTER TABLE `auth_usuarios_grupos`
  ADD PRIMARY KEY (`usuario_id`,`grupo_id`),
  ADD KEY `grupo_id` (`grupo_id`);

--
-- Índices de tabela `conferencia_supera`
--
ALTER TABLE `conferencia_supera`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_empresa_id` (`empresa_id`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `ct_servicos`
--
ALTER TABLE `ct_servicos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_empresa_id` (`empresa_id`),
  ADD KEY `idx_data_servico` (`data_servico`);

--
-- Índices de tabela `email_envios_historico`
--
ALTER TABLE `email_envios_historico`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_email_hist_evento` (`evento_codigo`),
  ADD KEY `idx_email_hist_status` (`status`),
  ADD KEY `idx_email_hist_criado` (`criado_em`);

--
-- Índices de tabela `email_eventos`
--
ALTER TABLE `email_eventos`
  ADD PRIMARY KEY (`codigo`);

--
-- Índices de tabela `email_templates`
--
ALTER TABLE `email_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`),
  ADD UNIQUE KEY `idx_nome_template` (`nome`);

--
-- Índices de tabela `email_template_grupos`
--
ALTER TABLE `email_template_grupos`
  ADD PRIMARY KEY (`template_id`,`grupo_id`),
  ADD KEY `idx_email_tpl_grupo` (`grupo_id`);

--
-- Índices de tabela `inscricao_historico`
--
ALTER TABLE `inscricao_historico`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_empresa_id` (`empresa_id`),
  ADD KEY `idx_evento` (`evento`),
  ADD KEY `idx_empresa_evento` (`empresa_id`,`evento`),
  ADD KEY `idx_criado` (`criado_em`);

--
-- Índices de tabela `juridico_contratos`
--
ALTER TABLE `juridico_contratos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_juridico_empresa` (`empresa_id`),
  ADD KEY `idx_empresa_id` (`empresa_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_juridico_empresa` (`empresa_id`),
  ADD KEY `idx_juridico_status` (`status`),
  ADD KEY `idx_juridico_numero` (`numero_contrato`),
  ADD KEY `idx_juridico_processo` (`numero_processo`),
  ADD KEY `idx_juridico_data_contrato` (`data_contrato`);

--
-- Índices de tabela `juridico_contratos_versoes`
--
ALTER TABLE `juridico_contratos_versoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_contrato_versao` (`contrato_id`,`numero_versao`),
  ADD KEY `idx_versao_empresa` (`empresa_id`),
  ADD KEY `idx_versao_contrato` (`contrato_id`),
  ADD KEY `idx_versao_numero_contrato` (`numero_contrato`),
  ADD KEY `idx_versao_gerado_em` (`gerado_em`),
  ADD KEY `idx_versao_status` (`status`);

--
-- Índices de tabela `kanban_movimentacoes`
--
ALTER TABLE `kanban_movimentacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_kanban_empresa` (`empresa_id`),
  ADD KEY `idx_kanban_coluna` (`coluna_nova`),
  ADD KEY `idx_kanban_movimentado_em` (`movimentado_em`),
  ADD KEY `idx_kanban_empresa_data` (`empresa_id`,`movimentado_em`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `auth_auditoria`
--
ALTER TABLE `auth_auditoria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1337;

--
-- AUTO_INCREMENT de tabela `auth_convites`
--
ALTER TABLE `auth_convites`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `auth_grupos`
--
ALTER TABLE `auth_grupos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `auth_grupo_permissoes`
--
ALTER TABLE `auth_grupo_permissoes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de tabela `auth_modulos`
--
ALTER TABLE `auth_modulos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `auth_sessoes`
--
ALTER TABLE `auth_sessoes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT de tabela `auth_tokens_recuperacao`
--
ALTER TABLE `auth_tokens_recuperacao`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `auth_usuarios`
--
ALTER TABLE `auth_usuarios`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `conferencia_supera`
--
ALTER TABLE `conferencia_supera`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ct_servicos`
--
ALTER TABLE `ct_servicos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `email_envios_historico`
--
ALTER TABLE `email_envios_historico`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de tabela `email_templates`
--
ALTER TABLE `email_templates`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de tabela `inscricao_historico`
--
ALTER TABLE `inscricao_historico`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `juridico_contratos`
--
ALTER TABLE `juridico_contratos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `juridico_contratos_versoes`
--
ALTER TABLE `juridico_contratos_versoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `kanban_movimentacoes`
--
ALTER TABLE `kanban_movimentacoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `auth_auditoria`
--
ALTER TABLE `auth_auditoria`
  ADD CONSTRAINT `auth_auditoria_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `auth_usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `auth_convites`
--
ALTER TABLE `auth_convites`
  ADD CONSTRAINT `fk_convite_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `auth_usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `auth_grupo_permissoes`
--
ALTER TABLE `auth_grupo_permissoes`
  ADD CONSTRAINT `fk_gp_grupo` FOREIGN KEY (`grupo_id`) REFERENCES `auth_grupos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_gp_modulo` FOREIGN KEY (`modulo_id`) REFERENCES `auth_modulos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `auth_sessoes`
--
ALTER TABLE `auth_sessoes`
  ADD CONSTRAINT `fk_sessao_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `auth_usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `auth_tokens_recuperacao`
--
ALTER TABLE `auth_tokens_recuperacao`
  ADD CONSTRAINT `fk_token_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `auth_usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `auth_usuarios_grupos`
--
ALTER TABLE `auth_usuarios_grupos`
  ADD CONSTRAINT `auth_usuarios_grupos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `auth_usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `auth_usuarios_grupos_ibfk_2` FOREIGN KEY (`grupo_id`) REFERENCES `auth_grupos` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
