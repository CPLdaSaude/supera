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
-- Banco de dados: `u345492777_dados_do_polo`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `activities`
--

CREATE TABLE `activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(60) NOT NULL,
  `label_pt` varchar(120) NOT NULL,
  `label_en` varchar(120) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `activities`
--

INSERT INTO `activities` (`id`, `code`, `label_pt`, `label_en`, `is_active`, `sort_order`) VALUES
(1, 'commerce', 'Comércio', 'Commerce', 1, 1),
(2, 'consulting', 'Consultoria', 'Consulting', 1, 2),
(3, 'industry', 'Indústria', 'Industry', 1, 3),
(4, 'rnd', 'P&D', 'R&D', 1, 4),
(5, 'services', 'Serviços', 'Services', 1, 5),
(6, 'technology', 'Tecnologia', 'Technology', 1, 6);

-- --------------------------------------------------------

--
-- Estrutura para tabela `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(60) NOT NULL,
  `table_name` varchar(80) DEFAULT NULL,
  `record_id` bigint(20) UNSIGNED DEFAULT NULL,
  `field_name` varchar(80) DEFAULT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chain_link_types`
--

CREATE TABLE `chain_link_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `label_pt` varchar(180) NOT NULL,
  `description_pt` text DEFAULT NULL,
  `label_en` varchar(180) DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `chain_link_types`
--

INSERT INTO `chain_link_types` (`id`, `code`, `label_pt`, `description_pt`, `label_en`, `description_en`, `is_active`, `sort_order`, `created_at`) VALUES
(1, 'commercialization_distribution', 'Comercialização e distribuição', 'Planejamento logístico especializado e venda dos produtos e serviços prontos para o consumidor final ou instituições de saúde.', NULL, NULL, 1, 1, '2026-06-01 18:45:21'),
(2, 'supply_inputs', 'Fornecimento de insumos', 'Provisão de princípios ativos, componentes eletrônicos e consultorias técnicas como ferramentas essenciais da cadeia.', NULL, NULL, 1, 2, '2026-06-01 18:45:21'),
(3, 'production', 'Produção', 'Prestação direta de serviços de saúde ou desenvolvimento do objeto central da CPL.', NULL, NULL, 1, 3, '2026-06-01 18:45:21'),
(4, 'industrial_transformation', 'Transformação industrial', 'Atividade fabril que agrega valor tecnológico ao transformar insumos em produtos finais.', NULL, NULL, 1, 4, '2026-06-01 18:45:21');

-- --------------------------------------------------------

--
-- Estrutura para tabela `companies`
--

CREATE TABLE `companies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `logo_background_preference` enum('light','dark') NOT NULL DEFAULT 'light',
  `actor_type` enum('primary','complementary') NOT NULL,
  `origin_id` bigint(20) UNSIGNED NOT NULL,
  `chain_link_type_id` bigint(20) UNSIGNED NOT NULL,
  `display_name` varchar(200) NOT NULL,
  `foundation_year` year(4) DEFAULT NULL,
  `has_cnpj` tinyint(1) NOT NULL DEFAULT 1,
  `cnpj` char(14) DEFAULT NULL,
  `legal_name` varchar(255) DEFAULT NULL,
  `trade_name` varchar(255) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `website_url` varchar(255) DEFAULT NULL,
  `instagram_url` varchar(255) DEFAULT NULL,
  `hq_latitude` decimal(10,7) DEFAULT NULL,
  `hq_longitude` decimal(10,7) DEFAULT NULL,
  `is_profile_public` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `companies`
--

INSERT INTO `companies` (`id`, `company_status`, `logo_background_preference`, `actor_type`, `origin_id`, `chain_link_type_id`, `display_name`, `foundation_year`, `has_cnpj`, `cnpj`, `legal_name`, `trade_name`, `short_description`, `website_url`, `instagram_url`, `hq_latitude`, `hq_longitude`, `is_profile_public`, `created_at`, `updated_at`) VALUES
(1, 'active', 'light', 'primary', 2, 2, 'Empresa teste', NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-06-02 19:17:27', '2026-06-02 19:17:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_activities`
--

CREATE TABLE `company_activities` (
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `activity_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_addresses`
--

CREATE TABLE `company_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `address_type` enum('headquarters') NOT NULL DEFAULT 'headquarters',
  `street` varchar(180) NOT NULL,
  `number` varchar(20) DEFAULT NULL,
  `complement` varchar(120) DEFAULT NULL,
  `district` varchar(120) DEFAULT NULL,
  `city` varchar(120) NOT NULL,
  `state_code` char(2) NOT NULL,
  `postal_code` char(8) DEFAULT NULL,
  `country_code` char(2) NOT NULL DEFAULT 'BR',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_business_profile`
--

CREATE TABLE `company_business_profile` (
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `products_services_summary` text DEFAULT NULL,
  `sells_via_ecommerce` tinyint(1) DEFAULT NULL,
  `competitive_differentials` text DEFAULT NULL,
  `expansion_diversification_plans` text DEFAULT NULL,
  `rnd_initiatives` text DEFAULT NULL,
  `financial_sustainability_strategy` text DEFAULT NULL,
  `innovation_process_strategy` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_chain_transactions`
--

CREATE TABLE `company_chain_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `related_company_id` bigint(20) UNSIGNED NOT NULL,
  `relation_nature` enum('buys_from','sells_to','both') NOT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_cnaes`
--

CREATE TABLE `company_cnaes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `cnae_code` varchar(10) NOT NULL,
  `cnae_description` varchar(255) DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `position_order` tinyint(3) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Acionadores `company_cnaes`
--
DELIMITER $$
CREATE TRIGGER `trg_cnae_before_insert` BEFORE INSERT ON `company_cnaes` FOR EACH ROW BEGIN
  DECLARE c INT;
  SELECT COUNT(*) INTO c FROM company_cnaes WHERE company_id = NEW.company_id;
  IF c >= 10 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Limite de 10 CNAEs por empresa.';
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_cnae_primary_before_insert` BEFORE INSERT ON `company_cnaes` FOR EACH ROW BEGIN
  IF NEW.is_primary = 1 THEN
    IF EXISTS (
      SELECT 1 FROM company_cnaes
      WHERE company_id = NEW.company_id AND is_primary = 1
    ) THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A empresa já possui CNAE principal.';
    END IF;
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_cnae_primary_before_update` BEFORE UPDATE ON `company_cnaes` FOR EACH ROW BEGIN
  IF NEW.is_primary = 1 THEN
    IF EXISTS (
      SELECT 1 FROM company_cnaes
      WHERE company_id = NEW.company_id AND is_primary = 1 AND id <> NEW.id
    ) THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A empresa já possui outro CNAE principal.';
    END IF;
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_contacts`
--

CREATE TABLE `company_contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `contact_type` enum('legal','administrative','financial') NOT NULL,
  `full_name` varchar(180) NOT NULL,
  `role_title` varchar(120) DEFAULT NULL,
  `marital_status` varchar(40) DEFAULT NULL,
  `rg` varchar(30) DEFAULT NULL,
  `cpf` char(11) DEFAULT NULL,
  `mobile_phone` varchar(20) NOT NULL,
  `email` varchar(180) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_country_relations`
--

CREATE TABLE `company_country_relations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `country_code` char(2) NOT NULL,
  `relation_type` enum('exported_to','imported_from','partnership_with') NOT NULL,
  `reference_period` enum('last_12m','current') NOT NULL DEFAULT 'last_12m',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_logos`
--

CREATE TABLE `company_logos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `storage_path` varchar(255) NOT NULL,
  `public_url` varchar(255) DEFAULT NULL,
  `format_type` enum('square','horizontal','vertical','other') NOT NULL DEFAULT 'other',
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `background_recommendation` enum('light','dark','both') NOT NULL DEFAULT 'both',
  `uploaded_by_user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_membership_periods`
--

CREATE TABLE `company_membership_periods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `created_by_user_id` bigint(20) UNSIGNED NOT NULL,
  `updated_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Acionadores `company_membership_periods`
--
DELIMITER $$
CREATE TRIGGER `trg_membership_before_insert` BEFORE INSERT ON `company_membership_periods` FOR EACH ROW BEGIN
  IF NEW.end_date IS NULL THEN
    IF EXISTS (
      SELECT 1
      FROM company_membership_periods p
      WHERE p.company_id = NEW.company_id
        AND p.end_date IS NULL
    ) THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Já existe um período de vínculo aberto para esta empresa.';
    END IF;
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_membership_before_update` BEFORE UPDATE ON `company_membership_periods` FOR EACH ROW BEGIN
  IF NEW.end_date IS NULL THEN
    IF EXISTS (
      SELECT 1
      FROM company_membership_periods p
      WHERE p.company_id = NEW.company_id
        AND p.end_date IS NULL
        AND p.id <> NEW.id
    ) THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Já existe outro período de vínculo aberto para esta empresa.';
    END IF;
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_metrics_12m`
--

CREATE TABLE `company_metrics_12m` (
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `jobs_current_total` int(10) UNSIGNED DEFAULT NULL,
  `jobs_forecast_next_12m` int(10) UNSIGNED DEFAULT NULL,
  `revenue_last_12m_brl` decimal(15,2) DEFAULT NULL,
  `revenue_pct_brazil` decimal(5,2) DEFAULT NULL,
  `revenue_pct_foreign` decimal(5,2) DEFAULT NULL,
  `rnd_investment_last_12m_brl` decimal(15,2) DEFAULT NULL,
  `trademarks_count` int(10) UNSIGNED DEFAULT NULL,
  `patents_br_count` int(10) UNSIGNED DEFAULT NULL,
  `patents_foreign_count` int(10) UNSIGNED DEFAULT NULL,
  `anvisa_registered_products_count` int(10) UNSIGNED DEFAULT NULL,
  `masters_count` int(10) UNSIGNED DEFAULT NULL,
  `phd_postdoc_count` int(10) UNSIGNED DEFAULT NULL,
  `active_international_clients_count` int(10) UNSIGNED DEFAULT NULL,
  `active_international_suppliers_count` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Acionadores `company_metrics_12m`
--
DELIMITER $$
CREATE TRIGGER `trg_metrics_before_insert` BEFORE INSERT ON `company_metrics_12m` FOR EACH ROW BEGIN
  IF NEW.revenue_pct_brazil IS NOT NULL AND NEW.revenue_pct_foreign IS NOT NULL THEN
    IF ROUND(NEW.revenue_pct_brazil + NEW.revenue_pct_foreign, 2) <> 100.00 THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Percentuais de receita (Brasil + Exterior) devem somar 100.';
    END IF;
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_metrics_before_update` BEFORE UPDATE ON `company_metrics_12m` FOR EACH ROW BEGIN
  IF NEW.revenue_pct_brazil IS NOT NULL AND NEW.revenue_pct_foreign IS NOT NULL THEN
    IF ROUND(NEW.revenue_pct_brazil + NEW.revenue_pct_foreign, 2) <> 100.00 THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Percentuais de receita (Brasil + Exterior) devem somar 100.';
    END IF;
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_revenue_sources`
--

CREATE TABLE `company_revenue_sources` (
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `revenue_source_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_sdgs`
--

CREATE TABLE `company_sdgs` (
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `sdg_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_segments`
--

CREATE TABLE `company_segments` (
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `segment_id` bigint(20) UNSIGNED NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_sustainability`
--

CREATE TABLE `company_sustainability` (
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `sustainability_social_practices` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_tech_bases`
--

CREATE TABLE `company_tech_bases` (
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `tech_base_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `company_users`
--

CREATE TABLE `company_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `company_users`
--

INSERT INTO `company_users` (`id`, `company_id`, `user_id`, `is_primary`, `created_at`) VALUES
(1, 1, 2, 1, '2026-06-02 19:17:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `countries`
--

CREATE TABLE `countries` (
  `code` char(2) NOT NULL,
  `name_pt` varchar(120) NOT NULL,
  `name_en` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `countries`
--

INSERT INTO `countries` (`code`, `name_pt`, `name_en`) VALUES
('AR', 'Argentina', 'Argentina'),
('BR', 'Brasil', 'Brazil'),
('CN', 'China', 'China'),
('DE', 'Alemanha', 'Germany'),
('ES', 'Espanha', 'Spain'),
('FR', 'França', 'France'),
('GB', 'Reino Unido', 'United Kingdom'),
('IN', 'Índia', 'India'),
('PT', 'Portugal', 'Portugal'),
('US', 'Estados Unidos', 'United States');

-- --------------------------------------------------------

--
-- Estrutura para tabela `form_submissions`
--

CREATE TABLE `form_submissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('draft','submitted_locked','reopened_by_admin') NOT NULL DEFAULT 'draft',
  `submitted_at` datetime DEFAULT NULL,
  `locked_at` datetime DEFAULT NULL,
  `reopened_at` datetime DEFAULT NULL,
  `reopened_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reopen_reason` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `form_submissions`
--

INSERT INTO `form_submissions` (`id`, `company_id`, `status`, `submitted_at`, `locked_at`, `reopened_at`, `reopened_by_user_id`, `reopen_reason`, `created_at`, `updated_at`) VALUES
(1, 1, 'draft', NULL, NULL, NULL, NULL, NULL, '2026-06-02 19:17:27', '2026-06-02 19:17:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `invites`
--

CREATE TABLE `invites` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(180) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `status` enum('pending','used','expired','revoked') NOT NULL DEFAULT 'pending',
  `created_by_user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `invites`
--

INSERT INTO `invites` (`id`, `company_id`, `email`, `token_hash`, `expires_at`, `used_at`, `status`, `created_by_user_id`, `created_at`) VALUES
(1, 1, 'fred.fernandes@superaparque.com.br', '2c8cd4b8dcdce7aea4a3936e1c82c089de9d6ecb7ff0249f1b268e7aae28fbd2', '2026-06-09 19:17:27', NULL, 'pending', 1, '2026-06-02 19:17:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `origins`
--

CREATE TABLE `origins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `label_pt` varchar(180) NOT NULL,
  `label_en` varchar(180) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `origins`
--

INSERT INTO `origins` (`id`, `code`, `label_pt`, `label_en`, `is_active`, `sort_order`, `created_at`) VALUES
(1, 'old_cpl', 'Antiga CPL', 'Former CPL', 1, 1, '2026-06-01 18:45:21'),
(2, 'ecosystem_supera', 'Ecossistema Supera', 'Supera Ecosystem', 1, 2, '2026-06-01 18:45:21'),
(3, 'other', 'Outra origem', 'Other origin', 1, 99, '2026-06-01 18:45:21');

-- --------------------------------------------------------

--
-- Estrutura para tabela `revenue_sources`
--

CREATE TABLE `revenue_sources` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(60) NOT NULL,
  `label_pt` varchar(120) NOT NULL,
  `label_en` varchar(120) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `revenue_sources`
--

INSERT INTO `revenue_sources` (`id`, `code`, `label_pt`, `label_en`, `is_active`, `sort_order`) VALUES
(1, 'sales', 'Vendas', 'Sales', 1, 1),
(2, 'public_investment', 'Investimentos públicos', 'Public investment', 1, 2),
(3, 'private_investment', 'Investimentos privados', 'Private investment', 1, 3);

-- --------------------------------------------------------

--
-- Estrutura para tabela `sdgs`
--

CREATE TABLE `sdgs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sdg_number` tinyint(3) UNSIGNED NOT NULL,
  `code` varchar(20) NOT NULL,
  `label_pt` varchar(200) NOT NULL,
  `label_en` varchar(200) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `sdgs`
--

INSERT INTO `sdgs` (`id`, `sdg_number`, `code`, `label_pt`, `label_en`, `is_active`) VALUES
(1, 1, 'SDG1', 'Erradicação da pobreza', 'No Poverty', 1),
(2, 2, 'SDG2', 'Fome zero e agricultura sustentável', 'Zero Hunger', 1),
(3, 3, 'SDG3', 'Saúde e bem-estar', 'Good Health and Well-being', 1),
(4, 4, 'SDG4', 'Educação de qualidade', 'Quality Education', 1),
(5, 5, 'SDG5', 'Igualdade de gênero', 'Gender Equality', 1),
(6, 6, 'SDG6', 'Água potável e saneamento', 'Clean Water and Sanitation', 1),
(7, 7, 'SDG7', 'Energia acessível e limpa', 'Affordable and Clean Energy', 1),
(8, 8, 'SDG8', 'Trabalho decente e crescimento econômico', 'Decent Work and Economic Growth', 1),
(9, 9, 'SDG9', 'Indústria, inovação e infraestrutura', 'Industry, Innovation and Infrastructure', 1),
(10, 10, 'SDG10', 'Redução das desigualdades', 'Reduced Inequalities', 1),
(11, 11, 'SDG11', 'Cidades e comunidades sustentáveis', 'Sustainable Cities and Communities', 1),
(12, 12, 'SDG12', 'Consumo e produção responsáveis', 'Responsible Consumption and Production', 1),
(13, 13, 'SDG13', 'Ação contra a mudança global do clima', 'Climate Action', 1),
(14, 14, 'SDG14', 'Vida na água', 'Life Below Water', 1),
(15, 15, 'SDG15', 'Vida terrestre', 'Life on Land', 1),
(16, 16, 'SDG16', 'Paz, justiça e instituições eficazes', 'Peace, Justice and Strong Institutions', 1),
(17, 17, 'SDG17', 'Parcerias e meios de implementação', 'Partnerships for the Goals', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `segments`
--

CREATE TABLE `segments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(60) NOT NULL,
  `label_pt` varchar(200) NOT NULL,
  `description_pt` text DEFAULT NULL,
  `label_en` varchar(200) DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `segments`
--

INSERT INTO `segments` (`id`, `code`, `label_pt`, `description_pt`, `label_en`, `description_en`, `is_active`, `sort_order`) VALUES
(1, 'biopharma_biotech', 'Biofarmacêutico e biotecnologia', NULL, NULL, NULL, 1, 1),
(2, 'diagnostics_precision', 'Diagnóstico e medicina de precisão', NULL, NULL, NULL, 1, 2),
(3, 'medical_devices_equipment', 'Dispositivos médicos e equipamentos', NULL, NULL, NULL, 1, 3),
(4, 'health_inputs_materials', 'Insumos e materiais para saúde', NULL, NULL, NULL, 1, 4),
(5, 'pharma_technologies', 'Tecnologias farmacêuticas', NULL, NULL, NULL, 1, 5),
(6, 'health_services_care', 'Serviços de saúde e assistência', NULL, NULL, NULL, 1, 6),
(7, 'digital_health_management', 'Saúde digital e gestão', NULL, NULL, NULL, 1, 7),
(8, 'health_intelligence_ai', 'Inteligência em saúde e IA', NULL, NULL, NULL, 1, 8),
(9, 'rnd_research_trials', 'Pesquisa, desenvolvimento e ensaios', NULL, NULL, NULL, 1, 9),
(10, 'regulation_quality_consulting', 'Regulação, qualidade e consultoria', NULL, NULL, NULL, 1, 10),
(11, 'animal_health', 'Saúde animal', NULL, NULL, NULL, 1, 11),
(12, 'dental_health', 'Saúde odontológica', NULL, NULL, NULL, 1, 12),
(13, 'health_interfaces', 'Interfaces com saúde', NULL, NULL, NULL, 1, 13);

-- --------------------------------------------------------

--
-- Estrutura para tabela `tech_bases`
--

CREATE TABLE `tech_bases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(60) NOT NULL,
  `label_pt` varchar(120) NOT NULL,
  `label_en` varchar(120) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `tech_bases`
--

INSERT INTO `tech_bases` (`id`, `code`, `label_pt`, `label_en`, `is_active`, `sort_order`) VALUES
(1, 'advanced_materials', 'Advanced Materials', 'Advanced Materials', 1, 1),
(2, 'ai_data', 'AI/Data', 'AI/Data', 1, 2),
(3, 'biotech', 'Biotech', 'Biotech', 1, 3),
(4, 'digital_health', 'Digital Health', 'Digital Health', 1, 4),
(5, 'esg', 'ESG', 'ESG', 1, 5),
(6, 'genomics', 'Genomics', 'Genomics', 1, 6),
(7, 'medtech', 'Medtech', 'Medtech', 1, 7),
(8, 'nanotech', 'Nanotech', 'Nanotech', 1, 8),
(9, 'not_applicable', 'Não aplicável', 'Not applicable', 1, 9);

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(180) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(180) DEFAULT NULL,
  `role` enum('admin','company') NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `email`, `password_hash`, `full_name`, `role`, `is_active`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'polodasaude@superaparque.com.br', '$2y$10$KC3yTwswDQd0CsWjPxf00OTJh1iBSM5Crt.FqH9J3S8rD5BSkJijS', 'Administrador Polo', 'admin', 1, '2026-06-02 19:11:51', '2026-06-02 18:13:12', '2026-06-02 19:11:51'),
(2, 'fred.fernandes@superaparque.com.br', '$2y$10$fSFC9rnmOoBDt7SiDx8VEeaViNCQLB1fFg3rOreDZA7fYuC3lW6lS', 'Empresa teste - Responsável', 'company', 1, '2026-06-02 19:17:47', '2026-06-02 19:17:27', '2026-06-02 19:17:47');

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_chain_network`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_chain_network` (
`company_id` bigint(20) unsigned
,`company_name` varchar(200)
,`related_company_id` bigint(20) unsigned
,`related_company_name` varchar(200)
,`relation_nature` enum('buys_from','sells_to','both')
,`updated_at` datetime
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_companies_current`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_companies_current` (
`id` bigint(20) unsigned
,`display_name` varchar(200)
,`legal_name` varchar(255)
,`trade_name` varchar(255)
,`company_status` enum('active','inactive')
,`actor_type` enum('primary','complementary')
,`origin` varchar(180)
,`chain_link_type` varchar(180)
,`cnpj` char(14)
,`website_url` varchar(255)
,`instagram_url` varchar(255)
,`hq_latitude` decimal(10,7)
,`hq_longitude` decimal(10,7)
,`current_membership_start_date` date
,`revenue_last_12m_brl` decimal(15,2)
,`jobs_current_total` int(10) unsigned
,`rnd_investment_last_12m_brl` decimal(15,2)
,`form_status` enum('draft','submitted_locked','reopened_by_admin')
,`submitted_at` datetime
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_companies_membership_history`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_companies_membership_history` (
`company_id` bigint(20) unsigned
,`display_name` varchar(200)
,`start_date` date
,`end_date` date
,`is_current_period` int(2)
);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Índices de tabela `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_company` (`company_id`,`created_at`),
  ADD KEY `idx_audit_user` (`user_id`,`created_at`);

--
-- Índices de tabela `chain_link_types`
--
ALTER TABLE `chain_link_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Índices de tabela `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cnpj` (`cnpj`),
  ADD KEY `fk_companies_origin` (`origin_id`),
  ADD KEY `fk_companies_chain_link` (`chain_link_type_id`),
  ADD KEY `idx_companies_status` (`company_status`),
  ADD KEY `idx_companies_actor_type` (`actor_type`),
  ADD KEY `idx_companies_display_name` (`display_name`);

--
-- Índices de tabela `company_activities`
--
ALTER TABLE `company_activities`
  ADD PRIMARY KEY (`company_id`,`activity_id`),
  ADD KEY `fk_company_activities_activity` (`activity_id`);

--
-- Índices de tabela `company_addresses`
--
ALTER TABLE `company_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_addresses_company` (`company_id`),
  ADD KEY `fk_addresses_country` (`country_code`),
  ADD KEY `idx_addresses_city_state` (`city`,`state_code`);

--
-- Índices de tabela `company_business_profile`
--
ALTER TABLE `company_business_profile`
  ADD PRIMARY KEY (`company_id`);

--
-- Índices de tabela `company_chain_transactions`
--
ALTER TABLE `company_chain_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_chain_relation` (`company_id`,`related_company_id`),
  ADD KEY `fk_chain_tx_related` (`related_company_id`);

--
-- Índices de tabela `company_cnaes`
--
ALTER TABLE `company_cnaes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_company_cnae_pos` (`company_id`,`position_order`),
  ADD KEY `idx_cnaes_company_primary` (`company_id`,`is_primary`);

--
-- Índices de tabela `company_contacts`
--
ALTER TABLE `company_contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_contacts_company_type` (`company_id`,`contact_type`);

--
-- Índices de tabela `company_country_relations`
--
ALTER TABLE `company_country_relations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_company_country_relation` (`company_id`,`country_code`,`relation_type`,`reference_period`),
  ADD KEY `fk_country_rel_country` (`country_code`);

--
-- Índices de tabela `company_logos`
--
ALTER TABLE `company_logos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_logos_uploaded_by` (`uploaded_by_user_id`),
  ADD KEY `idx_logos_company_primary` (`company_id`,`is_primary`);

--
-- Índices de tabela `company_membership_periods`
--
ALTER TABLE `company_membership_periods`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_membership_created_by` (`created_by_user_id`),
  ADD KEY `fk_membership_updated_by` (`updated_by_user_id`),
  ADD KEY `idx_membership_company` (`company_id`),
  ADD KEY `idx_membership_dates` (`start_date`,`end_date`);

--
-- Índices de tabela `company_metrics_12m`
--
ALTER TABLE `company_metrics_12m`
  ADD PRIMARY KEY (`company_id`);

--
-- Índices de tabela `company_revenue_sources`
--
ALTER TABLE `company_revenue_sources`
  ADD PRIMARY KEY (`company_id`,`revenue_source_id`),
  ADD KEY `fk_company_revsrc_source` (`revenue_source_id`);

--
-- Índices de tabela `company_sdgs`
--
ALTER TABLE `company_sdgs`
  ADD PRIMARY KEY (`company_id`,`sdg_id`),
  ADD KEY `fk_company_sdgs_sdg` (`sdg_id`);

--
-- Índices de tabela `company_segments`
--
ALTER TABLE `company_segments`
  ADD PRIMARY KEY (`company_id`,`segment_id`),
  ADD KEY `fk_company_segments_segment` (`segment_id`);

--
-- Índices de tabela `company_sustainability`
--
ALTER TABLE `company_sustainability`
  ADD PRIMARY KEY (`company_id`);

--
-- Índices de tabela `company_tech_bases`
--
ALTER TABLE `company_tech_bases`
  ADD PRIMARY KEY (`company_id`,`tech_base_id`),
  ADD KEY `fk_company_tech_base` (`tech_base_id`);

--
-- Índices de tabela `company_users`
--
ALTER TABLE `company_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_company_user` (`company_id`,`user_id`),
  ADD KEY `fk_company_users_user` (`user_id`);

--
-- Índices de tabela `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`code`);

--
-- Índices de tabela `form_submissions`
--
ALTER TABLE `form_submissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `company_id` (`company_id`),
  ADD KEY `fk_form_sub_reopened_by` (`reopened_by_user_id`);

--
-- Índices de tabela `invites`
--
ALTER TABLE `invites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `fk_invites_company` (`company_id`),
  ADD KEY `fk_invites_created_by` (`created_by_user_id`),
  ADD KEY `idx_invites_email` (`email`),
  ADD KEY `idx_invites_status` (`status`);

--
-- Índices de tabela `origins`
--
ALTER TABLE `origins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Índices de tabela `revenue_sources`
--
ALTER TABLE `revenue_sources`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Índices de tabela `sdgs`
--
ALTER TABLE `sdgs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sdg_number` (`sdg_number`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Índices de tabela `segments`
--
ALTER TABLE `segments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Índices de tabela `tech_bases`
--
ALTER TABLE `tech_bases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `activities`
--
ALTER TABLE `activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chain_link_types`
--
ALTER TABLE `chain_link_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `companies`
--
ALTER TABLE `companies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `company_addresses`
--
ALTER TABLE `company_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `company_chain_transactions`
--
ALTER TABLE `company_chain_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `company_cnaes`
--
ALTER TABLE `company_cnaes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `company_contacts`
--
ALTER TABLE `company_contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `company_country_relations`
--
ALTER TABLE `company_country_relations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `company_logos`
--
ALTER TABLE `company_logos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `company_membership_periods`
--
ALTER TABLE `company_membership_periods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `company_users`
--
ALTER TABLE `company_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `form_submissions`
--
ALTER TABLE `form_submissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `invites`
--
ALTER TABLE `invites`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `origins`
--
ALTER TABLE `origins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `revenue_sources`
--
ALTER TABLE `revenue_sources`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `sdgs`
--
ALTER TABLE `sdgs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de tabela `segments`
--
ALTER TABLE `segments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `tech_bases`
--
ALTER TABLE `tech_bases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_chain_network`
--
DROP TABLE IF EXISTS `vw_chain_network`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u345492777_admin_dados`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_chain_network`  AS SELECT `t`.`company_id` AS `company_id`, `c1`.`display_name` AS `company_name`, `t`.`related_company_id` AS `related_company_id`, `c2`.`display_name` AS `related_company_name`, `t`.`relation_nature` AS `relation_nature`, `t`.`updated_at` AS `updated_at` FROM ((`company_chain_transactions` `t` join `companies` `c1` on(`c1`.`id` = `t`.`company_id`)) join `companies` `c2` on(`c2`.`id` = `t`.`related_company_id`)) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_companies_current`
--
DROP TABLE IF EXISTS `vw_companies_current`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u345492777_admin_dados`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_companies_current`  AS SELECT `c`.`id` AS `id`, `c`.`display_name` AS `display_name`, `c`.`legal_name` AS `legal_name`, `c`.`trade_name` AS `trade_name`, `c`.`company_status` AS `company_status`, `c`.`actor_type` AS `actor_type`, `o`.`label_pt` AS `origin`, `clt`.`label_pt` AS `chain_link_type`, `c`.`cnpj` AS `cnpj`, `c`.`website_url` AS `website_url`, `c`.`instagram_url` AS `instagram_url`, `c`.`hq_latitude` AS `hq_latitude`, `c`.`hq_longitude` AS `hq_longitude`, `mp`.`start_date` AS `current_membership_start_date`, `m`.`revenue_last_12m_brl` AS `revenue_last_12m_brl`, `m`.`jobs_current_total` AS `jobs_current_total`, `m`.`rnd_investment_last_12m_brl` AS `rnd_investment_last_12m_brl`, `fs`.`status` AS `form_status`, `fs`.`submitted_at` AS `submitted_at` FROM (((((`companies` `c` left join `origins` `o` on(`o`.`id` = `c`.`origin_id`)) left join `chain_link_types` `clt` on(`clt`.`id` = `c`.`chain_link_type_id`)) left join `company_membership_periods` `mp` on(`mp`.`company_id` = `c`.`id` and `mp`.`end_date` is null)) left join `company_metrics_12m` `m` on(`m`.`company_id` = `c`.`id`)) left join `form_submissions` `fs` on(`fs`.`company_id` = `c`.`id`)) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_companies_membership_history`
--
DROP TABLE IF EXISTS `vw_companies_membership_history`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u345492777_admin_dados`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_companies_membership_history`  AS SELECT `c`.`id` AS `company_id`, `c`.`display_name` AS `display_name`, `p`.`start_date` AS `start_date`, `p`.`end_date` AS `end_date`, CASE WHEN `p`.`end_date` is null THEN 1 ELSE 0 END AS `is_current_period` FROM (`company_membership_periods` `p` join `companies` `c` on(`c`.`id` = `p`.`company_id`)) ;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`),
  ADD CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `companies`
--
ALTER TABLE `companies`
  ADD CONSTRAINT `fk_companies_chain_link` FOREIGN KEY (`chain_link_type_id`) REFERENCES `chain_link_types` (`id`),
  ADD CONSTRAINT `fk_companies_origin` FOREIGN KEY (`origin_id`) REFERENCES `origins` (`id`);

--
-- Restrições para tabelas `company_activities`
--
ALTER TABLE `company_activities`
  ADD CONSTRAINT `fk_company_activities_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`),
  ADD CONSTRAINT `fk_company_activities_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `company_addresses`
--
ALTER TABLE `company_addresses`
  ADD CONSTRAINT `fk_addresses_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_addresses_country` FOREIGN KEY (`country_code`) REFERENCES `countries` (`code`);

--
-- Restrições para tabelas `company_business_profile`
--
ALTER TABLE `company_business_profile`
  ADD CONSTRAINT `fk_business_profile_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `company_chain_transactions`
--
ALTER TABLE `company_chain_transactions`
  ADD CONSTRAINT `fk_chain_tx_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_chain_tx_related` FOREIGN KEY (`related_company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `company_cnaes`
--
ALTER TABLE `company_cnaes`
  ADD CONSTRAINT `fk_cnaes_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `company_contacts`
--
ALTER TABLE `company_contacts`
  ADD CONSTRAINT `fk_contacts_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `company_country_relations`
--
ALTER TABLE `company_country_relations`
  ADD CONSTRAINT `fk_country_rel_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_country_rel_country` FOREIGN KEY (`country_code`) REFERENCES `countries` (`code`);

--
-- Restrições para tabelas `company_logos`
--
ALTER TABLE `company_logos`
  ADD CONSTRAINT `fk_logos_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_logos_uploaded_by` FOREIGN KEY (`uploaded_by_user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `company_membership_periods`
--
ALTER TABLE `company_membership_periods`
  ADD CONSTRAINT `fk_membership_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_membership_created_by` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_membership_updated_by` FOREIGN KEY (`updated_by_user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `company_metrics_12m`
--
ALTER TABLE `company_metrics_12m`
  ADD CONSTRAINT `fk_metrics_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `company_revenue_sources`
--
ALTER TABLE `company_revenue_sources`
  ADD CONSTRAINT `fk_company_revsrc_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_company_revsrc_source` FOREIGN KEY (`revenue_source_id`) REFERENCES `revenue_sources` (`id`);

--
-- Restrições para tabelas `company_sdgs`
--
ALTER TABLE `company_sdgs`
  ADD CONSTRAINT `fk_company_sdgs_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_company_sdgs_sdg` FOREIGN KEY (`sdg_id`) REFERENCES `sdgs` (`id`);

--
-- Restrições para tabelas `company_segments`
--
ALTER TABLE `company_segments`
  ADD CONSTRAINT `fk_company_segments_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_company_segments_segment` FOREIGN KEY (`segment_id`) REFERENCES `segments` (`id`);

--
-- Restrições para tabelas `company_sustainability`
--
ALTER TABLE `company_sustainability`
  ADD CONSTRAINT `fk_sustainability_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `company_tech_bases`
--
ALTER TABLE `company_tech_bases`
  ADD CONSTRAINT `fk_company_tech_base` FOREIGN KEY (`tech_base_id`) REFERENCES `tech_bases` (`id`),
  ADD CONSTRAINT `fk_company_tech_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `company_users`
--
ALTER TABLE `company_users`
  ADD CONSTRAINT `fk_company_users_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_company_users_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `form_submissions`
--
ALTER TABLE `form_submissions`
  ADD CONSTRAINT `fk_form_sub_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_form_sub_reopened_by` FOREIGN KEY (`reopened_by_user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `invites`
--
ALTER TABLE `invites`
  ADD CONSTRAINT `fk_invites_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_invites_created_by` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
