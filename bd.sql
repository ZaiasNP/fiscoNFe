-- MySQL dump 10.13  Distrib 8.0.32, for macos11.7 (x86_64)
--
-- Host: localhost    Database: multi
-- ------------------------------------------------------
-- Server version	8.0.32

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `abertura_caixas`
--

DROP TABLE IF EXISTS `abertura_caixas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `abertura_caixas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valor` decimal(10,2) NOT NULL,
  `valor_dinheiro_caixa` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ultima_venda_nfe` int NOT NULL DEFAULT '0',
  `primeira_venda_nfe` int NOT NULL DEFAULT '0',
  `ultima_venda_nfce` int NOT NULL DEFAULT '0',
  `primeira_venda_nfce` int NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `filial_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `abertura_caixas_empresa_id_foreign` (`empresa_id`),
  KEY `abertura_caixas_usuario_id_foreign` (`usuario_id`),
  KEY `abertura_caixas_filial_id_foreign` (`filial_id`),
  CONSTRAINT `abertura_caixas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `abertura_caixas_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `abertura_caixas_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `abertura_caixas`
--

LOCK TABLES `abertura_caixas` WRITE;
/*!40000 ALTER TABLE `abertura_caixas` DISABLE KEYS */;
/*!40000 ALTER TABLE `abertura_caixas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acessors`
--

DROP TABLE IF EXISTS `acessors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acessors` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `razao_social` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf_cnpj` varchar(19) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '000.000.000-00',
  `rua` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ie_rg` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `celular` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '00 00000 0000',
  `email` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'null',
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'null',
  `tipo_comissao` enum('percentual','custo') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percentual',
  `percentual_comissao` decimal(6,2) NOT NULL DEFAULT '0.00',
  `data_registro` date NOT NULL,
  `funcionario_id` int NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `cidade_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `acessors_empresa_id_foreign` (`empresa_id`),
  KEY `acessors_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `acessors_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidades` (`id`) ON DELETE CASCADE,
  CONSTRAINT `acessors_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acessors`
--

LOCK TABLES `acessors` WRITE;
/*!40000 ALTER TABLE `acessors` DISABLE KEYS */;
/*!40000 ALTER TABLE `acessors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adicional_item_pedido_ifoods`
--

DROP TABLE IF EXISTS `adicional_item_pedido_ifoods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adicional_item_pedido_ifoods` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_pedido_id` int unsigned NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unidade` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantidade` decimal(10,2) NOT NULL,
  `valor_unitario` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `adicional_item_pedido_ifoods_item_pedido_id_foreign` (`item_pedido_id`),
  CONSTRAINT `adicional_item_pedido_ifoods_item_pedido_id_foreign` FOREIGN KEY (`item_pedido_id`) REFERENCES `item_pedido_ifoods` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adicional_item_pedido_ifoods`
--

LOCK TABLES `adicional_item_pedido_ifoods` WRITE;
/*!40000 ALTER TABLE `adicional_item_pedido_ifoods` DISABLE KEYS */;
/*!40000 ALTER TABLE `adicional_item_pedido_ifoods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `agendamentos`
--

DROP TABLE IF EXISTS `agendamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agendamentos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `funcionario_id` int unsigned NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `empresa_id` int unsigned NOT NULL,
  `data` date NOT NULL,
  `observacao` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `inicio` time NOT NULL,
  `termino` time NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `acrescimo` decimal(10,2) NOT NULL,
  `valor_comissao` decimal(10,2) NOT NULL DEFAULT '0.00',
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `agendamentos_funcionario_id_foreign` (`funcionario_id`),
  KEY `agendamentos_cliente_id_foreign` (`cliente_id`),
  KEY `agendamentos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `agendamentos_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `agendamentos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `agendamentos_funcionario_id_foreign` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agendamentos`
--

LOCK TABLES `agendamentos` WRITE;
/*!40000 ALTER TABLE `agendamentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `agendamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alteracao_estoques`
--

DROP TABLE IF EXISTS `alteracao_estoques`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alteracao_estoques` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `produto_id` int unsigned DEFAULT NULL,
  `usuario_id` int unsigned DEFAULT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `observacao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `alteracao_estoques_empresa_id_foreign` (`empresa_id`),
  KEY `alteracao_estoques_produto_id_foreign` (`produto_id`),
  KEY `alteracao_estoques_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `alteracao_estoques_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `alteracao_estoques_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `alteracao_estoques_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alteracao_estoques`
--

LOCK TABLES `alteracao_estoques` WRITE;
/*!40000 ALTER TABLE `alteracao_estoques` DISABLE KEYS */;
/*!40000 ALTER TABLE `alteracao_estoques` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `apk_comandas`
--

DROP TABLE IF EXISTS `apk_comandas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apk_comandas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome_arquivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `apk_comandas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `apk_comandas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apk_comandas`
--

LOCK TABLES `apk_comandas` WRITE;
/*!40000 ALTER TABLE `apk_comandas` DISABLE KEYS */;
/*!40000 ALTER TABLE `apk_comandas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `apontamentos`
--

DROP TABLE IF EXISTS `apontamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apontamentos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `produto_id` int unsigned DEFAULT NULL,
  `usuario_id` int unsigned DEFAULT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `apontamentos_empresa_id_foreign` (`empresa_id`),
  KEY `apontamentos_produto_id_foreign` (`produto_id`),
  KEY `apontamentos_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `apontamentos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `apontamentos_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `apontamentos_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apontamentos`
--

LOCK TABLES `apontamentos` WRITE;
/*!40000 ALTER TABLE `apontamentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `apontamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `apuracao_salario_eventos`
--

DROP TABLE IF EXISTS `apuracao_salario_eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apuracao_salario_eventos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `apuracao_id` int unsigned NOT NULL,
  `evento_id` int unsigned NOT NULL,
  `valor` decimal(8,2) NOT NULL,
  `metodo` enum('informado','fixo') COLLATE utf8mb4_unicode_ci NOT NULL,
  `condicao` enum('soma','diminui') COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `apuracao_salario_eventos_apuracao_id_foreign` (`apuracao_id`),
  KEY `apuracao_salario_eventos_evento_id_foreign` (`evento_id`),
  CONSTRAINT `apuracao_salario_eventos_apuracao_id_foreign` FOREIGN KEY (`apuracao_id`) REFERENCES `apuracao_salarios` (`id`) ON DELETE CASCADE,
  CONSTRAINT `apuracao_salario_eventos_evento_id_foreign` FOREIGN KEY (`evento_id`) REFERENCES `evento_salarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apuracao_salario_eventos`
--

LOCK TABLES `apuracao_salario_eventos` WRITE;
/*!40000 ALTER TABLE `apuracao_salario_eventos` DISABLE KEYS */;
/*!40000 ALTER TABLE `apuracao_salario_eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `apuracao_salarios`
--

DROP TABLE IF EXISTS `apuracao_salarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apuracao_salarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `funcionario_id` int unsigned NOT NULL,
  `mes` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ano` int NOT NULL,
  `valor_final` decimal(10,2) NOT NULL,
  `forma_pagamento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conta_pagar_id` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `apuracao_salarios_funcionario_id_foreign` (`funcionario_id`),
  CONSTRAINT `apuracao_salarios_funcionario_id_foreign` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apuracao_salarios`
--

LOCK TABLES `apuracao_salarios` WRITE;
/*!40000 ALTER TABLE `apuracao_salarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `apuracao_salarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `atividade_eventos`
--

DROP TABLE IF EXISTS `atividade_eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `atividade_eventos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `responsavel_nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `responsavel_telefone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `crianca_nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `inicio` time NOT NULL,
  `fim` time NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `evento_id` int unsigned NOT NULL,
  `funcionario_id` int unsigned NOT NULL,
  `forma_pagamento` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `atividade_eventos_evento_id_foreign` (`evento_id`),
  KEY `atividade_eventos_funcionario_id_foreign` (`funcionario_id`),
  CONSTRAINT `atividade_eventos_evento_id_foreign` FOREIGN KEY (`evento_id`) REFERENCES `eventos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `atividade_eventos_funcionario_id_foreign` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `atividade_eventos`
--

LOCK TABLES `atividade_eventos` WRITE;
/*!40000 ALTER TABLE `atividade_eventos` DISABLE KEYS */;
/*!40000 ALTER TABLE `atividade_eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `atividade_servicos`
--

DROP TABLE IF EXISTS `atividade_servicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `atividade_servicos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `servico_id` int unsigned NOT NULL,
  `atividade_id` int unsigned NOT NULL,
  `quantidade` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `atividade_servicos_servico_id_foreign` (`servico_id`),
  KEY `atividade_servicos_atividade_id_foreign` (`atividade_id`),
  CONSTRAINT `atividade_servicos_atividade_id_foreign` FOREIGN KEY (`atividade_id`) REFERENCES `atividade_eventos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `atividade_servicos_servico_id_foreign` FOREIGN KEY (`servico_id`) REFERENCES `servicos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `atividade_servicos`
--

LOCK TABLES `atividade_servicos` WRITE;
/*!40000 ALTER TABLE `atividade_servicos` DISABLE KEYS */;
/*!40000 ALTER TABLE `atividade_servicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autor_post_blog_ecommerces`
--

DROP TABLE IF EXISTS `autor_post_blog_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autor_post_blog_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `autor_post_blog_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `autor_post_blog_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autor_post_blog_ecommerces`
--

LOCK TABLES `autor_post_blog_ecommerces` WRITE;
/*!40000 ALTER TABLE `autor_post_blog_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `autor_post_blog_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `avaliacao_deliveries`
--

DROP TABLE IF EXISTS `avaliacao_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avaliacao_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `pedido_id` int unsigned NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `descricao_pedido` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao_cliente` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nota` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `avaliacao_deliveries_empresa_id_foreign` (`empresa_id`),
  KEY `avaliacao_deliveries_pedido_id_foreign` (`pedido_id`),
  KEY `avaliacao_deliveries_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `avaliacao_deliveries_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `avaliacao_deliveries_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `avaliacao_deliveries_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedido_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avaliacao_deliveries`
--

LOCK TABLES `avaliacao_deliveries` WRITE;
/*!40000 ALTER TABLE `avaliacao_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `avaliacao_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aviso_acessos`
--

DROP TABLE IF EXISTS `aviso_acessos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aviso_acessos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `aviso_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `aviso_acessos_empresa_id_foreign` (`empresa_id`),
  KEY `aviso_acessos_aviso_id_foreign` (`aviso_id`),
  CONSTRAINT `aviso_acessos_aviso_id_foreign` FOREIGN KEY (`aviso_id`) REFERENCES `avisos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `aviso_acessos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aviso_acessos`
--

LOCK TABLES `aviso_acessos` WRITE;
/*!40000 ALTER TABLE `aviso_acessos` DISABLE KEYS */;
/*!40000 ALTER TABLE `aviso_acessos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `avisos`
--

DROP TABLE IF EXISTS `avisos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avisos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `titulo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `prioridade` enum('baixa','media','alta') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avisos`
--

LOCK TABLES `avisos` WRITE;
/*!40000 ALTER TABLE `avisos` DISABLE KEYS */;
/*!40000 ALTER TABLE `avisos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bairro_deliveries`
--

DROP TABLE IF EXISTS `bairro_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bairro_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cidade_id` int unsigned NOT NULL,
  `nome` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_entrega` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bairro_deliveries_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `bairro_deliveries_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidade_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bairro_deliveries`
--

LOCK TABLES `bairro_deliveries` WRITE;
/*!40000 ALTER TABLE `bairro_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `bairro_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bairro_delivery_lojas`
--

DROP TABLE IF EXISTS `bairro_delivery_lojas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bairro_delivery_lojas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_entrega` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bairro_delivery_lojas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `bairro_delivery_lojas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bairro_delivery_lojas`
--

LOCK TABLES `bairro_delivery_lojas` WRITE;
/*!40000 ALTER TABLE `bairro_delivery_lojas` DISABLE KEYS */;
/*!40000 ALTER TABLE `bairro_delivery_lojas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banner_mais_vendidos`
--

DROP TABLE IF EXISTS `banner_mais_vendidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `banner_mais_vendidos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `path` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto_primario` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto_secundario` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `produto_delivery_id` int unsigned DEFAULT NULL,
  `pack_id` int unsigned DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `banner_mais_vendidos_empresa_id_foreign` (`empresa_id`),
  KEY `banner_mais_vendidos_produto_delivery_id_foreign` (`produto_delivery_id`),
  KEY `banner_mais_vendidos_pack_id_foreign` (`pack_id`),
  CONSTRAINT `banner_mais_vendidos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `banner_mais_vendidos_pack_id_foreign` FOREIGN KEY (`pack_id`) REFERENCES `pack_produto_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `banner_mais_vendidos_produto_delivery_id_foreign` FOREIGN KEY (`produto_delivery_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banner_mais_vendidos`
--

LOCK TABLES `banner_mais_vendidos` WRITE;
/*!40000 ALTER TABLE `banner_mais_vendidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `banner_mais_vendidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banner_topos`
--

DROP TABLE IF EXISTS `banner_topos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `banner_topos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `path` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `titulo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `produto_delivery_id` int unsigned DEFAULT NULL,
  `pack_id` int unsigned DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `banner_topos_empresa_id_foreign` (`empresa_id`),
  KEY `banner_topos_produto_delivery_id_foreign` (`produto_delivery_id`),
  KEY `banner_topos_pack_id_foreign` (`pack_id`),
  CONSTRAINT `banner_topos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `banner_topos_pack_id_foreign` FOREIGN KEY (`pack_id`) REFERENCES `pack_produto_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `banner_topos_produto_delivery_id_foreign` FOREIGN KEY (`produto_delivery_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banner_topos`
--

LOCK TABLES `banner_topos` WRITE;
/*!40000 ALTER TABLE `banner_topos` DISABLE KEYS */;
/*!40000 ALTER TABLE `banner_topos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `boletos`
--

DROP TABLE IF EXISTS `boletos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boletos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `banco_id` int unsigned NOT NULL,
  `conta_id` int unsigned NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_documento` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `carteira` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `convenio` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `linha_digitavel` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_arquivo` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `juros` decimal(10,2) NOT NULL,
  `multa` decimal(10,2) NOT NULL,
  `juros_apos` int NOT NULL,
  `instrucoes` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` tinyint(1) NOT NULL DEFAULT '0',
  `posto` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `codigo_cliente` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `boletos_banco_id_foreign` (`banco_id`),
  KEY `boletos_conta_id_foreign` (`conta_id`),
  CONSTRAINT `boletos_banco_id_foreign` FOREIGN KEY (`banco_id`) REFERENCES `conta_bancarias` (`id`) ON DELETE CASCADE,
  CONSTRAINT `boletos_conta_id_foreign` FOREIGN KEY (`conta_id`) REFERENCES `conta_recebers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boletos`
--

LOCK TABLES `boletos` WRITE;
/*!40000 ALTER TABLE `boletos` DISABLE KEYS */;
/*!40000 ALTER TABLE `boletos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `busca_documento_logs`
--

DROP TABLE IF EXISTS `busca_documento_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `busca_documento_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `resultado` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sucesso` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `busca_documento_logs_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `busca_documento_logs_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `busca_documento_logs`
--

LOCK TABLES `busca_documento_logs` WRITE;
/*!40000 ALTER TABLE `busca_documento_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `busca_documento_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `c_te_descargas`
--

DROP TABLE IF EXISTS `c_te_descargas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `c_te_descargas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `info_id` int unsigned NOT NULL,
  `chave` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `seg_cod_barras` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `c_te_descargas_info_id_foreign` (`info_id`),
  CONSTRAINT `c_te_descargas_info_id_foreign` FOREIGN KEY (`info_id`) REFERENCES `info_descargas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `c_te_descargas`
--

LOCK TABLES `c_te_descargas` WRITE;
/*!40000 ALTER TABLE `c_te_descargas` DISABLE KEYS */;
/*!40000 ALTER TABLE `c_te_descargas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carrossel_deliveries`
--

DROP TABLE IF EXISTS `carrossel_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrossel_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `path` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `valor_ordem` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `carrossel_deliveries_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `carrossel_deliveries_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrossel_deliveries`
--

LOCK TABLES `carrossel_deliveries` WRITE;
/*!40000 ALTER TABLE `carrossel_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `carrossel_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carrossel_ecommerces`
--

DROP TABLE IF EXISTS `carrossel_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrossel_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `titulo` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cor_titulo` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#000',
  `descricao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cor_descricao` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#000',
  `link_acao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_botao` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `carrossel_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `carrossel_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrossel_ecommerces`
--

LOCK TABLES `carrossel_ecommerces` WRITE;
/*!40000 ALTER TABLE `carrossel_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `carrossel_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_conta_financeiras`
--

DROP TABLE IF EXISTS `categoria_conta_financeiras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_conta_financeiras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('receita','despesa') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_conta_financeiras_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `categoria_conta_financeiras_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_conta_financeiras`
--

LOCK TABLES `categoria_conta_financeiras` WRITE;
/*!40000 ALTER TABLE `categoria_conta_financeiras` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_conta_financeiras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_contas`
--

DROP TABLE IF EXISTS `categoria_contas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_contas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `tipo` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_contas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `categoria_contas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_contas`
--

LOCK TABLES `categoria_contas` WRITE;
/*!40000 ALTER TABLE `categoria_contas` DISABLE KEYS */;
INSERT INTO `categoria_contas` VALUES (1,'Compras',1,'pagar','2023-08-23 12:55:32','2023-08-23 12:55:32'),(2,'Vendas',1,'receber','2023-08-23 12:55:32','2023-08-23 12:55:32');
/*!40000 ALTER TABLE `categoria_contas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_despesa_ctes`
--

DROP TABLE IF EXISTS `categoria_despesa_ctes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_despesa_ctes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_despesa_ctes_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `categoria_despesa_ctes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_despesa_ctes`
--

LOCK TABLES `categoria_despesa_ctes` WRITE;
/*!40000 ALTER TABLE `categoria_despesa_ctes` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_despesa_ctes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_destaque_master_deliveries`
--

DROP TABLE IF EXISTS `categoria_destaque_master_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_destaque_master_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_destaque_master_deliveries`
--

LOCK TABLES `categoria_destaque_master_deliveries` WRITE;
/*!40000 ALTER TABLE `categoria_destaque_master_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_destaque_master_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_empresas`
--

DROP TABLE IF EXISTS `categoria_empresas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_empresas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `categoria_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_empresas_empresa_id_foreign` (`empresa_id`),
  KEY `categoria_empresas_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `categoria_empresas_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_master_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `categoria_empresas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_empresas`
--

LOCK TABLES `categoria_empresas` WRITE;
/*!40000 ALTER TABLE `categoria_empresas` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_empresas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_ifoods`
--

DROP TABLE IF EXISTS `categoria_ifoods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_ifoods` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `id_ifood` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_ifoods_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `categoria_ifoods_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_ifoods`
--

LOCK TABLES `categoria_ifoods` WRITE;
/*!40000 ALTER TABLE `categoria_ifoods` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_ifoods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_loja_segmentos`
--

DROP TABLE IF EXISTS `categoria_loja_segmentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_loja_segmentos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` int unsigned NOT NULL,
  `loja_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_loja_segmentos_categoria_id_foreign` (`categoria_id`),
  KEY `categoria_loja_segmentos_loja_id_foreign` (`loja_id`),
  CONSTRAINT `categoria_loja_segmentos_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_master_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `categoria_loja_segmentos_loja_id_foreign` FOREIGN KEY (`loja_id`) REFERENCES `delivery_configs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_loja_segmentos`
--

LOCK TABLES `categoria_loja_segmentos` WRITE;
/*!40000 ALTER TABLE `categoria_loja_segmentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_loja_segmentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_master_deliveries`
--

DROP TABLE IF EXISTS `categoria_master_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_master_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_master_deliveries`
--

LOCK TABLES `categoria_master_deliveries` WRITE;
/*!40000 ALTER TABLE `categoria_master_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_master_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_post_blog_ecommerces`
--

DROP TABLE IF EXISTS `categoria_post_blog_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_post_blog_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_post_blog_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `categoria_post_blog_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_post_blog_ecommerces`
--

LOCK TABLES `categoria_post_blog_ecommerces` WRITE;
/*!40000 ALTER TABLE `categoria_post_blog_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_post_blog_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_produto_deliveries`
--

DROP TABLE IF EXISTS `categoria_produto_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_produto_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_pizza` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_produto_deliveries_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `categoria_produto_deliveries_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_produto_deliveries`
--

LOCK TABLES `categoria_produto_deliveries` WRITE;
/*!40000 ALTER TABLE `categoria_produto_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_produto_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_produto_ecommerces`
--

DROP TABLE IF EXISTS `categoria_produto_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_produto_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destaque` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_produto_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `categoria_produto_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_produto_ecommerces`
--

LOCK TABLES `categoria_produto_ecommerces` WRITE;
/*!40000 ALTER TABLE `categoria_produto_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_produto_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_servicos`
--

DROP TABLE IF EXISTS `categoria_servicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_servicos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categoria_servicos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `categoria_servicos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_servicos`
--

LOCK TABLES `categoria_servicos` WRITE;
/*!40000 ALTER TABLE `categoria_servicos` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria_servicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categorias_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `categorias_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `certificados`
--

DROP TABLE IF EXISTS `certificados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certificados` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `arquivo` blob NOT NULL,
  `senha` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `certificados_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `certificados_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `certificados`
--

LOCK TABLES `certificados` WRITE;
/*!40000 ALTER TABLE `certificados` DISABLE KEYS */;
/*!40000 ALTER TABLE `certificados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cidade_deliveries`
--

DROP TABLE IF EXISTS `cidade_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cidade_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cidade_deliveries`
--

LOCK TABLES `cidade_deliveries` WRITE;
/*!40000 ALTER TABLE `cidade_deliveries` DISABLE KEYS */;
INSERT INTO `cidade_deliveries` VALUES (1,'Jaguariaíva','PR','84200-000','2023-08-23 12:55:50','2023-08-23 12:55:50');
/*!40000 ALTER TABLE `cidade_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cidades`
--

DROP TABLE IF EXISTS `cidades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cidades` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5571 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cidades`
--

LOCK TABLES `cidades` WRITE;
/*!40000 ALTER TABLE `cidades` DISABLE KEYS */;
INSERT INTO `cidades` VALUES (1,'1100015','Alta Floresta D\'Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(2,'1100023','Ariquemes','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(3,'1100031','Cabixi','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(4,'1100049','Cacoal','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(5,'1100056','Cerejeiras','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(6,'1100064','Colorado do Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(7,'1100072','Corumbiara','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(8,'1100080','Costa Marques','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(9,'1100098','Espigão D\'Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(10,'1100106','Guajará-Mirim','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(11,'1100114','Jaru','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(12,'1100122','Ji-Paraná','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(13,'1100130','Machadinho D\'Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(14,'1100148','Nova Brasilândia D\'Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(15,'1100155','Ouro Preto do Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(16,'1100189','Pimenta Bueno','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(17,'1100205','Porto Velho','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(18,'1100254','Presidente Médici','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(19,'1100262','Rio Crespo','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(20,'1100288','Rolim de Moura','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(21,'1100296','Santa Luzia D\'Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(22,'1100304','Vilhena','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(23,'1100320','São Miguel do Guaporé','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(24,'1100338','Nova Mamoré','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(25,'1100346','Alvorada D\'Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(26,'1100379','Alto Alegre dos Parecis','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(27,'1100403','Alto Paraíso','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(28,'1100452','Buritis','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(29,'1100502','Novo Horizonte do Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(30,'1100601','Cacaulândia','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(31,'1100700','Campo Novo de Rondônia','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(32,'1100809','Candeias do Jamari','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(33,'1100908','Castanheiras','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(34,'1100924','Chupinguaia','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(35,'1100940','Cujubim','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(36,'1101005','Governador Jorge Teixeira','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(37,'1101104','Itapuã do Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(38,'1101203','Ministro Andreazza','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(39,'1101302','Mirante da Serra','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(40,'1101401','Monte Negro','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(41,'1101435','Nova União','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(42,'1101450','Parecis','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(43,'1101468','Pimenteiras do Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(44,'1101476','Primavera de Rondônia','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(45,'1101484','São Felipe D\'Oeste','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(46,'1101492','São Francisco do Guaporé','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(47,'1101500','Seringueiras','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(48,'1101559','Teixeirópolis','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(49,'1101609','Theobroma','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(50,'1101708','Urupá','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(51,'1101757','Vale do Anari','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(52,'1101807','Vale do Paraíso','RO','2023-08-23 12:55:32','2023-08-23 12:55:32'),(53,'1200013','Acrelândia','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(54,'1200054','Assis Brasil','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(55,'1200104','Brasiléia','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(56,'1200138','Bujari','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(57,'1200179','Capixaba','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(58,'1200203','Cruzeiro do Sul','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(59,'1200252','Epitaciolândia','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(60,'1200302','Feijó','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(61,'1200328','Jordão','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(62,'1200336','Mâncio Lima','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(63,'1200344','Manoel Urbano','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(64,'1200351','Marechal Thaumaturgo','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(65,'1200385','Plácido de Castro','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(66,'1200393','Porto Walter','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(67,'1200401','Rio Branco','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(68,'1200427','Rodrigues Alves','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(69,'1200435','Santa Rosa do Purus','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(70,'1200450','Senador Guiomard','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(71,'1200500','Sena Madureira','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(72,'1200609','Tarauacá','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(73,'1200708','Xapuri','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(74,'1200807','Porto Acre','AC','2023-08-23 12:55:32','2023-08-23 12:55:32'),(75,'1300029','Alvarães','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(76,'1300060','Amaturá','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(77,'1300086','Anamã','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(78,'1300102','Anori','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(79,'1300144','Apuí','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(80,'1300201','Atalaia do Norte','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(81,'1300300','Autazes','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(82,'1300409','Barcelos','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(83,'1300508','Barreirinha','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(84,'1300607','Benjamin Constant','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(85,'1300631','Beruri','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(86,'1300680','Boa Vista do Ramos','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(87,'1300706','Boca do Acre','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(88,'1300805','Borba','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(89,'1300839','Caapiranga','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(90,'1300904','Canutama','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(91,'1301001','Carauari','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(92,'1301100','Careiro','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(93,'1301159','Careiro da Várzea','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(94,'1301209','Coari','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(95,'1301308','Codajás','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(96,'1301407','Eirunepé','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(97,'1301506','Envira','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(98,'1301605','Fonte Boa','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(99,'1301654','Guajará','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(100,'1301704','Humaitá','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(101,'1301803','Ipixuna','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(102,'1301852','Iranduba','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(103,'1301902','Itacoatiara','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(104,'1301951','Itamarati','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(105,'1302009','Itapiranga','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(106,'1302108','Japurá','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(107,'1302207','Juruá','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(108,'1302306','Jutaí','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(109,'1302405','Lábrea','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(110,'1302504','Manacapuru','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(111,'1302553','Manaquiri','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(112,'1302603','Manaus','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(113,'1302702','Manicoré','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(114,'1302801','Maraã','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(115,'1302900','Maués','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(116,'1303007','Nhamundá','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(117,'1303106','Nova Olinda do Norte','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(118,'1303205','Novo Airão','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(119,'1303304','Novo Aripuanã','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(120,'1303403','Parintins','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(121,'1303502','Pauini','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(122,'1303536','Presidente Figueiredo','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(123,'1303569','Rio Preto da Eva','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(124,'1303601','Santa Isabel do Rio Negro','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(125,'1303700','Santo Antônio do Içá','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(126,'1303809','São Gabriel da Cachoeira','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(127,'1303908','São Paulo de Olivença','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(128,'1303957','São Sebastião do Uatumã','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(129,'1304005','Silves','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(130,'1304062','Tabatinga','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(131,'1304104','Tapauá','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(132,'1304203','Tefé','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(133,'1304237','Tonantins','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(134,'1304260','Uarini','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(135,'1304302','Urucará','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(136,'1304401','Urucurituba','AM','2023-08-23 12:55:32','2023-08-23 12:55:32'),(137,'1400027','Amajari','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(138,'1400050','Alto Alegre','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(139,'1400100','Boa Vista','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(140,'1400159','Bonfim','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(141,'1400175','Cantá','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(142,'1400209','Caracaraí','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(143,'1400233','Caroebe','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(144,'1400282','Iracema','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(145,'1400308','Mucajaí','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(146,'1400407','Normandia','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(147,'1400456','Pacaraima','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(148,'1400472','Rorainópolis','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(149,'1400506','São João da Baliza','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(150,'1400605','São Luiz','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(151,'1400704','Uiramutã','RR','2023-08-23 12:55:32','2023-08-23 12:55:32'),(152,'1500107','Abaetetuba','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(153,'1500131','Abel Figueiredo','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(154,'1500206','Acará','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(155,'1500305','Afuá','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(156,'1500347','Água Azul do Norte','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(157,'1500404','Alenquer','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(158,'1500503','Almeirim','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(159,'1500602','Altamira','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(160,'1500701','Anajás','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(161,'1500800','Ananindeua','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(162,'1500859','Anapu','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(163,'1500909','Augusto Corrêa','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(164,'1500958','Aurora do Pará','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(165,'1501006','Aveiro','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(166,'1501105','Bagre','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(167,'1501204','Baião','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(168,'1501253','Bannach','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(169,'1501303','Barcarena','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(170,'1501402','Belém','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(171,'1501451','Belterra','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(172,'1501501','Benevides','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(173,'1501576','Bom Jesus do Tocantins','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(174,'1501600','Bonito','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(175,'1501709','Bragança','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(176,'1501725','Brasil Novo','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(177,'1501758','Brejo Grande do Araguaia','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(178,'1501782','Breu Branco','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(179,'1501808','Breves','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(180,'1501907','Bujaru','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(181,'1501956','Cachoeira do Piriá','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(182,'1502004','Cachoeira do Arari','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(183,'1502103','Cametá','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(184,'1502152','Canaã dos Carajás','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(185,'1502202','Capanema','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(186,'1502301','Capitão Poço','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(187,'1502400','Castanhal','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(188,'1502509','Chaves','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(189,'1502608','Colares','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(190,'1502707','Conceição do Araguaia','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(191,'1502756','Concórdia do Pará','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(192,'1502764','Cumaru do Norte','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(193,'1502772','Curionópolis','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(194,'1502806','Curralinho','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(195,'1502855','Curuá','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(196,'1502905','Curuçá','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(197,'1502939','Dom Eliseu','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(198,'1502954','Eldorado dos Carajás','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(199,'1503002','Faro','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(200,'1503044','Floresta do Araguaia','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(201,'1503077','Garrafão do Norte','PA','2023-08-23 12:55:32','2023-08-23 12:55:32'),(202,'1503093','Goianésia do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(203,'1503101','Gurupá','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(204,'1503200','Igarapé-Açu','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(205,'1503309','Igarapé-Miri','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(206,'1503408','Inhangapi','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(207,'1503457','Ipixuna do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(208,'1503507','Irituia','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(209,'1503606','Itaituba','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(210,'1503705','Itupiranga','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(211,'1503754','Jacareacanga','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(212,'1503804','Jacundá','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(213,'1503903','Juruti','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(214,'1504000','Limoeiro do Ajuru','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(215,'1504059','Mãe do Rio','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(216,'1504109','Magalhães Barata','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(217,'1504208','Marabá','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(218,'1504307','Maracanã','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(219,'1504406','Marapanim','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(220,'1504422','Marituba','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(221,'1504455','Medicilândia','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(222,'1504505','Melgaço','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(223,'1504604','Mocajuba','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(224,'1504703','Moju','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(225,'1504752','Mojuí dos Campos','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(226,'1504802','Monte Alegre','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(227,'1504901','Muaná','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(228,'1504950','Nova Esperança do Piriá','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(229,'1504976','Nova Ipixuna','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(230,'1505007','Nova Timboteua','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(231,'1505031','Novo Progresso','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(232,'1505064','Novo Repartimento','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(233,'1505106','Óbidos','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(234,'1505205','Oeiras do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(235,'1505304','Oriximiná','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(236,'1505403','Ourém','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(237,'1505437','Ourilândia do Norte','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(238,'1505486','Pacajá','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(239,'1505494','Palestina do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(240,'1505502','Paragominas','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(241,'1505536','Parauapebas','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(242,'1505551','Pau D\'Arco','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(243,'1505601','Peixe-Boi','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(244,'1505635','Piçarra','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(245,'1505650','Placas','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(246,'1505700','Ponta de Pedras','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(247,'1505809','Portel','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(248,'1505908','Porto de Moz','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(249,'1506005','Prainha','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(250,'1506104','Primavera','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(251,'1506112','Quatipuru','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(252,'1506138','Redenção','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(253,'1506161','Rio Maria','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(254,'1506187','Rondon do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(255,'1506195','Rurópolis','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(256,'1506203','Salinópolis','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(257,'1506302','Salvaterra','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(258,'1506351','Santa Bárbara do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(259,'1506401','Santa Cruz do Arari','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(260,'1506500','Santa Isabel do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(261,'1506559','Santa Luzia do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(262,'1506583','Santa Maria das Barreiras','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(263,'1506609','Santa Maria do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(264,'1506708','Santana do Araguaia','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(265,'1506807','Santarém','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(266,'1506906','Santarém Novo','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(267,'1507003','Santo Antônio do Tauá','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(268,'1507102','São Caetano de Odivelas','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(269,'1507151','São Domingos do Araguaia','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(270,'1507201','São Domingos do Capim','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(271,'1507300','São Félix do Xingu','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(272,'1507409','São Francisco do Pará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(273,'1507458','São Geraldo do Araguaia','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(274,'1507466','São João da Ponta','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(275,'1507474','São João de Pirabas','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(276,'1507508','São João do Araguaia','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(277,'1507607','São Miguel do Guamá','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(278,'1507706','São Sebastião da Boa Vista','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(279,'1507755','Sapucaia','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(280,'1507805','Senador José Porfírio','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(281,'1507904','Soure','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(282,'1507953','Tailândia','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(283,'1507961','Terra Alta','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(284,'1507979','Terra Santa','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(285,'1508001','Tomé-Açu','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(286,'1508035','Tracuateua','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(287,'1508050','Trairão','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(288,'1508084','Tucumã','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(289,'1508100','Tucuruí','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(290,'1508126','Ulianópolis','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(291,'1508159','Uruará','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(292,'1508209','Vigia','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(293,'1508308','Viseu','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(294,'1508357','Vitória do Xingu','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(295,'1508407','Xinguara','PA','2023-08-23 12:55:33','2023-08-23 12:55:33'),(296,'1600055','Serra do Navio','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(297,'1600105','Amapá','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(298,'1600154','Pedra Branca do Amapari','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(299,'1600204','Calçoene','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(300,'1600212','Cutias','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(301,'1600238','Ferreira Gomes','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(302,'1600253','Itaubal','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(303,'1600279','Laranjal do Jari','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(304,'1600303','Macapá','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(305,'1600402','Mazagão','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(306,'1600501','Oiapoque','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(307,'1600535','Porto Grande','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(308,'1600550','Pracuúba','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(309,'1600600','Santana','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(310,'1600709','Tartarugalzinho','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(311,'1600808','Vitória do Jari','AP','2023-08-23 12:55:33','2023-08-23 12:55:33'),(312,'1700251','Abreulândia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(313,'1700301','Aguiarnópolis','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(314,'1700350','Aliança do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(315,'1700400','Almas','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(316,'1700707','Alvorada','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(317,'1701002','Ananás','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(318,'1701051','Angico','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(319,'1701101','Aparecida do Rio Negro','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(320,'1701309','Aragominas','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(321,'1701903','Araguacema','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(322,'1702000','Araguaçu','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(323,'1702109','Araguaína','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(324,'1702158','Araguanã','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(325,'1702208','Araguatins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(326,'1702307','Arapoema','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(327,'1702406','Arraias','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(328,'1702554','Augustinópolis','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(329,'1702703','Aurora do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(330,'1702901','Axixá do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(331,'1703008','Babaçulândia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(332,'1703057','Bandeirantes do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(333,'1703073','Barra do Ouro','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(334,'1703107','Barrolândia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(335,'1703206','Bernardo Sayão','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(336,'1703305','Bom Jesus do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(337,'1703602','Brasilândia do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(338,'1703701','Brejinho de Nazaré','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(339,'1703800','Buriti do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(340,'1703826','Cachoeirinha','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(341,'1703842','Campos Lindos','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(342,'1703867','Cariri do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(343,'1703883','Carmolândia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(344,'1703891','Carrasco Bonito','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(345,'1703909','Caseara','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(346,'1704105','Centenário','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(347,'1704600','Chapada de Areia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(348,'1705102','Chapada da Natividade','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(349,'1705508','Colinas do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(350,'1705557','Combinado','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(351,'1705607','Conceição do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(352,'1706001','Couto Magalhães','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(353,'1706100','Cristalândia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(354,'1706258','Crixás do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(355,'1706506','Darcinópolis','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(356,'1707009','Dianópolis','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(357,'1707108','Divinópolis do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(358,'1707207','Dois Irmãos do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(359,'1707306','Dueré','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(360,'1707405','Esperantina','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(361,'1707553','Fátima','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(362,'1707652','Figueirópolis','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(363,'1707702','Filadélfia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(364,'1708205','Formoso do Araguaia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(365,'1708254','Fortaleza do Tabocão','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(366,'1708304','Goianorte','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(367,'1709005','Goiatins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(368,'1709302','Guaraí','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(369,'1709500','Gurupi','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(370,'1709807','Ipueiras','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(371,'1710508','Itacajá','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(372,'1710706','Itaguatins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(373,'1710904','Itapiratins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(374,'1711100','Itaporã do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(375,'1711506','Jaú do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(376,'1711803','Juarina','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(377,'1711902','Lagoa da Confusão','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(378,'1711951','Lagoa do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(379,'1712009','Lajeado','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(380,'1712157','Lavandeira','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(381,'1712405','Lizarda','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(382,'1712454','Luzinópolis','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(383,'1712504','Marianópolis do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(384,'1712702','Mateiros','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(385,'1712801','Maurilândia do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(386,'1713205','Miracema do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(387,'1713304','Miranorte','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(388,'1713601','Monte do Carmo','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(389,'1713700','Monte Santo do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(390,'1713809','Palmeiras do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(391,'1713957','Muricilândia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(392,'1714203','Natividade','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(393,'1714302','Nazaré','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(394,'1714880','Nova Olinda','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(395,'1715002','Nova Rosalândia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(396,'1715101','Novo Acordo','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(397,'1715150','Novo Alegre','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(398,'1715259','Novo Jardim','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(399,'1715507','Oliveira de Fátima','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(400,'1715705','Palmeirante','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(401,'1715754','Palmeirópolis','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(402,'1716109','Paraíso do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(403,'1716208','Paranã','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(404,'1716307','Pau D\'Arco','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(405,'1716505','Pedro Afonso','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(406,'1716604','Peixe','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(407,'1716653','Pequizeiro','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(408,'1716703','Colméia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(409,'1717008','Pindorama do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(410,'1717206','Piraquê','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(411,'1717503','Pium','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(412,'1717800','Ponte Alta do Bom Jesus','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(413,'1717909','Ponte Alta do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(414,'1718006','Porto Alegre do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(415,'1718204','Porto Nacional','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(416,'1718303','Praia Norte','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(417,'1718402','Presidente Kennedy','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(418,'1718451','Pugmil','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(419,'1718501','Recursolândia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(420,'1718550','Riachinho','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(421,'1718659','Rio da Conceição','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(422,'1718709','Rio dos Bois','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(423,'1718758','Rio Sono','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(424,'1718808','Sampaio','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(425,'1718840','Sandolândia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(426,'1718865','Santa Fé do Araguaia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(427,'1718881','Santa Maria do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(428,'1718899','Santa Rita do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(429,'1718907','Santa Rosa do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(430,'1719004','Santa Tereza do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(431,'1720002','Santa Terezinha do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(432,'1720101','São Bento do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(433,'1720150','São Félix do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(434,'1720200','São Miguel do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(435,'1720259','São Salvador do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(436,'1720309','São Sebastião do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(437,'1720499','São Valério','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(438,'1720655','Silvanópolis','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(439,'1720804','Sítio Novo do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(440,'1720853','Sucupira','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(441,'1720903','Taguatinga','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(442,'1720937','Taipas do Tocantins','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(443,'1720978','Talismã','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(444,'1721000','Palmas','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(445,'1721109','Tocantínia','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(446,'1721208','Tocantinópolis','TO','2023-08-23 12:55:33','2023-08-23 12:55:33'),(447,'1721257','Tupirama','TO','2023-08-23 12:55:34','2023-08-23 12:55:34'),(448,'1721307','Tupiratins','TO','2023-08-23 12:55:34','2023-08-23 12:55:34'),(449,'1722081','Wanderlândia','TO','2023-08-23 12:55:34','2023-08-23 12:55:34'),(450,'1722107','Xambioá','TO','2023-08-23 12:55:34','2023-08-23 12:55:34'),(451,'2100055','Açailândia','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(452,'2100105','Afonso Cunha','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(453,'2100154','Água Doce do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(454,'2100204','Alcântara','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(455,'2100303','Aldeias Altas','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(456,'2100402','Altamira do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(457,'2100436','Alto Alegre do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(458,'2100477','Alto Alegre do Pindaré','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(459,'2100501','Alto Parnaíba','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(460,'2100550','Amapá do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(461,'2100600','Amarante do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(462,'2100709','Anajatuba','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(463,'2100808','Anapurus','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(464,'2100832','Apicum-Açu','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(465,'2100873','Araguanã','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(466,'2100907','Araioses','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(467,'2100956','Arame','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(468,'2101004','Arari','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(469,'2101103','Axixá','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(470,'2101202','Bacabal','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(471,'2101251','Bacabeira','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(472,'2101301','Bacuri','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(473,'2101350','Bacurituba','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(474,'2101400','Balsas','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(475,'2101509','Barão de Grajaú','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(476,'2101608','Barra do Corda','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(477,'2101707','Barreirinhas','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(478,'2101731','Belágua','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(479,'2101772','Bela Vista do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(480,'2101806','Benedito Leite','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(481,'2101905','Bequimão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(482,'2101939','Bernardo do Mearim','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(483,'2101970','Boa Vista do Gurupi','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(484,'2102002','Bom Jardim','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(485,'2102036','Bom Jesus das Selvas','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(486,'2102077','Bom Lugar','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(487,'2102101','Brejo','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(488,'2102150','Brejo de Areia','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(489,'2102200','Buriti','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(490,'2102309','Buriti Bravo','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(491,'2102325','Buriticupu','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(492,'2102358','Buritirana','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(493,'2102374','Cachoeira Grande','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(494,'2102408','Cajapió','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(495,'2102507','Cajari','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(496,'2102556','Campestre do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(497,'2102606','Cândido Mendes','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(498,'2102705','Cantanhede','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(499,'2102754','Capinzal do Norte','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(500,'2102804','Carolina','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(501,'2102903','Carutapera','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(502,'2103000','Caxias','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(503,'2103109','Cedral','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(504,'2103125','Central do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(505,'2103158','Centro do Guilherme','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(506,'2103174','Centro Novo do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(507,'2103208','Chapadinha','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(508,'2103257','Cidelândia','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(509,'2103307','Codó','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(510,'2103406','Coelho Neto','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(511,'2103505','Colinas','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(512,'2103554','Conceição do Lago-Açu','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(513,'2103604','Coroatá','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(514,'2103703','Cururupu','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(515,'2103752','Davinópolis','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(516,'2103802','Dom Pedro','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(517,'2103901','Duque Bacelar','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(518,'2104008','Esperantinópolis','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(519,'2104057','Estreito','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(520,'2104073','Feira Nova do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(521,'2104081','Fernando Falcão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(522,'2104099','Formosa da Serra Negra','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(523,'2104107','Fortaleza dos Nogueiras','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(524,'2104206','Fortuna','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(525,'2104305','Godofredo Viana','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(526,'2104404','Gonçalves Dias','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(527,'2104503','Governador Archer','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(528,'2104552','Governador Edison Lobão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(529,'2104602','Governador Eugênio Barros','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(530,'2104628','Governador Luiz Rocha','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(531,'2104651','Governador Newton Bello','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(532,'2104677','Governador Nunes Freire','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(533,'2104701','Graça Aranha','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(534,'2104800','Grajaú','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(535,'2104909','Guimarães','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(536,'2105005','Humberto de Campos','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(537,'2105104','Icatu','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(538,'2105153','Igarapé do Meio','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(539,'2105203','Igarapé Grande','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(540,'2105302','Imperatriz','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(541,'2105351','Itaipava do Grajaú','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(542,'2105401','Itapecuru Mirim','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(543,'2105427','Itinga do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(544,'2105450','Jatobá','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(545,'2105476','Jenipapo dos Vieiras','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(546,'2105500','João Lisboa','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(547,'2105609','Joselândia','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(548,'2105658','Junco do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(549,'2105708','Lago da Pedra','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(550,'2105807','Lago do Junco','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(551,'2105906','Lago Verde','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(552,'2105922','Lagoa do Mato','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(553,'2105948','Lago dos Rodrigues','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(554,'2105963','Lagoa Grande do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(555,'2105989','Lajeado Novo','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(556,'2106003','Lima Campos','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(557,'2106102','Loreto','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(558,'2106201','Luís Domingues','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(559,'2106300','Magalhães de Almeida','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(560,'2106326','Maracaçumé','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(561,'2106359','Marajá do Sena','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(562,'2106375','Maranhãozinho','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(563,'2106409','Mata Roma','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(564,'2106508','Matinha','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(565,'2106607','Matões','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(566,'2106631','Matões do Norte','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(567,'2106672','Milagres do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(568,'2106706','Mirador','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(569,'2106755','Miranda do Norte','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(570,'2106805','Mirinzal','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(571,'2106904','Monção','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(572,'2107001','Montes Altos','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(573,'2107100','Morros','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(574,'2107209','Nina Rodrigues','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(575,'2107258','Nova Colinas','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(576,'2107308','Nova Iorque','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(577,'2107357','Nova Olinda do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(578,'2107407','Olho D\'Água das Cunhãs','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(579,'2107456','Olinda Nova do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(580,'2107506','Paço do Lumiar','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(581,'2107605','Palmeirândia','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(582,'2107704','Paraibano','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(583,'2107803','Parnarama','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(584,'2107902','Passagem Franca','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(585,'2108009','Pastos Bons','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(586,'2108058','Paulino Neves','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(587,'2108108','Paulo Ramos','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(588,'2108207','Pedreiras','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(589,'2108256','Pedro do Rosário','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(590,'2108306','Penalva','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(591,'2108405','Peri Mirim','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(592,'2108454','Peritoró','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(593,'2108504','Pindaré-Mirim','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(594,'2108603','Pinheiro','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(595,'2108702','Pio XII','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(596,'2108801','Pirapemas','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(597,'2108900','Poção de Pedras','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(598,'2109007','Porto Franco','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(599,'2109056','Porto Rico do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(600,'2109106','Presidente Dutra','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(601,'2109205','Presidente Juscelino','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(602,'2109239','Presidente Médici','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(603,'2109270','Presidente Sarney','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(604,'2109304','Presidente Vargas','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(605,'2109403','Primeira Cruz','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(606,'2109452','Raposa','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(607,'2109502','Riachão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(608,'2109551','Ribamar Fiquene','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(609,'2109601','Rosário','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(610,'2109700','Sambaíba','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(611,'2109759','Santa Filomena do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(612,'2109809','Santa Helena','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(613,'2109908','Santa Inês','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(614,'2110005','Santa Luzia','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(615,'2110039','Santa Luzia do Paruá','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(616,'2110104','Santa Quitéria do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(617,'2110203','Santa Rita','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(618,'2110237','Santana do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(619,'2110278','Santo Amaro do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(620,'2110302','Santo Antônio dos Lopes','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(621,'2110401','São Benedito do Rio Preto','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(622,'2110500','São Bento','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(623,'2110609','São Bernardo','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(624,'2110658','São Domingos do Azeitão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(625,'2110708','São Domingos do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(626,'2110807','São Félix de Balsas','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(627,'2110856','São Francisco do Brejão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(628,'2110906','São Francisco do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(629,'2111003','São João Batista','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(630,'2111029','São João do Carú','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(631,'2111052','São João do Paraíso','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(632,'2111078','São João do Soter','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(633,'2111102','São João dos Patos','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(634,'2111201','São José de Ribamar','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(635,'2111250','São José dos Basílios','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(636,'2111300','São Luís','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(637,'2111409','São Luís Gonzaga do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(638,'2111508','São Mateus do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(639,'2111532','São Pedro da Água Branca','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(640,'2111573','São Pedro dos Crentes','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(641,'2111607','São Raimundo das Mangabeiras','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(642,'2111631','São Raimundo do Doca Bezerra','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(643,'2111672','São Roberto','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(644,'2111706','São Vicente Ferrer','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(645,'2111722','Satubinha','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(646,'2111748','Senador Alexandre Costa','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(647,'2111763','Senador La Rocque','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(648,'2111789','Serrano do Maranhão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(649,'2111805','Sítio Novo','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(650,'2111904','Sucupira do Norte','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(651,'2111953','Sucupira do Riachão','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(652,'2112001','Tasso Fragoso','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(653,'2112100','Timbiras','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(654,'2112209','Timon','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(655,'2112233','Trizidela do Vale','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(656,'2112274','Tufilândia','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(657,'2112308','Tuntum','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(658,'2112407','Turiaçu','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(659,'2112456','Turilândia','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(660,'2112506','Tutóia','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(661,'2112605','Urbano Santos','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(662,'2112704','Vargem Grande','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(663,'2112803','Viana','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(664,'2112852','Vila Nova dos Martírios','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(665,'2112902','Vitória do Mearim','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(666,'2113009','Vitorino Freire','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(667,'2114007','Zé Doca','MA','2023-08-23 12:55:34','2023-08-23 12:55:34'),(668,'2200053','Acauã','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(669,'2200103','Agricolândia','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(670,'2200202','Água Branca','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(671,'2200251','Alagoinha do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(672,'2200277','Alegrete do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(673,'2200301','Alto Longá','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(674,'2200400','Altos','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(675,'2200459','Alvorada do Gurguéia','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(676,'2200509','Amarante','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(677,'2200608','Angical do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(678,'2200707','Anísio de Abreu','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(679,'2200806','Antônio Almeida','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(680,'2200905','Aroazes','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(681,'2200954','Aroeiras do Itaim','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(682,'2201002','Arraial','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(683,'2201051','Assunção do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(684,'2201101','Avelino Lopes','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(685,'2201150','Baixa Grande do Ribeiro','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(686,'2201176','Barra D\'Alcântara','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(687,'2201200','Barras','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(688,'2201309','Barreiras do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(689,'2201408','Barro Duro','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(690,'2201507','Batalha','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(691,'2201556','Bela Vista do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(692,'2201572','Belém do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(693,'2201606','Beneditinos','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(694,'2201705','Bertolínia','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(695,'2201739','Betânia do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(696,'2201770','Boa Hora','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(697,'2201804','Bocaina','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(698,'2201903','Bom Jesus','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(699,'2201919','Bom Princípio do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(700,'2201929','Bonfim do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(701,'2201945','Boqueirão do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(702,'2201960','Brasileira','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(703,'2201988','Brejo do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(704,'2202000','Buriti dos Lopes','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(705,'2202026','Buriti dos Montes','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(706,'2202059','Cabeceiras do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(707,'2202075','Cajazeiras do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(708,'2202083','Cajueiro da Praia','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(709,'2202091','Caldeirão Grande do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(710,'2202109','Campinas do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(711,'2202117','Campo Alegre do Fidalgo','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(712,'2202133','Campo Grande do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(713,'2202174','Campo Largo do Piauí','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(714,'2202208','Campo Maior','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(715,'2202251','Canavieira','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(716,'2202307','Canto do Buriti','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(717,'2202406','Capitão de Campos','PI','2023-08-23 12:55:34','2023-08-23 12:55:34'),(718,'2202455','Capitão Gervásio Oliveira','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(719,'2202505','Caracol','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(720,'2202539','Caraúbas do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(721,'2202554','Caridade do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(722,'2202604','Castelo do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(723,'2202653','Caxingó','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(724,'2202703','Cocal','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(725,'2202711','Cocal de Telha','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(726,'2202729','Cocal dos Alves','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(727,'2202737','Coivaras','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(728,'2202752','Colônia do Gurguéia','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(729,'2202778','Colônia do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(730,'2202802','Conceição do Canindé','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(731,'2202851','Coronel José Dias','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(732,'2202901','Corrente','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(733,'2203008','Cristalândia do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(734,'2203107','Cristino Castro','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(735,'2203206','Curimatá','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(736,'2203230','Currais','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(737,'2203255','Curralinhos','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(738,'2203271','Curral Novo do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(739,'2203305','Demerval Lobão','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(740,'2203354','Dirceu Arcoverde','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(741,'2203404','Dom Expedito Lopes','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(742,'2203420','Domingos Mourão','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(743,'2203453','Dom Inocêncio','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(744,'2203503','Elesbão Veloso','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(745,'2203602','Eliseu Martins','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(746,'2203701','Esperantina','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(747,'2203750','Fartura do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(748,'2203800','Flores do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(749,'2203859','Floresta do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(750,'2203909','Floriano','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(751,'2204006','Francinópolis','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(752,'2204105','Francisco Ayres','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(753,'2204154','Francisco Macedo','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(754,'2204204','Francisco Santos','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(755,'2204303','Fronteiras','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(756,'2204352','Geminiano','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(757,'2204402','Gilbués','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(758,'2204501','Guadalupe','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(759,'2204550','Guaribas','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(760,'2204600','Hugo Napoleão','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(761,'2204659','Ilha Grande','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(762,'2204709','Inhuma','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(763,'2204808','Ipiranga do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(764,'2204907','Isaías Coelho','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(765,'2205003','Itainópolis','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(766,'2205102','Itaueira','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(767,'2205151','Jacobina do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(768,'2205201','Jaicós','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(769,'2205250','Jardim do Mulato','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(770,'2205276','Jatobá do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(771,'2205300','Jerumenha','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(772,'2205359','João Costa','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(773,'2205409','Joaquim Pires','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(774,'2205458','Joca Marques','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(775,'2205508','José de Freitas','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(776,'2205516','Juazeiro do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(777,'2205524','Júlio Borges','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(778,'2205532','Jurema','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(779,'2205540','Lagoinha do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(780,'2205557','Lagoa Alegre','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(781,'2205565','Lagoa do Barro do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(782,'2205573','Lagoa de São Francisco','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(783,'2205581','Lagoa do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(784,'2205599','Lagoa do Sítio','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(785,'2205607','Landri Sales','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(786,'2205706','Luís Correia','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(787,'2205805','Luzilândia','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(788,'2205854','Madeiro','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(789,'2205904','Manoel Emídio','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(790,'2205953','Marcolândia','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(791,'2206001','Marcos Parente','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(792,'2206050','Massapê do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(793,'2206100','Matias Olímpio','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(794,'2206209','Miguel Alves','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(795,'2206308','Miguel Leão','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(796,'2206357','Milton Brandão','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(797,'2206407','Monsenhor Gil','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(798,'2206506','Monsenhor Hipólito','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(799,'2206605','Monte Alegre do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(800,'2206654','Morro Cabeça no Tempo','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(801,'2206670','Morro do Chapéu do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(802,'2206696','Murici dos Portelas','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(803,'2206704','Nazaré do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(804,'2206720','Nazária','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(805,'2206753','Nossa Senhora de Nazaré','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(806,'2206803','Nossa Senhora dos Remédios','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(807,'2206902','Novo Oriente do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(808,'2206951','Novo Santo Antônio','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(809,'2207009','Oeiras','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(810,'2207108','Olho D\'Água do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(811,'2207207','Padre Marcos','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(812,'2207306','Paes Landim','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(813,'2207355','Pajeú do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(814,'2207405','Palmeira do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(815,'2207504','Palmeirais','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(816,'2207553','Paquetá','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(817,'2207603','Parnaguá','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(818,'2207702','Parnaíba','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(819,'2207751','Passagem Franca do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(820,'2207777','Patos do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(821,'2207793','Pau D\'Arco do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(822,'2207801','Paulistana','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(823,'2207850','Pavussu','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(824,'2207900','Pedro II','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(825,'2207934','Pedro Laurentino','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(826,'2207959','Nova Santa Rita','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(827,'2208007','Picos','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(828,'2208106','Pimenteiras','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(829,'2208205','Pio IX','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(830,'2208304','Piracuruca','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(831,'2208403','Piripiri','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(832,'2208502','Porto','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(833,'2208551','Porto Alegre do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(834,'2208601','Prata do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(835,'2208650','Queimada Nova','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(836,'2208700','Redenção do Gurguéia','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(837,'2208809','Regeneração','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(838,'2208858','Riacho Frio','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(839,'2208874','Ribeira do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(840,'2208908','Ribeiro Gonçalves','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(841,'2209005','Rio Grande do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(842,'2209104','Santa Cruz do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(843,'2209153','Santa Cruz dos Milagres','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(844,'2209203','Santa Filomena','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(845,'2209302','Santa Luz','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(846,'2209351','Santana do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(847,'2209377','Santa Rosa do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(848,'2209401','Santo Antônio de Lisboa','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(849,'2209450','Santo Antônio dos Milagres','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(850,'2209500','Santo Inácio do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(851,'2209559','São Braz do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(852,'2209609','São Félix do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(853,'2209658','São Francisco de Assis do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(854,'2209708','São Francisco do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(855,'2209757','São Gonçalo do Gurguéia','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(856,'2209807','São Gonçalo do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(857,'2209856','São João da Canabrava','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(858,'2209872','São João da Fronteira','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(859,'2209906','São João da Serra','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(860,'2209955','São João da Varjota','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(861,'2209971','São João do Arraial','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(862,'2210003','São João do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(863,'2210052','São José do Divino','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(864,'2210102','São José do Peixe','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(865,'2210201','São José do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(866,'2210300','São Julião','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(867,'2210359','São Lourenço do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(868,'2210375','São Luis do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(869,'2210383','São Miguel da Baixa Grande','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(870,'2210391','São Miguel do Fidalgo','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(871,'2210409','São Miguel do Tapuio','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(872,'2210508','São Pedro do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(873,'2210607','São Raimundo Nonato','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(874,'2210623','Sebastião Barros','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(875,'2210631','Sebastião Leal','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(876,'2210656','Sigefredo Pacheco','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(877,'2210706','Simões','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(878,'2210805','Simplício Mendes','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(879,'2210904','Socorro do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(880,'2210938','Sussuapara','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(881,'2210953','Tamboril do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(882,'2210979','Tanque do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(883,'2211001','Teresina','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(884,'2211100','União','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(885,'2211209','Uruçuí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(886,'2211308','Valença do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(887,'2211357','Várzea Branca','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(888,'2211407','Várzea Grande','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(889,'2211506','Vera Mendes','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(890,'2211605','Vila Nova do Piauí','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(891,'2211704','Wall Ferraz','PI','2023-08-23 12:55:35','2023-08-23 12:55:35'),(892,'2300101','Abaiara','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(893,'2300150','Acarape','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(894,'2300200','Acaraú','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(895,'2300309','Acopiara','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(896,'2300408','Aiuaba','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(897,'2300507','Alcântaras','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(898,'2300606','Altaneira','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(899,'2300705','Alto Santo','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(900,'2300754','Amontada','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(901,'2300804','Antonina do Norte','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(902,'2300903','Apuiarés','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(903,'2301000','Aquiraz','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(904,'2301109','Aracati','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(905,'2301208','Aracoiaba','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(906,'2301257','Ararendá','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(907,'2301307','Araripe','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(908,'2301406','Aratuba','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(909,'2301505','Arneiroz','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(910,'2301604','Assaré','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(911,'2301703','Aurora','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(912,'2301802','Baixio','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(913,'2301851','Banabuiú','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(914,'2301901','Barbalha','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(915,'2301950','Barreira','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(916,'2302008','Barro','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(917,'2302057','Barroquinha','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(918,'2302107','Baturité','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(919,'2302206','Beberibe','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(920,'2302305','Bela Cruz','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(921,'2302404','Boa Viagem','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(922,'2302503','Brejo Santo','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(923,'2302602','Camocim','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(924,'2302701','Campos Sales','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(925,'2302800','Canindé','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(926,'2302909','Capistrano','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(927,'2303006','Caridade','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(928,'2303105','Cariré','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(929,'2303204','Caririaçu','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(930,'2303303','Cariús','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(931,'2303402','Carnaubal','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(932,'2303501','Cascavel','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(933,'2303600','Catarina','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(934,'2303659','Catunda','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(935,'2303709','Caucaia','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(936,'2303808','Cedro','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(937,'2303907','Chaval','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(938,'2303931','Choró','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(939,'2303956','Chorozinho','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(940,'2304004','Coreaú','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(941,'2304103','Crateús','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(942,'2304202','Crato','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(943,'2304236','Croatá','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(944,'2304251','Cruz','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(945,'2304269','Deputado Irapuan Pinheiro','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(946,'2304277','Ererê','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(947,'2304285','Eusébio','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(948,'2304301','Farias Brito','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(949,'2304350','Forquilha','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(950,'2304400','Fortaleza','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(951,'2304459','Fortim','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(952,'2304509','Frecheirinha','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(953,'2304608','General Sampaio','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(954,'2304657','Graça','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(955,'2304707','Granja','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(956,'2304806','Granjeiro','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(957,'2304905','Groaíras','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(958,'2304954','Guaiúba','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(959,'2305001','Guaraciaba do Norte','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(960,'2305100','Guaramiranga','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(961,'2305209','Hidrolândia','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(962,'2305233','Horizonte','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(963,'2305266','Ibaretama','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(964,'2305308','Ibiapina','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(965,'2305332','Ibicuitinga','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(966,'2305357','Icapuí','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(967,'2305407','Icó','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(968,'2305506','Iguatu','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(969,'2305605','Independência','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(970,'2305654','Ipaporanga','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(971,'2305704','Ipaumirim','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(972,'2305803','Ipu','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(973,'2305902','Ipueiras','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(974,'2306009','Iracema','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(975,'2306108','Irauçuba','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(976,'2306207','Itaiçaba','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(977,'2306256','Itaitinga','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(978,'2306306','Itapagé','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(979,'2306405','Itapipoca','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(980,'2306504','Itapiúna','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(981,'2306553','Itarema','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(982,'2306603','Itatira','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(983,'2306702','Jaguaretama','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(984,'2306801','Jaguaribara','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(985,'2306900','Jaguaribe','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(986,'2307007','Jaguaruana','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(987,'2307106','Jardim','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(988,'2307205','Jati','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(989,'2307254','Jijoca de Jericoacoara','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(990,'2307304','Juazeiro do Norte','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(991,'2307403','Jucás','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(992,'2307502','Lavras da Mangabeira','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(993,'2307601','Limoeiro do Norte','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(994,'2307635','Madalena','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(995,'2307650','Maracanaú','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(996,'2307700','Maranguape','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(997,'2307809','Marco','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(998,'2307908','Martinópole','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(999,'2308005','Massapê','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1000,'2308104','Mauriti','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1001,'2308203','Meruoca','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1002,'2308302','Milagres','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1003,'2308351','Milhã','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1004,'2308377','Miraíma','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1005,'2308401','Missão Velha','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1006,'2308500','Mombaça','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1007,'2308609','Monsenhor Tabosa','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1008,'2308708','Morada Nova','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1009,'2308807','Moraújo','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1010,'2308906','Morrinhos','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1011,'2309003','Mucambo','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1012,'2309102','Mulungu','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1013,'2309201','Nova Olinda','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1014,'2309300','Nova Russas','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1015,'2309409','Novo Oriente','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1016,'2309458','Ocara','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1017,'2309508','Orós','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1018,'2309607','Pacajus','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1019,'2309706','Pacatuba','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1020,'2309805','Pacoti','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1021,'2309904','Pacujá','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1022,'2310001','Palhano','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1023,'2310100','Palmácia','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1024,'2310209','Paracuru','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1025,'2310258','Paraipaba','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1026,'2310308','Parambu','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1027,'2310407','Paramoti','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1028,'2310506','Pedra Branca','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1029,'2310605','Penaforte','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1030,'2310704','Pentecoste','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1031,'2310803','Pereiro','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1032,'2310852','Pindoretama','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1033,'2310902','Piquet Carneiro','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1034,'2310951','Pires Ferreira','CE','2023-08-23 12:55:35','2023-08-23 12:55:35'),(1035,'2311009','Poranga','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1036,'2311108','Porteiras','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1037,'2311207','Potengi','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1038,'2311231','Potiretama','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1039,'2311264','Quiterianópolis','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1040,'2311306','Quixadá','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1041,'2311355','Quixelô','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1042,'2311405','Quixeramobim','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1043,'2311504','Quixeré','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1044,'2311603','Redenção','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1045,'2311702','Reriutaba','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1046,'2311801','Russas','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1047,'2311900','Saboeiro','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1048,'2311959','Salitre','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1049,'2312007','Santana do Acaraú','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1050,'2312106','Santana do Cariri','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1051,'2312205','Santa Quitéria','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1052,'2312304','São Benedito','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1053,'2312403','São Gonçalo do Amarante','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1054,'2312502','São João do Jaguaribe','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1055,'2312601','São Luís do Curu','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1056,'2312700','Senador Pompeu','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1057,'2312809','Senador Sá','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1058,'2312908','Sobral','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1059,'2313005','Solonópole','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1060,'2313104','Tabuleiro do Norte','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1061,'2313203','Tamboril','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1062,'2313252','Tarrafas','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1063,'2313302','Tauá','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1064,'2313351','Tejuçuoca','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1065,'2313401','Tianguá','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1066,'2313500','Trairi','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1067,'2313559','Tururu','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1068,'2313609','Ubajara','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1069,'2313708','Umari','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1070,'2313757','Umirim','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1071,'2313807','Uruburetama','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1072,'2313906','Uruoca','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1073,'2313955','Varjota','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1074,'2314003','Várzea Alegre','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1075,'2314102','Viçosa do Ceará','CE','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1076,'2400109','Acari','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1077,'2400208','Açu','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1078,'2400307','Afonso Bezerra','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1079,'2400406','Água Nova','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1080,'2400505','Alexandria','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1081,'2400604','Almino Afonso','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1082,'2400703','Alto do Rodrigues','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1083,'2400802','Angicos','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1084,'2400901','Antônio Martins','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1085,'2401008','Apodi','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1086,'2401107','Areia Branca','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1087,'2401206','Arês','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1088,'2401305','Augusto Severo','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1089,'2401404','Baía Formosa','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1090,'2401453','Baraúna','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1091,'2401503','Barcelona','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1092,'2401602','Bento Fernandes','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1093,'2401651','Bodó','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1094,'2401701','Bom Jesus','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1095,'2401800','Brejinho','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1096,'2401859','Caiçara do Norte','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1097,'2401909','Caiçara do Rio do Vento','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1098,'2402006','Caicó','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1099,'2402105','Campo Redondo','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1100,'2402204','Canguaretama','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1101,'2402303','Caraúbas','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1102,'2402402','Carnaúba dos Dantas','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1103,'2402501','Carnaubais','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1104,'2402600','Ceará-Mirim','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1105,'2402709','Cerro Corá','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1106,'2402808','Coronel Ezequiel','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1107,'2402907','Coronel João Pessoa','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1108,'2403004','Cruzeta','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1109,'2403103','Currais Novos','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1110,'2403202','Doutor Severiano','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1111,'2403251','Parnamirim','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1112,'2403301','Encanto','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1113,'2403400','Equador','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1114,'2403509','Espírito Santo','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1115,'2403608','Extremoz','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1116,'2403707','Felipe Guerra','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1117,'2403756','Fernando Pedroza','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1118,'2403806','Florânia','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1119,'2403905','Francisco Dantas','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1120,'2404002','Frutuoso Gomes','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1121,'2404101','Galinhos','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1122,'2404200','Goianinha','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1123,'2404309','Governador Dix-Sept Rosado','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1124,'2404408','Grossos','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1125,'2404507','Guamaré','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1126,'2404606','Ielmo Marinho','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1127,'2404705','Ipanguaçu','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1128,'2404804','Ipueira','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1129,'2404853','Itajá','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1130,'2404903','Itaú','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1131,'2405009','Jaçanã','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1132,'2405108','Jandaíra','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1133,'2405207','Janduís','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1134,'2405306','Januário Cicco','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1135,'2405405','Japi','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1136,'2405504','Jardim de Angicos','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1137,'2405603','Jardim de Piranhas','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1138,'2405702','Jardim do Seridó','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1139,'2405801','João Câmara','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1140,'2405900','João Dias','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1141,'2406007','José da Penha','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1142,'2406106','Jucurutu','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1143,'2406155','Jundiá','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1144,'2406205','Lagoa D\'Anta','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1145,'2406304','Lagoa de Pedras','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1146,'2406403','Lagoa de Velhos','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1147,'2406502','Lagoa Nova','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1148,'2406601','Lagoa Salgada','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1149,'2406700','Lajes','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1150,'2406809','Lajes Pintadas','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1151,'2406908','Lucrécia','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1152,'2407005','Luís Gomes','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1153,'2407104','Macaíba','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1154,'2407203','Macau','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1155,'2407252','Major Sales','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1156,'2407302','Marcelino Vieira','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1157,'2407401','Martins','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1158,'2407500','Maxaranguape','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1159,'2407609','Messias Targino','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1160,'2407708','Montanhas','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1161,'2407807','Monte Alegre','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1162,'2407906','Monte das Gameleiras','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1163,'2408003','Mossoró','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1164,'2408102','Natal','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1165,'2408201','Nísia Floresta','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1166,'2408300','Nova Cruz','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1167,'2408409','Olho-D\'Água do Borges','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1168,'2408508','Ouro Branco','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1169,'2408607','Paraná','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1170,'2408706','Paraú','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1171,'2408805','Parazinho','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1172,'2408904','Parelhas','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1173,'2408953','Rio do Fogo','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1174,'2409100','Passa e Fica','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1175,'2409209','Passagem','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1176,'2409308','Patu','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1177,'2409332','Santa Maria','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1178,'2409407','Pau dos Ferros','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1179,'2409506','Pedra Grande','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1180,'2409605','Pedra Preta','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1181,'2409704','Pedro Avelino','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1182,'2409803','Pedro Velho','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1183,'2409902','Pendências','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1184,'2410009','Pilões','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1185,'2410108','Poço Branco','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1186,'2410207','Portalegre','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1187,'2410256','Porto do Mangue','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1188,'2410306','Presidente Juscelino','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1189,'2410405','Pureza','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1190,'2410504','Rafael Fernandes','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1191,'2410603','Rafael Godeiro','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1192,'2410702','Riacho da Cruz','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1193,'2410801','Riacho de Santana','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1194,'2410900','Riachuelo','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1195,'2411007','Rodolfo Fernandes','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1196,'2411056','Tibau','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1197,'2411106','Ruy Barbosa','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1198,'2411205','Santa Cruz','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1199,'2411403','Santana do Matos','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1200,'2411429','Santana do Seridó','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1201,'2411502','Santo Antônio','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1202,'2411601','São Bento do Norte','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1203,'2411700','São Bento do Trairí','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1204,'2411809','São Fernando','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1205,'2411908','São Francisco do Oeste','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1206,'2412005','São Gonçalo do Amarante','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1207,'2412104','São João do Sabugi','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1208,'2412203','São José de Mipibu','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1209,'2412302','São José do Campestre','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1210,'2412401','São José do Seridó','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1211,'2412500','São Miguel','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1212,'2412559','São Miguel do Gostoso','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1213,'2412609','São Paulo do Potengi','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1214,'2412708','São Pedro','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1215,'2412807','São Rafael','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1216,'2412906','São Tomé','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1217,'2413003','São Vicente','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1218,'2413102','Senador Elói de Souza','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1219,'2413201','Senador Georgino Avelino','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1220,'2413300','Serra de São Bento','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1221,'2413359','Serra do Mel','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1222,'2413409','Serra Negra do Norte','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1223,'2413508','Serrinha','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1224,'2413557','Serrinha dos Pintos','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1225,'2413607','Severiano Melo','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1226,'2413706','Sítio Novo','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1227,'2413805','Taboleiro Grande','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1228,'2413904','Taipu','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1229,'2414001','Tangará','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1230,'2414100','Tenente Ananias','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1231,'2414159','Tenente Laurentino Cruz','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1232,'2414209','Tibau do Sul','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1233,'2414308','Timbaúba dos Batistas','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1234,'2414407','Touros','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1235,'2414456','Triunfo Potiguar','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1236,'2414506','Umarizal','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1237,'2414605','Upanema','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1238,'2414704','Várzea','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1239,'2414753','Venha-Ver','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1240,'2414803','Vera Cruz','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1241,'2414902','Viçosa','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1242,'2415008','Vila Flor','RN','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1243,'2500106','Água Branca','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1244,'2500205','Aguiar','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1245,'2500304','Alagoa Grande','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1246,'2500403','Alagoa Nova','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1247,'2500502','Alagoinha','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1248,'2500536','Alcantil','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1249,'2500577','Algodão de Jandaíra','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1250,'2500601','Alhandra','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1251,'2500700','São João do Rio do Peixe','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1252,'2500734','Amparo','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1253,'2500775','Aparecida','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1254,'2500809','Araçagi','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1255,'2500908','Arara','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1256,'2501005','Araruna','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1257,'2501104','Areia','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1258,'2501153','Areia de Baraúnas','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1259,'2501203','Areial','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1260,'2501302','Aroeiras','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1261,'2501351','Assunção','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1262,'2501401','Baía da Traição','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1263,'2501500','Bananeiras','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1264,'2501534','Baraúna','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1265,'2501575','Barra de Santana','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1266,'2501609','Barra de Santa Rosa','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1267,'2501708','Barra de São Miguel','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1268,'2501807','Bayeux','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1269,'2501906','Belém','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1270,'2502003','Belém do Brejo do Cruz','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1271,'2502052','Bernardino Batista','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1272,'2502102','Boa Ventura','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1273,'2502151','Boa Vista','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1274,'2502201','Bom Jesus','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1275,'2502300','Bom Sucesso','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1276,'2502409','Bonito de Santa Fé','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1277,'2502508','Boqueirão','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1278,'2502607','Igaracy','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1279,'2502706','Borborema','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1280,'2502805','Brejo do Cruz','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1281,'2502904','Brejo dos Santos','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1282,'2503001','Caaporã','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1283,'2503100','Cabaceiras','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1284,'2503209','Cabedelo','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1285,'2503308','Cachoeira dos Índios','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1286,'2503407','Cacimba de Areia','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1287,'2503506','Cacimba de Dentro','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1288,'2503555','Cacimbas','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1289,'2503605','Caiçara','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1290,'2503704','Cajazeiras','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1291,'2503753','Cajazeirinhas','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1292,'2503803','Caldas Brandão','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1293,'2503902','Camalaú','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1294,'2504009','Campina Grande','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1295,'2504033','Capim','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1296,'2504074','Caraúbas','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1297,'2504108','Carrapateira','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1298,'2504157','Casserengue','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1299,'2504207','Catingueira','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1300,'2504306','Catolé do Rocha','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1301,'2504355','Caturité','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1302,'2504405','Conceição','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1303,'2504504','Condado','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1304,'2504603','Conde','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1305,'2504702','Congo','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1306,'2504801','Coremas','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1307,'2504850','Coxixola','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1308,'2504900','Cruz do Espírito Santo','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1309,'2505006','Cubati','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1310,'2505105','Cuité','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1311,'2505204','Cuitegi','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1312,'2505238','Cuité de Mamanguape','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1313,'2505279','Curral de Cima','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1314,'2505303','Curral Velho','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1315,'2505352','Damião','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1316,'2505402','Desterro','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1317,'2505501','Vista Serrana','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1318,'2505600','Diamante','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1319,'2505709','Dona Inês','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1320,'2505808','Duas Estradas','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1321,'2505907','Emas','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1322,'2506004','Esperança','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1323,'2506103','Fagundes','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1324,'2506202','Frei Martinho','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1325,'2506251','Gado Bravo','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1326,'2506301','Guarabira','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1327,'2506400','Gurinhém','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1328,'2506509','Gurjão','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1329,'2506608','Ibiara','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1330,'2506707','Imaculada','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1331,'2506806','Ingá','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1332,'2506905','Itabaiana','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1333,'2507002','Itaporanga','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1334,'2507101','Itapororoca','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1335,'2507200','Itatuba','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1336,'2507309','Jacaraú','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1337,'2507408','Jericó','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1338,'2507507','João Pessoa','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1339,'2507606','Juarez Távora','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1340,'2507705','Juazeirinho','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1341,'2507804','Junco do Seridó','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1342,'2507903','Juripiranga','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1343,'2508000','Juru','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1344,'2508109','Lagoa','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1345,'2508208','Lagoa de Dentro','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1346,'2508307','Lagoa Seca','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1347,'2508406','Lastro','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1348,'2508505','Livramento','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1349,'2508554','Logradouro','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1350,'2508604','Lucena','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1351,'2508703','Mãe D\'Água','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1352,'2508802','Malta','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1353,'2508901','Mamanguape','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1354,'2509008','Manaíra','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1355,'2509057','Marcação','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1356,'2509107','Mari','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1357,'2509156','Marizópolis','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1358,'2509206','Massaranduba','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1359,'2509305','Mataraca','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1360,'2509339','Matinhas','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1361,'2509370','Mato Grosso','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1362,'2509396','Maturéia','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1363,'2509404','Mogeiro','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1364,'2509503','Montadas','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1365,'2509602','Monte Horebe','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1366,'2509701','Monteiro','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1367,'2509800','Mulungu','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1368,'2509909','Natuba','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1369,'2510006','Nazarezinho','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1370,'2510105','Nova Floresta','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1371,'2510204','Nova Olinda','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1372,'2510303','Nova Palmeira','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1373,'2510402','Olho D\'Água','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1374,'2510501','Olivedos','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1375,'2510600','Ouro Velho','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1376,'2510659','Parari','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1377,'2510709','Passagem','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1378,'2510808','Patos','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1379,'2510907','Paulista','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1380,'2511004','Pedra Branca','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1381,'2511103','Pedra Lavrada','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1382,'2511202','Pedras de Fogo','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1383,'2511301','Piancó','PB','2023-08-23 12:55:36','2023-08-23 12:55:36'),(1384,'2511400','Picuí','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1385,'2511509','Pilar','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1386,'2511608','Pilões','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1387,'2511707','Pilõezinhos','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1388,'2511806','Pirpirituba','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1389,'2511905','Pitimbu','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1390,'2512002','Pocinhos','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1391,'2512036','Poço Dantas','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1392,'2512077','Poço de José de Moura','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1393,'2512101','Pombal','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1394,'2512200','Prata','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1395,'2512309','Princesa Isabel','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1396,'2512408','Puxinanã','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1397,'2512507','Queimadas','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1398,'2512606','Quixabá','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1399,'2512705','Remígio','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1400,'2512721','Pedro Régis','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1401,'2512747','Riachão','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1402,'2512754','Riachão do Bacamarte','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1403,'2512762','Riachão do Poço','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1404,'2512788','Riacho de Santo Antônio','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1405,'2512804','Riacho dos Cavalos','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1406,'2512903','Rio Tinto','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1407,'2513000','Salgadinho','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1408,'2513109','Salgado de São Félix','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1409,'2513158','Santa Cecília','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1410,'2513208','Santa Cruz','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1411,'2513307','Santa Helena','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1412,'2513356','Santa Inês','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1413,'2513406','Santa Luzia','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1414,'2513505','Santana de Mangueira','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1415,'2513604','Santana dos Garrotes','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1416,'2513653','Joca Claudino','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1417,'2513703','Santa Rita','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1418,'2513802','Santa Teresinha','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1419,'2513851','Santo André','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1420,'2513901','São Bento','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1421,'2513927','São Bentinho','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1422,'2513943','São Domingos do Cariri','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1423,'2513968','São Domingos','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1424,'2513984','São Francisco','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1425,'2514008','São João do Cariri','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1426,'2514107','São João do Tigre','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1427,'2514206','São José da Lagoa Tapada','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1428,'2514305','São José de Caiana','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1429,'2514404','São José de Espinharas','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1430,'2514453','São José dos Ramos','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1431,'2514503','São José de Piranhas','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1432,'2514552','São José de Princesa','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1433,'2514602','São José do Bonfim','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1434,'2514651','São José do Brejo do Cruz','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1435,'2514701','São José do Sabugi','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1436,'2514800','São José dos Cordeiros','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1437,'2514909','São Mamede','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1438,'2515005','São Miguel de Taipu','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1439,'2515104','São Sebastião de Lagoa de Roça','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1440,'2515203','São Sebastião do Umbuzeiro','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1441,'2515302','Sapé','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1442,'2515401','São Vicente do Seridó','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1443,'2515500','Serra Branca','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1444,'2515609','Serra da Raiz','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1445,'2515708','Serra Grande','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1446,'2515807','Serra Redonda','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1447,'2515906','Serraria','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1448,'2515930','Sertãozinho','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1449,'2515971','Sobrado','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1450,'2516003','Solânea','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1451,'2516102','Soledade','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1452,'2516151','Sossêgo','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1453,'2516201','Sousa','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1454,'2516300','Sumé','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1455,'2516409','Tacima','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1456,'2516508','Taperoá','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1457,'2516607','Tavares','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1458,'2516706','Teixeira','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1459,'2516755','Tenório','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1460,'2516805','Triunfo','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1461,'2516904','Uiraúna','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1462,'2517001','Umbuzeiro','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1463,'2517100','Várzea','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1464,'2517209','Vieirópolis','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1465,'2517407','Zabelê','PB','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1466,'2600054','Abreu e Lima','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1467,'2600104','Afogados da Ingazeira','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1468,'2600203','Afrânio','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1469,'2600302','Agrestina','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1470,'2600401','Água Preta','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1471,'2600500','Águas Belas','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1472,'2600609','Alagoinha','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1473,'2600708','Aliança','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1474,'2600807','Altinho','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1475,'2600906','Amaraji','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1476,'2601003','Angelim','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1477,'2601052','Araçoiaba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1478,'2601102','Araripina','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1479,'2601201','Arcoverde','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1480,'2601300','Barra de Guabiraba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1481,'2601409','Barreiros','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1482,'2601508','Belém de Maria','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1483,'2601607','Belém do São Francisco','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1484,'2601706','Belo Jardim','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1485,'2601805','Betânia','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1486,'2601904','Bezerros','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1487,'2602001','Bodocó','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1488,'2602100','Bom Conselho','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1489,'2602209','Bom Jardim','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1490,'2602308','Bonito','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1491,'2602407','Brejão','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1492,'2602506','Brejinho','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1493,'2602605','Brejo da Madre de Deus','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1494,'2602704','Buenos Aires','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1495,'2602803','Buíque','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1496,'2602902','Cabo de Santo Agostinho','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1497,'2603009','Cabrobó','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1498,'2603108','Cachoeirinha','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1499,'2603207','Caetés','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1500,'2603306','Calçado','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1501,'2603405','Calumbi','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1502,'2603454','Camaragibe','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1503,'2603504','Camocim de São Félix','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1504,'2603603','Camutanga','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1505,'2603702','Canhotinho','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1506,'2603801','Capoeiras','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1507,'2603900','Carnaíba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1508,'2603926','Carnaubeira da Penha','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1509,'2604007','Carpina','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1510,'2604106','Caruaru','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1511,'2604155','Casinhas','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1512,'2604205','Catende','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1513,'2604304','Cedro','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1514,'2604403','Chã de Alegria','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1515,'2604502','Chã Grande','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1516,'2604601','Condado','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1517,'2604700','Correntes','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1518,'2604809','Cortês','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1519,'2604908','Cumaru','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1520,'2605004','Cupira','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1521,'2605103','Custódia','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1522,'2605152','Dormentes','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1523,'2605202','Escada','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1524,'2605301','Exu','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1525,'2605400','Feira Nova','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1526,'2605459','Fernando de Noronha','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1527,'2605509','Ferreiros','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1528,'2605608','Flores','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1529,'2605707','Floresta','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1530,'2605806','Frei Miguelinho','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1531,'2605905','Gameleira','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1532,'2606002','Garanhuns','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1533,'2606101','Glória do Goitá','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1534,'2606200','Goiana','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1535,'2606309','Granito','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1536,'2606408','Gravatá','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1537,'2606507','Iati','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1538,'2606606','Ibimirim','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1539,'2606705','Ibirajuba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1540,'2606804','Igarassu','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1541,'2606903','Iguaraci','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1542,'2607000','Inajá','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1543,'2607109','Ingazeira','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1544,'2607208','Ipojuca','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1545,'2607307','Ipubi','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1546,'2607406','Itacuruba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1547,'2607505','Itaíba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1548,'2607604','Ilha de Itamaracá','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1549,'2607653','Itambé','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1550,'2607703','Itapetim','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1551,'2607752','Itapissuma','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1552,'2607802','Itaquitinga','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1553,'2607901','Jaboatão dos Guararapes','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1554,'2607950','Jaqueira','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1555,'2608008','Jataúba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1556,'2608057','Jatobá','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1557,'2608107','João Alfredo','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1558,'2608206','Joaquim Nabuco','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1559,'2608255','Jucati','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1560,'2608305','Jupi','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1561,'2608404','Jurema','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1562,'2608453','Lagoa do Carro','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1563,'2608503','Lagoa de Itaenga','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1564,'2608602','Lagoa do Ouro','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1565,'2608701','Lagoa dos Gatos','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1566,'2608750','Lagoa Grande','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1567,'2608800','Lajedo','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1568,'2608909','Limoeiro','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1569,'2609006','Macaparana','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1570,'2609105','Machados','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1571,'2609154','Manari','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1572,'2609204','Maraial','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1573,'2609303','Mirandiba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1574,'2609402','Moreno','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1575,'2609501','Nazaré da Mata','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1576,'2609600','Olinda','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1577,'2609709','Orobó','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1578,'2609808','Orocó','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1579,'2609907','Ouricuri','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1580,'2610004','Palmares','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1581,'2610103','Palmeirina','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1582,'2610202','Panelas','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1583,'2610301','Paranatama','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1584,'2610400','Parnamirim','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1585,'2610509','Passira','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1586,'2610608','Paudalho','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1587,'2610707','Paulista','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1588,'2610806','Pedra','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1589,'2610905','Pesqueira','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1590,'2611002','Petrolândia','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1591,'2611101','Petrolina','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1592,'2611200','Poção','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1593,'2611309','Pombos','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1594,'2611408','Primavera','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1595,'2611507','Quipapá','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1596,'2611533','Quixaba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1597,'2611606','Recife','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1598,'2611705','Riacho das Almas','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1599,'2611804','Ribeirão','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1600,'2611903','Rio Formoso','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1601,'2612000','Sairé','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1602,'2612109','Salgadinho','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1603,'2612208','Salgueiro','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1604,'2612307','Saloá','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1605,'2612406','Sanharó','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1606,'2612455','Santa Cruz','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1607,'2612471','Santa Cruz da Baixa Verde','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1608,'2612505','Santa Cruz do Capibaribe','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1609,'2612554','Santa Filomena','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1610,'2612604','Santa Maria da Boa Vista','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1611,'2612703','Santa Maria do Cambucá','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1612,'2612802','Santa Terezinha','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1613,'2612901','São Benedito do Sul','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1614,'2613008','São Bento do Una','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1615,'2613107','São Caitano','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1616,'2613206','São João','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1617,'2613305','São Joaquim do Monte','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1618,'2613404','São José da Coroa Grande','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1619,'2613503','São José do Belmonte','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1620,'2613602','São José do Egito','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1621,'2613701','São Lourenço da Mata','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1622,'2613800','São Vicente Ferrer','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1623,'2613909','Serra Talhada','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1624,'2614006','Serrita','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1625,'2614105','Sertânia','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1626,'2614204','Sirinhaém','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1627,'2614303','Moreilândia','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1628,'2614402','Solidão','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1629,'2614501','Surubim','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1630,'2614600','Tabira','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1631,'2614709','Tacaimbó','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1632,'2614808','Tacaratu','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1633,'2614857','Tamandaré','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1634,'2615003','Taquaritinga do Norte','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1635,'2615102','Terezinha','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1636,'2615201','Terra Nova','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1637,'2615300','Timbaúba','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1638,'2615409','Toritama','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1639,'2615508','Tracunhaém','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1640,'2615607','Trindade','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1641,'2615706','Triunfo','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1642,'2615805','Tupanatinga','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1643,'2615904','Tuparetama','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1644,'2616001','Venturosa','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1645,'2616100','Verdejante','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1646,'2616183','Vertente do Lério','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1647,'2616209','Vertentes','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1648,'2616308','Vicência','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1649,'2616407','Vitória de Santo Antão','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1650,'2616506','Xexéu','PE','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1651,'2700102','Água Branca','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1652,'2700201','Anadia','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1653,'2700300','Arapiraca','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1654,'2700409','Atalaia','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1655,'2700508','Barra de Santo Antônio','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1656,'2700607','Barra de São Miguel','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1657,'2700706','Batalha','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1658,'2700805','Belém','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1659,'2700904','Belo Monte','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1660,'2701001','Boca da Mata','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1661,'2701100','Branquinha','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1662,'2701209','Cacimbinhas','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1663,'2701308','Cajueiro','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1664,'2701357','Campestre','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1665,'2701407','Campo Alegre','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1666,'2701506','Campo Grande','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1667,'2701605','Canapi','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1668,'2701704','Capela','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1669,'2701803','Carneiros','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1670,'2701902','Chã Preta','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1671,'2702009','Coité do Nóia','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1672,'2702108','Colônia Leopoldina','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1673,'2702207','Coqueiro Seco','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1674,'2702306','Coruripe','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1675,'2702355','Craíbas','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1676,'2702405','Delmiro Gouveia','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1677,'2702504','Dois Riachos','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1678,'2702553','Estrela de Alagoas','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1679,'2702603','Feira Grande','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1680,'2702702','Feliz Deserto','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1681,'2702801','Flexeiras','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1682,'2702900','Girau do Ponciano','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1683,'2703007','Ibateguara','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1684,'2703106','Igaci','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1685,'2703205','Igreja Nova','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1686,'2703304','Inhapi','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1687,'2703403','Jacaré dos Homens','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1688,'2703502','Jacuípe','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1689,'2703601','Japaratinga','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1690,'2703700','Jaramataia','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1691,'2703759','Jequiá da Praia','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1692,'2703809','Joaquim Gomes','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1693,'2703908','Jundiá','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1694,'2704005','Junqueiro','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1695,'2704104','Lagoa da Canoa','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1696,'2704203','Limoeiro de Anadia','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1697,'2704302','Maceió','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1698,'2704401','Major Isidoro','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1699,'2704500','Maragogi','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1700,'2704609','Maravilha','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1701,'2704708','Marechal Deodoro','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1702,'2704807','Maribondo','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1703,'2704906','Mar Vermelho','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1704,'2705002','Mata Grande','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1705,'2705101','Matriz de Camaragibe','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1706,'2705200','Messias','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1707,'2705309','Minador do Negrão','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1708,'2705408','Monteirópolis','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1709,'2705507','Murici','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1710,'2705606','Novo Lino','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1711,'2705705','Olho D\'Água das Flores','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1712,'2705804','Olho D\'Água do Casado','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1713,'2705903','Olho D\'Água Grande','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1714,'2706000','Olivença','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1715,'2706109','Ouro Branco','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1716,'2706208','Palestina','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1717,'2706307','Palmeira dos Índios','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1718,'2706406','Pão de Açúcar','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1719,'2706422','Pariconha','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1720,'2706448','Paripueira','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1721,'2706505','Passo de Camaragibe','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1722,'2706604','Paulo Jacinto','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1723,'2706703','Penedo','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1724,'2706802','Piaçabuçu','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1725,'2706901','Pilar','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1726,'2707008','Pindoba','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1727,'2707107','Piranhas','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1728,'2707206','Poço das Trincheiras','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1729,'2707305','Porto Calvo','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1730,'2707404','Porto de Pedras','AL','2023-08-23 12:55:37','2023-08-23 12:55:37'),(1731,'2707503','Porto Real do Colégio','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1732,'2707602','Quebrangulo','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1733,'2707701','Rio Largo','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1734,'2707800','Roteiro','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1735,'2707909','Santa Luzia do Norte','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1736,'2708006','Santana do Ipanema','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1737,'2708105','Santana do Mundaú','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1738,'2708204','São Brás','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1739,'2708303','São José da Laje','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1740,'2708402','São José da Tapera','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1741,'2708501','São Luís do Quitunde','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1742,'2708600','São Miguel dos Campos','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1743,'2708709','São Miguel dos Milagres','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1744,'2708808','São Sebastião','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1745,'2708907','Satuba','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1746,'2708956','Senador Rui Palmeira','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1747,'2709004','Tanque D\'Arca','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1748,'2709103','Taquarana','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1749,'2709152','Teotônio Vilela','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1750,'2709202','Traipu','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1751,'2709301','União dos Palmares','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1752,'2709400','Viçosa','AL','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1753,'2800100','Amparo de São Francisco','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1754,'2800209','Aquidabã','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1755,'2800308','Aracaju','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1756,'2800407','Arauá','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1757,'2800506','Areia Branca','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1758,'2800605','Barra dos Coqueiros','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1759,'2800670','Boquim','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1760,'2800704','Brejo Grande','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1761,'2801009','Campo do Brito','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1762,'2801108','Canhoba','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1763,'2801207','Canindé de São Francisco','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1764,'2801306','Capela','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1765,'2801405','Carira','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1766,'2801504','Carmópolis','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1767,'2801603','Cedro de São João','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1768,'2801702','Cristinápolis','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1769,'2801900','Cumbe','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1770,'2802007','Divina Pastora','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1771,'2802106','Estância','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1772,'2802205','Feira Nova','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1773,'2802304','Frei Paulo','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1774,'2802403','Gararu','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1775,'2802502','General Maynard','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1776,'2802601','Gracho Cardoso','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1777,'2802700','Ilha das Flores','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1778,'2802809','Indiaroba','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1779,'2802908','Itabaiana','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1780,'2803005','Itabaianinha','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1781,'2803104','Itabi','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1782,'2803203','Itaporanga D\'Ajuda','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1783,'2803302','Japaratuba','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1784,'2803401','Japoatã','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1785,'2803500','Lagarto','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1786,'2803609','Laranjeiras','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1787,'2803708','Macambira','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1788,'2803807','Malhada dos Bois','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1789,'2803906','Malhador','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1790,'2804003','Maruim','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1791,'2804102','Moita Bonita','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1792,'2804201','Monte Alegre de Sergipe','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1793,'2804300','Muribeca','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1794,'2804409','Neópolis','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1795,'2804458','Nossa Senhora Aparecida','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1796,'2804508','Nossa Senhora da Glória','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1797,'2804607','Nossa Senhora das Dores','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1798,'2804706','Nossa Senhora de Lourdes','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1799,'2804805','Nossa Senhora do Socorro','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1800,'2804904','Pacatuba','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1801,'2805000','Pedra Mole','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1802,'2805109','Pedrinhas','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1803,'2805208','Pinhão','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1804,'2805307','Pirambu','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1805,'2805406','Poço Redondo','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1806,'2805505','Poço Verde','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1807,'2805604','Porto da Folha','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1808,'2805703','Propriá','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1809,'2805802','Riachão do Dantas','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1810,'2805901','Riachuelo','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1811,'2806008','Ribeirópolis','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1812,'2806107','Rosário do Catete','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1813,'2806206','Salgado','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1814,'2806305','Santa Luzia do Itanhy','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1815,'2806404','Santana do São Francisco','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1816,'2806503','Santa Rosa de Lima','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1817,'2806602','Santo Amaro das Brotas','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1818,'2806701','São Cristóvão','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1819,'2806800','São Domingos','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1820,'2806909','São Francisco','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1821,'2807006','São Miguel do Aleixo','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1822,'2807105','Simão Dias','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1823,'2807204','Siriri','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1824,'2807303','Telha','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1825,'2807402','Tobias Barreto','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1826,'2807501','Tomar do Geru','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1827,'2807600','Umbaúba','SE','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1828,'2900108','Abaíra','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1829,'2900207','Abaré','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1830,'2900306','Acajutiba','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1831,'2900355','Adustina','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1832,'2900405','Água Fria','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1833,'2900504','Érico Cardoso','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1834,'2900603','Aiquara','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1835,'2900702','Alagoinhas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1836,'2900801','Alcobaça','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1837,'2900900','Almadina','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1838,'2901007','Amargosa','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1839,'2901106','Amélia Rodrigues','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1840,'2901155','América Dourada','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1841,'2901205','Anagé','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1842,'2901304','Andaraí','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1843,'2901353','Andorinha','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1844,'2901403','Angical','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1845,'2901502','Anguera','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1846,'2901601','Antas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1847,'2901700','Antônio Cardoso','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1848,'2901809','Antônio Gonçalves','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1849,'2901908','Aporá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1850,'2901957','Apuarema','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1851,'2902005','Aracatu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1852,'2902054','Araças','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1853,'2902104','Araci','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1854,'2902203','Aramari','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1855,'2902252','Arataca','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1856,'2902302','Aratuípe','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1857,'2902401','Aurelino Leal','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1858,'2902500','Baianópolis','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1859,'2902609','Baixa Grande','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1860,'2902658','Banzaê','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1861,'2902708','Barra','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1862,'2902807','Barra da Estiva','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1863,'2902906','Barra do Choça','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1864,'2903003','Barra do Mendes','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1865,'2903102','Barra do Rocha','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1866,'2903201','Barreiras','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1867,'2903235','Barro Alto','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1868,'2903276','Barrocas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1869,'2903300','Barro Preto','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1870,'2903409','Belmonte','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1871,'2903508','Belo Campo','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1872,'2903607','Biritinga','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1873,'2903706','Boa Nova','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1874,'2903805','Boa Vista do Tupim','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1875,'2903904','Bom Jesus da Lapa','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1876,'2903953','Bom Jesus da Serra','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1877,'2904001','Boninal','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1878,'2904050','Bonito','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1879,'2904100','Boquira','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1880,'2904209','Botuporã','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1881,'2904308','Brejões','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1882,'2904407','Brejolândia','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1883,'2904506','Brotas de Macaúbas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1884,'2904605','Brumado','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1885,'2904704','Buerarema','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1886,'2904753','Buritirama','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1887,'2904803','Caatiba','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1888,'2904852','Cabaceiras do Paraguaçu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1889,'2904902','Cachoeira','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1890,'2905008','Caculé','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1891,'2905107','Caém','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1892,'2905156','Caetanos','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1893,'2905206','Caetité','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1894,'2905305','Cafarnaum','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1895,'2905404','Cairu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1896,'2905503','Caldeirão Grande','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1897,'2905602','Camacan','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1898,'2905701','Camaçari','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1899,'2905800','Camamu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1900,'2905909','Campo Alegre de Lourdes','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1901,'2906006','Campo Formoso','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1902,'2906105','Canápolis','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1903,'2906204','Canarana','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1904,'2906303','Canavieiras','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1905,'2906402','Candeal','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1906,'2906501','Candeias','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1907,'2906600','Candiba','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1908,'2906709','Cândido Sales','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1909,'2906808','Cansanção','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1910,'2906824','Canudos','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1911,'2906857','Capela do Alto Alegre','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1912,'2906873','Capim Grosso','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1913,'2906899','Caraíbas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1914,'2906907','Caravelas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1915,'2907004','Cardeal da Silva','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1916,'2907103','Carinhanha','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1917,'2907202','Casa Nova','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1918,'2907301','Castro Alves','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1919,'2907400','Catolândia','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1920,'2907509','Catu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1921,'2907558','Caturama','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1922,'2907608','Central','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1923,'2907707','Chorrochó','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1924,'2907806','Cícero Dantas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1925,'2907905','Cipó','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1926,'2908002','Coaraci','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1927,'2908101','Cocos','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1928,'2908200','Conceição da Feira','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1929,'2908309','Conceição do Almeida','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1930,'2908408','Conceição do Coité','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1931,'2908507','Conceição do Jacuípe','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1932,'2908606','Conde','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1933,'2908705','Condeúba','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1934,'2908804','Contendas do Sincorá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1935,'2908903','Coração de Maria','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1936,'2909000','Cordeiros','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1937,'2909109','Coribe','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1938,'2909208','Coronel João Sá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1939,'2909307','Correntina','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1940,'2909406','Cotegipe','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1941,'2909505','Cravolândia','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1942,'2909604','Crisópolis','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1943,'2909703','Cristópolis','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1944,'2909802','Cruz das Almas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1945,'2909901','Curaçá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1946,'2910008','Dário Meira','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1947,'2910057','Dias D\'Ávila','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1948,'2910107','Dom Basílio','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1949,'2910206','Dom Macedo Costa','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1950,'2910305','Elísio Medrado','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1951,'2910404','Encruzilhada','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1952,'2910503','Entre Rios','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1953,'2910602','Esplanada','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1954,'2910701','Euclides da Cunha','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1955,'2910727','Eunápolis','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1956,'2910750','Fátima','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1957,'2910776','Feira da Mata','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1958,'2910800','Feira de Santana','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1959,'2910859','Filadélfia','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1960,'2910909','Firmino Alves','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1961,'2911006','Floresta Azul','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1962,'2911105','Formosa do Rio Preto','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1963,'2911204','Gandu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1964,'2911253','Gavião','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1965,'2911303','Gentio do Ouro','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1966,'2911402','Glória','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1967,'2911501','Gongogi','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1968,'2911600','Governador Mangabeira','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1969,'2911659','Guajeru','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1970,'2911709','Guanambi','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1971,'2911808','Guaratinga','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1972,'2911857','Heliópolis','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1973,'2911907','Iaçu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1974,'2912004','Ibiassucê','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1975,'2912103','Ibicaraí','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1976,'2912202','Ibicoara','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1977,'2912301','Ibicuí','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1978,'2912400','Ibipeba','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1979,'2912509','Ibipitanga','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1980,'2912608','Ibiquera','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1981,'2912707','Ibirapitanga','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1982,'2912806','Ibirapuã','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1983,'2912905','Ibirataia','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1984,'2913002','Ibitiara','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1985,'2913101','Ibititá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1986,'2913200','Ibotirama','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1987,'2913309','Ichu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1988,'2913408','Igaporã','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1989,'2913457','Igrapiúna','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1990,'2913507','Iguaí','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1991,'2913606','Ilhéus','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1992,'2913705','Inhambupe','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1993,'2913804','Ipecaetá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1994,'2913903','Ipiaú','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1995,'2914000','Ipirá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1996,'2914109','Ipupiara','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1997,'2914208','Irajuba','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1998,'2914307','Iramaia','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(1999,'2914406','Iraquara','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2000,'2914505','Irará','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2001,'2914604','Irecê','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2002,'2914653','Itabela','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2003,'2914703','Itaberaba','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2004,'2914802','Itabuna','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2005,'2914901','Itacaré','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2006,'2915007','Itaeté','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2007,'2915106','Itagi','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2008,'2915205','Itagibá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2009,'2915304','Itagimirim','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2010,'2915353','Itaguaçu da Bahia','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2011,'2915403','Itaju do Colônia','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2012,'2915502','Itajuípe','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2013,'2915601','Itamaraju','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2014,'2915700','Itamari','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2015,'2915809','Itambé','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2016,'2915908','Itanagra','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2017,'2916005','Itanhém','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2018,'2916104','Itaparica','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2019,'2916203','Itapé','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2020,'2916302','Itapebi','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2021,'2916401','Itapetinga','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2022,'2916500','Itapicuru','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2023,'2916609','Itapitanga','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2024,'2916708','Itaquara','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2025,'2916807','Itarantim','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2026,'2916856','Itatim','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2027,'2916906','Itiruçu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2028,'2917003','Itiúba','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2029,'2917102','Itororó','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2030,'2917201','Ituaçu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2031,'2917300','Ituberá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2032,'2917334','Iuiú','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2033,'2917359','Jaborandi','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2034,'2917409','Jacaraci','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2035,'2917508','Jacobina','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2036,'2917607','Jaguaquara','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2037,'2917706','Jaguarari','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2038,'2917805','Jaguaripe','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2039,'2917904','Jandaíra','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2040,'2918001','Jequié','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2041,'2918100','Jeremoabo','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2042,'2918209','Jiquiriçá','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2043,'2918308','Jitaúna','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2044,'2918357','João Dourado','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2045,'2918407','Juazeiro','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2046,'2918456','Jucuruçu','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2047,'2918506','Jussara','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2048,'2918555','Jussari','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2049,'2918605','Jussiape','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2050,'2918704','Lafaiete Coutinho','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2051,'2918753','Lagoa Real','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2052,'2918803','Laje','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2053,'2918902','Lajedão','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2054,'2919009','Lajedinho','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2055,'2919058','Lajedo do Tabocal','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2056,'2919108','Lamarão','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2057,'2919157','Lapão','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2058,'2919207','Lauro de Freitas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2059,'2919306','Lençóis','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2060,'2919405','Licínio de Almeida','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2061,'2919504','Livramento de Nossa Senhora','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2062,'2919553','Luís Eduardo Magalhães','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2063,'2919603','Macajuba','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2064,'2919702','Macarani','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2065,'2919801','Macaúbas','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2066,'2919900','Macururé','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2067,'2919926','Madre de Deus','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2068,'2919959','Maetinga','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2069,'2920007','Maiquinique','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2070,'2920106','Mairi','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2071,'2920205','Malhada','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2072,'2920304','Malhada de Pedras','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2073,'2920403','Manoel Vitorino','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2074,'2920452','Mansidão','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2075,'2920502','Maracás','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2076,'2920601','Maragogipe','BA','2023-08-23 12:55:38','2023-08-23 12:55:38'),(2077,'2920700','Maraú','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2078,'2920809','Marcionílio Souza','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2079,'2920908','Mascote','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2080,'2921005','Mata de São João','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2081,'2921054','Matina','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2082,'2921104','Medeiros Neto','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2083,'2921203','Miguel Calmon','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2084,'2921302','Milagres','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2085,'2921401','Mirangaba','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2086,'2921450','Mirante','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2087,'2921500','Monte Santo','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2088,'2921609','Morpará','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2089,'2921708','Morro do Chapéu','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2090,'2921807','Mortugaba','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2091,'2921906','Mucugê','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2092,'2922003','Mucuri','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2093,'2922052','Mulungu do Morro','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2094,'2922102','Mundo Novo','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2095,'2922201','Muniz Ferreira','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2096,'2922250','Muquém de São Francisco','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2097,'2922300','Muritiba','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2098,'2922409','Mutuípe','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2099,'2922508','Nazaré','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2100,'2922607','Nilo Peçanha','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2101,'2922656','Nordestina','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2102,'2922706','Nova Canaã','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2103,'2922730','Nova Fátima','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2104,'2922755','Nova Ibiá','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2105,'2922805','Nova Itarana','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2106,'2922854','Nova Redenção','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2107,'2922904','Nova Soure','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2108,'2923001','Nova Viçosa','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2109,'2923035','Novo Horizonte','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2110,'2923050','Novo Triunfo','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2111,'2923100','Olindina','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2112,'2923209','Oliveira dos Brejinhos','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2113,'2923308','Ouriçangas','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2114,'2923357','Ourolândia','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2115,'2923407','Palmas de Monte Alto','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2116,'2923506','Palmeiras','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2117,'2923605','Paramirim','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2118,'2923704','Paratinga','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2119,'2923803','Paripiranga','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2120,'2923902','Pau Brasil','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2121,'2924009','Paulo Afonso','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2122,'2924058','Pé de Serra','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2123,'2924108','Pedrão','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2124,'2924207','Pedro Alexandre','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2125,'2924306','Piatã','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2126,'2924405','Pilão Arcado','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2127,'2924504','Pindaí','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2128,'2924603','Pindobaçu','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2129,'2924652','Pintadas','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2130,'2924678','Piraí do Norte','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2131,'2924702','Piripá','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2132,'2924801','Piritiba','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2133,'2924900','Planaltino','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2134,'2925006','Planalto','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2135,'2925105','Poções','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2136,'2925204','Pojuca','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2137,'2925253','Ponto Novo','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2138,'2925303','Porto Seguro','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2139,'2925402','Potiraguá','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2140,'2925501','Prado','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2141,'2925600','Presidente Dutra','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2142,'2925709','Presidente Jânio Quadros','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2143,'2925758','Presidente Tancredo Neves','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2144,'2925808','Queimadas','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2145,'2925907','Quijingue','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2146,'2925931','Quixabeira','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2147,'2925956','Rafael Jambeiro','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2148,'2926004','Remanso','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2149,'2926103','Retirolândia','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2150,'2926202','Riachão das Neves','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2151,'2926301','Riachão do Jacuípe','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2152,'2926400','Riacho de Santana','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2153,'2926509','Ribeira do Amparo','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2154,'2926608','Ribeira do Pombal','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2155,'2926657','Ribeirão do Largo','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2156,'2926707','Rio de Contas','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2157,'2926806','Rio do Antônio','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2158,'2926905','Rio do Pires','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2159,'2927002','Rio Real','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2160,'2927101','Rodelas','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2161,'2927200','Ruy Barbosa','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2162,'2927309','Salinas da Margarida','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2163,'2927408','Salvador','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2164,'2927507','Santa Bárbara','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2165,'2927606','Santa Brígida','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2166,'2927705','Santa Cruz Cabrália','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2167,'2927804','Santa Cruz da Vitória','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2168,'2927903','Santa Inês','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2169,'2928000','Santaluz','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2170,'2928059','Santa Luzia','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2171,'2928109','Santa Maria da Vitória','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2172,'2928208','Santana','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2173,'2928307','Santanópolis','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2174,'2928406','Santa Rita de Cássia','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2175,'2928505','Santa Teresinha','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2176,'2928604','Santo Amaro','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2177,'2928703','Santo Antônio de Jesus','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2178,'2928802','Santo Estêvão','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2179,'2928901','São Desidério','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2180,'2928950','São Domingos','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2181,'2929008','São Félix','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2182,'2929057','São Félix do Coribe','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2183,'2929107','São Felipe','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2184,'2929206','São Francisco do Conde','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2185,'2929255','São Gabriel','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2186,'2929305','São Gonçalo dos Campos','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2187,'2929354','São José da Vitória','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2188,'2929370','São José do Jacuípe','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2189,'2929404','São Miguel das Matas','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2190,'2929503','São Sebastião do Passé','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2191,'2929602','Sapeaçu','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2192,'2929701','Sátiro Dias','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2193,'2929750','Saubara','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2194,'2929800','Saúde','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2195,'2929909','Seabra','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2196,'2930006','Sebastião Laranjeiras','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2197,'2930105','Senhor do Bonfim','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2198,'2930154','Serra do Ramalho','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2199,'2930204','Sento Sé','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2200,'2930303','Serra Dourada','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2201,'2930402','Serra Preta','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2202,'2930501','Serrinha','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2203,'2930600','Serrolândia','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2204,'2930709','Simões Filho','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2205,'2930758','Sítio do Mato','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2206,'2930766','Sítio do Quinto','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2207,'2930774','Sobradinho','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2208,'2930808','Souto Soares','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2209,'2930907','Tabocas do Brejo Velho','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2210,'2931004','Tanhaçu','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2211,'2931053','Tanque Novo','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2212,'2931103','Tanquinho','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2213,'2931202','Taperoá','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2214,'2931301','Tapiramutá','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2215,'2931350','Teixeira de Freitas','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2216,'2931400','Teodoro Sampaio','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2217,'2931509','Teofilândia','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2218,'2931608','Teolândia','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2219,'2931707','Terra Nova','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2220,'2931806','Tremedal','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2221,'2931905','Tucano','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2222,'2932002','Uauá','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2223,'2932101','Ubaíra','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2224,'2932200','Ubaitaba','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2225,'2932309','Ubatã','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2226,'2932408','Uibaí','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2227,'2932457','Umburanas','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2228,'2932507','Una','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2229,'2932606','Urandi','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2230,'2932705','Uruçuca','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2231,'2932804','Utinga','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2232,'2932903','Valença','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2233,'2933000','Valente','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2234,'2933059','Várzea da Roça','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2235,'2933109','Várzea do Poço','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2236,'2933158','Várzea Nova','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2237,'2933174','Varzedo','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2238,'2933208','Vera Cruz','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2239,'2933257','Vereda','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2240,'2933307','Vitória da Conquista','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2241,'2933406','Wagner','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2242,'2933455','Wanderley','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2243,'2933505','Wenceslau Guimarães','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2244,'2933604','Xique-Xique','BA','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2245,'3100104','Abadia dos Dourados','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2246,'3100203','Abaeté','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2247,'3100302','Abre Campo','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2248,'3100401','Acaiaca','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2249,'3100500','Açucena','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2250,'3100609','Água Boa','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2251,'3100708','Água Comprida','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2252,'3100807','Aguanil','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2253,'3100906','Águas Formosas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2254,'3101003','Águas Vermelhas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2255,'3101102','Aimorés','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2256,'3101201','Aiuruoca','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2257,'3101300','Alagoa','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2258,'3101409','Albertina','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2259,'3101508','Além Paraíba','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2260,'3101607','Alfenas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2261,'3101631','Alfredo Vasconcelos','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2262,'3101706','Almenara','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2263,'3101805','Alpercata','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2264,'3101904','Alpinópolis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2265,'3102001','Alterosa','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2266,'3102050','Alto Caparaó','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2267,'3102100','Alto Rio Doce','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2268,'3102209','Alvarenga','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2269,'3102308','Alvinópolis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2270,'3102407','Alvorada de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2271,'3102506','Amparo do Serra','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2272,'3102605','Andradas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2273,'3102704','Cachoeira de Pajeú','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2274,'3102803','Andrelândia','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2275,'3102852','Angelândia','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2276,'3102902','Antônio Carlos','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2277,'3103009','Antônio Dias','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2278,'3103108','Antônio Prado de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2279,'3103207','Araçaí','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2280,'3103306','Aracitaba','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2281,'3103405','Araçuaí','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2282,'3103504','Araguari','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2283,'3103603','Arantina','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2284,'3103702','Araponga','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2285,'3103751','Araporã','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2286,'3103801','Arapuá','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2287,'3103900','Araújos','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2288,'3104007','Araxá','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2289,'3104106','Arceburgo','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2290,'3104205','Arcos','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2291,'3104304','Areado','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2292,'3104403','Argirita','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2293,'3104452','Aricanduva','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2294,'3104502','Arinos','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2295,'3104601','Astolfo Dutra','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2296,'3104700','Ataléia','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2297,'3104809','Augusto de Lima','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2298,'3104908','Baependi','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2299,'3105004','Baldim','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2300,'3105103','Bambuí','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2301,'3105202','Bandeira','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2302,'3105301','Bandeira do Sul','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2303,'3105400','Barão de Cocais','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2304,'3105509','Barão de Monte Alto','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2305,'3105608','Barbacena','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2306,'3105707','Barra Longa','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2307,'3105905','Barroso','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2308,'3106002','Bela Vista de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2309,'3106101','Belmiro Braga','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2310,'3106200','Belo Horizonte','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2311,'3106309','Belo Oriente','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2312,'3106408','Belo Vale','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2313,'3106507','Berilo','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2314,'3106606','Bertópolis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2315,'3106655','Berizal','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2316,'3106705','Betim','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2317,'3106804','Bias Fortes','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2318,'3106903','Bicas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2319,'3107000','Biquinhas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2320,'3107109','Boa Esperança','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2321,'3107208','Bocaina de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2322,'3107307','Bocaiúva','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2323,'3107406','Bom Despacho','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2324,'3107505','Bom Jardim de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2325,'3107604','Bom Jesus da Penha','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2326,'3107703','Bom Jesus do Amparo','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2327,'3107802','Bom Jesus do Galho','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2328,'3107901','Bom Repouso','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2329,'3108008','Bom Sucesso','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2330,'3108107','Bonfim','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2331,'3108206','Bonfinópolis de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2332,'3108255','Bonito de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2333,'3108305','Borda da Mata','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2334,'3108404','Botelhos','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2335,'3108503','Botumirim','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2336,'3108552','Brasilândia de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2337,'3108602','Brasília de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2338,'3108701','Brás Pires','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2339,'3108800','Braúnas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2340,'3108909','Brazópolis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2341,'3109006','Brumadinho','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2342,'3109105','Bueno Brandão','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2343,'3109204','Buenópolis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2344,'3109253','Bugre','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2345,'3109303','Buritis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2346,'3109402','Buritizeiro','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2347,'3109451','Cabeceira Grande','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2348,'3109501','Cabo Verde','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2349,'3109600','Cachoeira da Prata','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2350,'3109709','Cachoeira de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2351,'3109808','Cachoeira Dourada','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2352,'3109907','Caetanópolis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2353,'3110004','Caeté','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2354,'3110103','Caiana','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2355,'3110202','Cajuri','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2356,'3110301','Caldas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2357,'3110400','Camacho','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2358,'3110509','Camanducaia','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2359,'3110608','Cambuí','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2360,'3110707','Cambuquira','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2361,'3110806','Campanário','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2362,'3110905','Campanha','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2363,'3111002','Campestre','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2364,'3111101','Campina Verde','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2365,'3111150','Campo Azul','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2366,'3111200','Campo Belo','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2367,'3111309','Campo do Meio','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2368,'3111408','Campo Florido','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2369,'3111507','Campos Altos','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2370,'3111606','Campos Gerais','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2371,'3111705','Canaã','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2372,'3111804','Canápolis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2373,'3111903','Cana Verde','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2374,'3112000','Candeias','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2375,'3112059','Cantagalo','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2376,'3112109','Caparaó','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2377,'3112208','Capela Nova','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2378,'3112307','Capelinha','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2379,'3112406','Capetinga','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2380,'3112505','Capim Branco','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2381,'3112604','Capinópolis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2382,'3112653','Capitão Andrade','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2383,'3112703','Capitão Enéas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2384,'3112802','Capitólio','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2385,'3112901','Caputira','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2386,'3113008','Caraí','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2387,'3113107','Caranaíba','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2388,'3113206','Carandaí','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2389,'3113305','Carangola','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2390,'3113404','Caratinga','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2391,'3113503','Carbonita','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2392,'3113602','Careaçu','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2393,'3113701','Carlos Chagas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2394,'3113800','Carmésia','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2395,'3113909','Carmo da Cachoeira','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2396,'3114006','Carmo da Mata','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2397,'3114105','Carmo de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2398,'3114204','Carmo do Cajuru','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2399,'3114303','Carmo do Paranaíba','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2400,'3114402','Carmo do Rio Claro','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2401,'3114501','Carmópolis de Minas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2402,'3114550','Carneirinho','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2403,'3114600','Carrancas','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2404,'3114709','Carvalhópolis','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2405,'3114808','Carvalhos','MG','2023-08-23 12:55:39','2023-08-23 12:55:39'),(2406,'3114907','Casa Grande','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2407,'3115003','Cascalho Rico','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2408,'3115102','Cássia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2409,'3115201','Conceição da Barra de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2410,'3115300','Cataguases','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2411,'3115359','Catas Altas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2412,'3115409','Catas Altas da Noruega','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2413,'3115458','Catuji','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2414,'3115474','Catuti','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2415,'3115508','Caxambu','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2416,'3115607','Cedro do Abaeté','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2417,'3115706','Central de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2418,'3115805','Centralina','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2419,'3115904','Chácara','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2420,'3116001','Chalé','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2421,'3116100','Chapada do Norte','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2422,'3116159','Chapada Gaúcha','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2423,'3116209','Chiador','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2424,'3116308','Cipotânea','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2425,'3116407','Claraval','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2426,'3116506','Claro dos Poções','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2427,'3116605','Cláudio','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2428,'3116704','Coimbra','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2429,'3116803','Coluna','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2430,'3116902','Comendador Gomes','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2431,'3117009','Comercinho','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2432,'3117108','Conceição da Aparecida','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2433,'3117207','Conceição das Pedras','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2434,'3117306','Conceição das Alagoas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2435,'3117405','Conceição de Ipanema','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2436,'3117504','Conceição do Mato Dentro','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2437,'3117603','Conceição do Pará','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2438,'3117702','Conceição do Rio Verde','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2439,'3117801','Conceição dos Ouros','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2440,'3117836','Cônego Marinho','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2441,'3117876','Confins','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2442,'3117900','Congonhal','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2443,'3118007','Congonhas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2444,'3118106','Congonhas do Norte','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2445,'3118205','Conquista','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2446,'3118304','Conselheiro Lafaiete','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2447,'3118403','Conselheiro Pena','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2448,'3118502','Consolação','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2449,'3118601','Contagem','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2450,'3118700','Coqueiral','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2451,'3118809','Coração de Jesus','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2452,'3118908','Cordisburgo','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2453,'3119005','Cordislândia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2454,'3119104','Corinto','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2455,'3119203','Coroaci','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2456,'3119302','Coromandel','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2457,'3119401','Coronel Fabriciano','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2458,'3119500','Coronel Murta','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2459,'3119609','Coronel Pacheco','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2460,'3119708','Coronel Xavier Chaves','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2461,'3119807','Córrego Danta','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2462,'3119906','Córrego do Bom Jesus','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2463,'3119955','Córrego Fundo','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2464,'3120003','Córrego Novo','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2465,'3120102','Couto de Magalhães de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2466,'3120151','Crisólita','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2467,'3120201','Cristais','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2468,'3120300','Cristália','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2469,'3120409','Cristiano Otoni','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2470,'3120508','Cristina','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2471,'3120607','Crucilândia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2472,'3120706','Cruzeiro da Fortaleza','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2473,'3120805','Cruzília','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2474,'3120839','Cuparaque','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2475,'3120870','Curral de Dentro','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2476,'3120904','Curvelo','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2477,'3121001','Datas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2478,'3121100','Delfim Moreira','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2479,'3121209','Delfinópolis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2480,'3121258','Delta','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2481,'3121308','Descoberto','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2482,'3121407','Desterro de Entre Rios','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2483,'3121506','Desterro do Melo','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2484,'3121605','Diamantina','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2485,'3121704','Diogo de Vasconcelos','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2486,'3121803','Dionísio','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2487,'3121902','Divinésia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2488,'3122009','Divino','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2489,'3122108','Divino das Laranjeiras','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2490,'3122207','Divinolândia de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2491,'3122306','Divinópolis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2492,'3122355','Divisa Alegre','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2493,'3122405','Divisa Nova','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2494,'3122454','Divisópolis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2495,'3122470','Dom Bosco','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2496,'3122504','Dom Cavati','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2497,'3122603','Dom Joaquim','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2498,'3122702','Dom Silvério','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2499,'3122801','Dom Viçoso','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2500,'3122900','Dona Eusébia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2501,'3123007','Dores de Campos','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2502,'3123106','Dores de Guanhães','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2503,'3123205','Dores do Indaiá','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2504,'3123304','Dores do Turvo','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2505,'3123403','Doresópolis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2506,'3123502','Douradoquara','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2507,'3123528','Durandé','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2508,'3123601','Elói Mendes','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2509,'3123700','Engenheiro Caldas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2510,'3123809','Engenheiro Navarro','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2511,'3123858','Entre Folhas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2512,'3123908','Entre Rios de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2513,'3124005','Ervália','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2514,'3124104','Esmeraldas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2515,'3124203','Espera Feliz','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2516,'3124302','Espinosa','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2517,'3124401','Espírito Santo do Dourado','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2518,'3124500','Estiva','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2519,'3124609','Estrela Dalva','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2520,'3124708','Estrela do Indaiá','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2521,'3124807','Estrela do Sul','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2522,'3124906','Eugenópolis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2523,'3125002','Ewbank da Câmara','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2524,'3125101','Extrema','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2525,'3125200','Fama','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2526,'3125309','Faria Lemos','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2527,'3125408','Felício dos Santos','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2528,'3125507','São Gonçalo do Rio Preto','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2529,'3125606','Felisburgo','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2530,'3125705','Felixlândia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2531,'3125804','Fernandes Tourinho','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2532,'3125903','Ferros','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2533,'3125952','Fervedouro','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2534,'3126000','Florestal','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2535,'3126109','Formiga','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2536,'3126208','Formoso','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2537,'3126307','Fortaleza de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2538,'3126406','Fortuna de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2539,'3126505','Francisco Badaró','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2540,'3126604','Francisco Dumont','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2541,'3126703','Francisco Sá','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2542,'3126752','Franciscópolis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2543,'3126802','Frei Gaspar','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2544,'3126901','Frei Inocêncio','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2545,'3126950','Frei Lagonegro','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2546,'3127008','Fronteira','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2547,'3127057','Fronteira dos Vales','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2548,'3127073','Fruta de Leite','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2549,'3127107','Frutal','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2550,'3127206','Funilândia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2551,'3127305','Galiléia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2552,'3127339','Gameleiras','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2553,'3127354','Glaucilândia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2554,'3127370','Goiabeira','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2555,'3127388','Goianá','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2556,'3127404','Gonçalves','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2557,'3127503','Gonzaga','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2558,'3127602','Gouveia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2559,'3127701','Governador Valadares','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2560,'3127800','Grão Mogol','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2561,'3127909','Grupiara','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2562,'3128006','Guanhães','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2563,'3128105','Guapé','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2564,'3128204','Guaraciaba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2565,'3128253','Guaraciama','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2566,'3128303','Guaranésia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2567,'3128402','Guarani','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2568,'3128501','Guarará','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2569,'3128600','Guarda-Mor','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2570,'3128709','Guaxupé','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2571,'3128808','Guidoval','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2572,'3128907','Guimarânia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2573,'3129004','Guiricema','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2574,'3129103','Gurinhatã','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2575,'3129202','Heliodora','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2576,'3129301','Iapu','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2577,'3129400','Ibertioga','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2578,'3129509','Ibiá','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2579,'3129608','Ibiaí','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2580,'3129657','Ibiracatu','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2581,'3129707','Ibiraci','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2582,'3129806','Ibirité','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2583,'3129905','Ibitiúra de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2584,'3130002','Ibituruna','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2585,'3130051','Icaraí de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2586,'3130101','Igarapé','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2587,'3130200','Igaratinga','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2588,'3130309','Iguatama','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2589,'3130408','Ijaci','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2590,'3130507','Ilicínea','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2591,'3130556','Imbé de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2592,'3130606','Inconfidentes','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2593,'3130655','Indaiabira','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2594,'3130705','Indianópolis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2595,'3130804','Ingaí','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2596,'3130903','Inhapim','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2597,'3131000','Inhaúma','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2598,'3131109','Inimutaba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2599,'3131158','Ipaba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2600,'3131208','Ipanema','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2601,'3131307','Ipatinga','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2602,'3131406','Ipiaçu','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2603,'3131505','Ipuiúna','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2604,'3131604','Iraí de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2605,'3131703','Itabira','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2606,'3131802','Itabirinha','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2607,'3131901','Itabirito','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2608,'3132008','Itacambira','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2609,'3132107','Itacarambi','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2610,'3132206','Itaguara','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2611,'3132305','Itaipé','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2612,'3132404','Itajubá','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2613,'3132503','Itamarandiba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2614,'3132602','Itamarati de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2615,'3132701','Itambacuri','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2616,'3132800','Itambé do Mato Dentro','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2617,'3132909','Itamogi','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2618,'3133006','Itamonte','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2619,'3133105','Itanhandu','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2620,'3133204','Itanhomi','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2621,'3133303','Itaobim','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2622,'3133402','Itapagipe','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2623,'3133501','Itapecerica','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2624,'3133600','Itapeva','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2625,'3133709','Itatiaiuçu','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2626,'3133758','Itaú de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2627,'3133808','Itaúna','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2628,'3133907','Itaverava','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2629,'3134004','Itinga','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2630,'3134103','Itueta','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2631,'3134202','Ituiutaba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2632,'3134301','Itumirim','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2633,'3134400','Iturama','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2634,'3134509','Itutinga','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2635,'3134608','Jaboticatubas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2636,'3134707','Jacinto','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2637,'3134806','Jacuí','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2638,'3134905','Jacutinga','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2639,'3135001','Jaguaraçu','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2640,'3135050','Jaíba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2641,'3135076','Jampruca','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2642,'3135100','Janaúba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2643,'3135209','Januária','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2644,'3135308','Japaraíba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2645,'3135357','Japonvar','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2646,'3135407','Jeceaba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2647,'3135456','Jenipapo de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2648,'3135506','Jequeri','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2649,'3135605','Jequitaí','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2650,'3135704','Jequitibá','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2651,'3135803','Jequitinhonha','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2652,'3135902','Jesuânia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2653,'3136009','Joaíma','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2654,'3136108','Joanésia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2655,'3136207','João Monlevade','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2656,'3136306','João Pinheiro','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2657,'3136405','Joaquim Felício','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2658,'3136504','Jordânia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2659,'3136520','José Gonçalves de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2660,'3136553','José Raydan','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2661,'3136579','Josenópolis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2662,'3136603','Nova União','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2663,'3136652','Juatuba','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2664,'3136702','Juiz de Fora','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2665,'3136801','Juramento','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2666,'3136900','Juruaia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2667,'3136959','Juvenília','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2668,'3137007','Ladainha','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2669,'3137106','Lagamar','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2670,'3137205','Lagoa da Prata','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2671,'3137304','Lagoa dos Patos','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2672,'3137403','Lagoa Dourada','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2673,'3137502','Lagoa Formosa','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2674,'3137536','Lagoa Grande','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2675,'3137601','Lagoa Santa','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2676,'3137700','Lajinha','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2677,'3137809','Lambari','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2678,'3137908','Lamim','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2679,'3138005','Laranjal','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2680,'3138104','Lassance','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2681,'3138203','Lavras','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2682,'3138302','Leandro Ferreira','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2683,'3138351','Leme do Prado','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2684,'3138401','Leopoldina','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2685,'3138500','Liberdade','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2686,'3138609','Lima Duarte','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2687,'3138625','Limeira do Oeste','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2688,'3138658','Lontra','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2689,'3138674','Luisburgo','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2690,'3138682','Luislândia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2691,'3138708','Luminárias','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2692,'3138807','Luz','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2693,'3138906','Machacalis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2694,'3139003','Machado','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2695,'3139102','Madre de Deus de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2696,'3139201','Malacacheta','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2697,'3139250','Mamonas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2698,'3139300','Manga','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2699,'3139409','Manhuaçu','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2700,'3139508','Manhumirim','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2701,'3139607','Mantena','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2702,'3139706','Maravilhas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2703,'3139805','Mar de Espanha','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2704,'3139904','Maria da Fé','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2705,'3140001','Mariana','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2706,'3140100','Marilac','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2707,'3140159','Mário Campos','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2708,'3140209','Maripá de Minas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2709,'3140308','Marliéria','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2710,'3140407','Marmelópolis','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2711,'3140506','Martinho Campos','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2712,'3140530','Martins Soares','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2713,'3140555','Mata Verde','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2714,'3140605','Materlândia','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2715,'3140704','Mateus Leme','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2716,'3140803','Matias Barbosa','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2717,'3140852','Matias Cardoso','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2718,'3140902','Matipó','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2719,'3141009','Mato Verde','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2720,'3141108','Matozinhos','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2721,'3141207','Matutina','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2722,'3141306','Medeiros','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2723,'3141405','Medina','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2724,'3141504','Mendes Pimentel','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2725,'3141603','Mercês','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2726,'3141702','Mesquita','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2727,'3141801','Minas Novas','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2728,'3141900','Minduri','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2729,'3142007','Mirabela','MG','2023-08-23 12:55:40','2023-08-23 12:55:40'),(2730,'3142106','Miradouro','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2731,'3142205','Miraí','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2732,'3142254','Miravânia','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2733,'3142304','Moeda','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2734,'3142403','Moema','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2735,'3142502','Monjolos','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2736,'3142601','Monsenhor Paulo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2737,'3142700','Montalvânia','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2738,'3142809','Monte Alegre de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2739,'3142908','Monte Azul','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2740,'3143005','Monte Belo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2741,'3143104','Monte Carmelo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2742,'3143153','Monte Formoso','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2743,'3143203','Monte Santo de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2744,'3143302','Montes Claros','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2745,'3143401','Monte Sião','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2746,'3143450','Montezuma','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2747,'3143500','Morada Nova de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2748,'3143609','Morro da Garça','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2749,'3143708','Morro do Pilar','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2750,'3143807','Munhoz','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2751,'3143906','Muriaé','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2752,'3144003','Mutum','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2753,'3144102','Muzambinho','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2754,'3144201','Nacip Raydan','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2755,'3144300','Nanuque','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2756,'3144359','Naque','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2757,'3144375','Natalândia','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2758,'3144409','Natércia','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2759,'3144508','Nazareno','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2760,'3144607','Nepomuceno','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2761,'3144656','Ninheira','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2762,'3144672','Nova Belém','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2763,'3144706','Nova Era','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2764,'3144805','Nova Lima','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2765,'3144904','Nova Módica','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2766,'3145000','Nova Ponte','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2767,'3145059','Nova Porteirinha','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2768,'3145109','Nova Resende','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2769,'3145208','Nova Serrana','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2770,'3145307','Novo Cruzeiro','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2771,'3145356','Novo Oriente de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2772,'3145372','Novorizonte','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2773,'3145406','Olaria','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2774,'3145455','Olhos-D\'Água','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2775,'3145505','Olímpio Noronha','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2776,'3145604','Oliveira','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2777,'3145703','Oliveira Fortes','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2778,'3145802','Onça de Pitangui','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2779,'3145851','Oratórios','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2780,'3145877','Orizânia','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2781,'3145901','Ouro Branco','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2782,'3146008','Ouro Fino','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2783,'3146107','Ouro Preto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2784,'3146206','Ouro Verde de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2785,'3146255','Padre Carvalho','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2786,'3146305','Padre Paraíso','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2787,'3146404','Paineiras','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2788,'3146503','Pains','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2789,'3146552','Pai Pedro','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2790,'3146602','Paiva','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2791,'3146701','Palma','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2792,'3146750','Palmópolis','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2793,'3146909','Papagaios','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2794,'3147006','Paracatu','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2795,'3147105','Pará de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2796,'3147204','Paraguaçu','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2797,'3147303','Paraisópolis','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2798,'3147402','Paraopeba','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2799,'3147501','Passabém','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2800,'3147600','Passa Quatro','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2801,'3147709','Passa Tempo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2802,'3147808','Passa-Vinte','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2803,'3147907','Passos','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2804,'3147956','Patis','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2805,'3148004','Patos de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2806,'3148103','Patrocínio','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2807,'3148202','Patrocínio do Muriaé','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2808,'3148301','Paula Cândido','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2809,'3148400','Paulistas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2810,'3148509','Pavão','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2811,'3148608','Peçanha','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2812,'3148707','Pedra Azul','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2813,'3148756','Pedra Bonita','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2814,'3148806','Pedra do Anta','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2815,'3148905','Pedra do Indaiá','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2816,'3149002','Pedra Dourada','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2817,'3149101','Pedralva','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2818,'3149150','Pedras de Maria da Cruz','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2819,'3149200','Pedrinópolis','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2820,'3149309','Pedro Leopoldo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2821,'3149408','Pedro Teixeira','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2822,'3149507','Pequeri','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2823,'3149606','Pequi','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2824,'3149705','Perdigão','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2825,'3149804','Perdizes','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2826,'3149903','Perdões','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2827,'3149952','Periquito','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2828,'3150000','Pescador','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2829,'3150109','Piau','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2830,'3150158','Piedade de Caratinga','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2831,'3150208','Piedade de Ponte Nova','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2832,'3150307','Piedade do Rio Grande','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2833,'3150406','Piedade dos Gerais','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2834,'3150505','Pimenta','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2835,'3150539','Pingo-D\'Água','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2836,'3150570','Pintópolis','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2837,'3150604','Piracema','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2838,'3150703','Pirajuba','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2839,'3150802','Piranga','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2840,'3150901','Piranguçu','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2841,'3151008','Piranguinho','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2842,'3151107','Pirapetinga','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2843,'3151206','Pirapora','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2844,'3151305','Piraúba','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2845,'3151404','Pitangui','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2846,'3151503','Piumhi','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2847,'3151602','Planura','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2848,'3151701','Poço Fundo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2849,'3151800','Poços de Caldas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2850,'3151909','Pocrane','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2851,'3152006','Pompéu','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2852,'3152105','Ponte Nova','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2853,'3152131','Ponto Chique','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2854,'3152170','Ponto dos Volantes','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2855,'3152204','Porteirinha','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2856,'3152303','Porto Firme','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2857,'3152402','Poté','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2858,'3152501','Pouso Alegre','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2859,'3152600','Pouso Alto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2860,'3152709','Prados','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2861,'3152808','Prata','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2862,'3152907','Pratápolis','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2863,'3153004','Pratinha','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2864,'3153103','Presidente Bernardes','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2865,'3153202','Presidente Juscelino','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2866,'3153301','Presidente Kubitschek','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2867,'3153400','Presidente Olegário','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2868,'3153509','Alto Jequitibá','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2869,'3153608','Prudente de Morais','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2870,'3153707','Quartel Geral','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2871,'3153806','Queluzito','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2872,'3153905','Raposos','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2873,'3154002','Raul Soares','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2874,'3154101','Recreio','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2875,'3154150','Reduto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2876,'3154200','Resende Costa','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2877,'3154309','Resplendor','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2878,'3154408','Ressaquinha','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2879,'3154457','Riachinho','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2880,'3154507','Riacho dos Machados','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2881,'3154606','Ribeirão das Neves','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2882,'3154705','Ribeirão Vermelho','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2883,'3154804','Rio Acima','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2884,'3154903','Rio Casca','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2885,'3155009','Rio Doce','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2886,'3155108','Rio do Prado','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2887,'3155207','Rio Espera','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2888,'3155306','Rio Manso','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2889,'3155405','Rio Novo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2890,'3155504','Rio Paranaíba','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2891,'3155603','Rio Pardo de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2892,'3155702','Rio Piracicaba','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2893,'3155801','Rio Pomba','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2894,'3155900','Rio Preto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2895,'3156007','Rio Vermelho','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2896,'3156106','Ritápolis','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2897,'3156205','Rochedo de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2898,'3156304','Rodeiro','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2899,'3156403','Romaria','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2900,'3156452','Rosário da Limeira','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2901,'3156502','Rubelita','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2902,'3156601','Rubim','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2903,'3156700','Sabará','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2904,'3156809','Sabinópolis','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2905,'3156908','Sacramento','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2906,'3157005','Salinas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2907,'3157104','Salto da Divisa','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2908,'3157203','Santa Bárbara','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2909,'3157252','Santa Bárbara do Leste','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2910,'3157278','Santa Bárbara do Monte Verde','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2911,'3157302','Santa Bárbara do Tugúrio','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2912,'3157336','Santa Cruz de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2913,'3157377','Santa Cruz de Salinas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2914,'3157401','Santa Cruz do Escalvado','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2915,'3157500','Santa Efigênia de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2916,'3157609','Santa Fé de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2917,'3157658','Santa Helena de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2918,'3157708','Santa Juliana','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2919,'3157807','Santa Luzia','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2920,'3157906','Santa Margarida','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2921,'3158003','Santa Maria de Itabira','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2922,'3158102','Santa Maria do Salto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2923,'3158201','Santa Maria do Suaçuí','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2924,'3158300','Santana da Vargem','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2925,'3158409','Santana de Cataguases','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2926,'3158508','Santana de Pirapama','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2927,'3158607','Santana do Deserto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2928,'3158706','Santana do Garambéu','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2929,'3158805','Santana do Jacaré','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2930,'3158904','Santana do Manhuaçu','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2931,'3158953','Santana do Paraíso','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2932,'3159001','Santana do Riacho','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2933,'3159100','Santana dos Montes','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2934,'3159209','Santa Rita de Caldas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2935,'3159308','Santa Rita de Jacutinga','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2936,'3159357','Santa Rita de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2937,'3159407','Santa Rita de Ibitipoca','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2938,'3159506','Santa Rita do Itueto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2939,'3159605','Santa Rita do Sapucaí','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2940,'3159704','Santa Rosa da Serra','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2941,'3159803','Santa Vitória','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2942,'3159902','Santo Antônio do Amparo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2943,'3160009','Santo Antônio do Aventureiro','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2944,'3160108','Santo Antônio do Grama','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2945,'3160207','Santo Antônio do Itambé','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2946,'3160306','Santo Antônio do Jacinto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2947,'3160405','Santo Antônio do Monte','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2948,'3160454','Santo Antônio do Retiro','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2949,'3160504','Santo Antônio do Rio Abaixo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2950,'3160603','Santo Hipólito','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2951,'3160702','Santos Dumont','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2952,'3160801','São Bento Abade','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2953,'3160900','São Brás do Suaçuí','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2954,'3160959','São Domingos das Dores','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2955,'3161007','São Domingos do Prata','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2956,'3161056','São Félix de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2957,'3161106','São Francisco','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2958,'3161205','São Francisco de Paula','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2959,'3161304','São Francisco de Sales','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2960,'3161403','São Francisco do Glória','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2961,'3161502','São Geraldo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2962,'3161601','São Geraldo da Piedade','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2963,'3161650','São Geraldo do Baixio','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2964,'3161700','São Gonçalo do Abaeté','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2965,'3161809','São Gonçalo do Pará','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2966,'3161908','São Gonçalo do Rio Abaixo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2967,'3162005','São Gonçalo do Sapucaí','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2968,'3162104','São Gotardo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2969,'3162203','São João Batista do Glória','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2970,'3162252','São João da Lagoa','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2971,'3162302','São João da Mata','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2972,'3162401','São João da Ponte','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2973,'3162450','São João das Missões','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2974,'3162500','São João del Rei','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2975,'3162559','São João do Manhuaçu','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2976,'3162575','São João do Manteninha','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2977,'3162609','São João do Oriente','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2978,'3162658','São João do Pacuí','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2979,'3162708','São João do Paraíso','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2980,'3162807','São João Evangelista','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2981,'3162906','São João Nepomuceno','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2982,'3162922','São Joaquim de Bicas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2983,'3162948','São José da Barra','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2984,'3162955','São José da Lapa','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2985,'3163003','São José da Safira','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2986,'3163102','São José da Varginha','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2987,'3163201','São José do Alegre','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2988,'3163300','São José do Divino','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2989,'3163409','São José do Goiabal','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2990,'3163508','São José do Jacuri','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2991,'3163607','São José do Mantimento','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2992,'3163706','São Lourenço','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2993,'3163805','São Miguel do Anta','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2994,'3163904','São Pedro da União','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2995,'3164001','São Pedro dos Ferros','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2996,'3164100','São Pedro do Suaçuí','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2997,'3164209','São Romão','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2998,'3164308','São Roque de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(2999,'3164407','São Sebastião da Bela Vista','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3000,'3164431','São Sebastião da Vargem Alegre','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3001,'3164472','São Sebastião do Anta','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3002,'3164506','São Sebastião do Maranhão','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3003,'3164605','São Sebastião do Oeste','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3004,'3164704','São Sebastião do Paraíso','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3005,'3164803','São Sebastião do Rio Preto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3006,'3164902','São Sebastião do Rio Verde','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3007,'3165008','São Tiago','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3008,'3165107','São Tomás de Aquino','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3009,'3165206','São Thomé das Letras','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3010,'3165305','São Vicente de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3011,'3165404','Sapucaí-Mirim','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3012,'3165503','Sardoá','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3013,'3165537','Sarzedo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3014,'3165552','Setubinha','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3015,'3165560','Sem-Peixe','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3016,'3165578','Senador Amaral','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3017,'3165602','Senador Cortes','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3018,'3165701','Senador Firmino','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3019,'3165800','Senador José Bento','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3020,'3165909','Senador Modestino Gonçalves','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3021,'3166006','Senhora de Oliveira','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3022,'3166105','Senhora do Porto','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3023,'3166204','Senhora dos Remédios','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3024,'3166303','Sericita','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3025,'3166402','Seritinga','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3026,'3166501','Serra Azul de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3027,'3166600','Serra da Saudade','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3028,'3166709','Serra dos Aimorés','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3029,'3166808','Serra do Salitre','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3030,'3166907','Serrania','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3031,'3166956','Serranópolis de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3032,'3167004','Serranos','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3033,'3167103','Serro','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3034,'3167202','Sete Lagoas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3035,'3167301','Silveirânia','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3036,'3167400','Silvianópolis','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3037,'3167509','Simão Pereira','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3038,'3167608','Simonésia','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3039,'3167707','Sobrália','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3040,'3167806','Soledade de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3041,'3167905','Tabuleiro','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3042,'3168002','Taiobeiras','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3043,'3168051','Taparuba','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3044,'3168101','Tapira','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3045,'3168200','Tapiraí','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3046,'3168309','Taquaraçu de Minas','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3047,'3168408','Tarumirim','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3048,'3168507','Teixeiras','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3049,'3168606','Teófilo Otoni','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3050,'3168705','Timóteo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3051,'3168804','Tiradentes','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3052,'3168903','Tiros','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3053,'3169000','Tocantins','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3054,'3169059','Tocos do Moji','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3055,'3169109','Toledo','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3056,'3169208','Tombos','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3057,'3169307','Três Corações','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3058,'3169356','Três Marias','MG','2023-08-23 12:55:41','2023-08-23 12:55:41'),(3059,'3169406','Três Pontas','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3060,'3169505','Tumiritinga','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3061,'3169604','Tupaciguara','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3062,'3169703','Turmalina','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3063,'3169802','Turvolândia','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3064,'3169901','Ubá','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3065,'3170008','Ubaí','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3066,'3170057','Ubaporanga','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3067,'3170107','Uberaba','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3068,'3170206','Uberlândia','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3069,'3170305','Umburatiba','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3070,'3170404','Unaí','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3071,'3170438','União de Minas','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3072,'3170479','Uruana de Minas','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3073,'3170503','Urucânia','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3074,'3170529','Urucuia','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3075,'3170578','Vargem Alegre','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3076,'3170602','Vargem Bonita','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3077,'3170651','Vargem Grande do Rio Pardo','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3078,'3170701','Varginha','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3079,'3170750','Varjão de Minas','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3080,'3170800','Várzea da Palma','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3081,'3170909','Varzelândia','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3082,'3171006','Vazante','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3083,'3171030','Verdelândia','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3084,'3171071','Veredinha','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3085,'3171105','Veríssimo','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3086,'3171154','Vermelho Novo','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3087,'3171204','Vespasiano','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3088,'3171303','Viçosa','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3089,'3171402','Vieiras','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3090,'3171501','Mathias Lobato','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3091,'3171600','Virgem da Lapa','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3092,'3171709','Virgínia','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3093,'3171808','Virginópolis','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3094,'3171907','Virgolândia','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3095,'3172004','Visconde do Rio Branco','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3096,'3172103','Volta Grande','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3097,'3172202','Wenceslau Braz','MG','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3098,'3200102','Afonso Cláudio','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3099,'3200136','Águia Branca','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3100,'3200169','Água Doce do Norte','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3101,'3200201','Alegre','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3102,'3200300','Alfredo Chaves','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3103,'3200359','Alto Rio Novo','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3104,'3200409','Anchieta','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3105,'3200508','Apiacá','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3106,'3200607','Aracruz','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3107,'3200706','Atilio Vivacqua','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3108,'3200805','Baixo Guandu','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3109,'3200904','Barra de São Francisco','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3110,'3201001','Boa Esperança','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3111,'3201100','Bom Jesus do Norte','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3112,'3201159','Brejetuba','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3113,'3201209','Cachoeiro de Itapemirim','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3114,'3201308','Cariacica','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3115,'3201407','Castelo','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3116,'3201506','Colatina','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3117,'3201605','Conceição da Barra','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3118,'3201704','Conceição do Castelo','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3119,'3201803','Divino de São Lourenço','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3120,'3201902','Domingos Martins','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3121,'3202009','Dores do Rio Preto','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3122,'3202108','Ecoporanga','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3123,'3202207','Fundão','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3124,'3202256','Governador Lindenberg','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3125,'3202306','Guaçuí','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3126,'3202405','Guarapari','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3127,'3202454','Ibatiba','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3128,'3202504','Ibiraçu','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3129,'3202553','Ibitirama','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3130,'3202603','Iconha','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3131,'3202652','Irupi','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3132,'3202702','Itaguaçu','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3133,'3202801','Itapemirim','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3134,'3202900','Itarana','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3135,'3203007','Iúna','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3136,'3203056','Jaguaré','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3137,'3203106','Jerônimo Monteiro','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3138,'3203130','João Neiva','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3139,'3203163','Laranja da Terra','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3140,'3203205','Linhares','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3141,'3203304','Mantenópolis','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3142,'3203320','Marataízes','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3143,'3203346','Marechal Floriano','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3144,'3203353','Marilândia','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3145,'3203403','Mimoso do Sul','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3146,'3203502','Montanha','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3147,'3203601','Mucurici','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3148,'3203700','Muniz Freire','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3149,'3203809','Muqui','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3150,'3203908','Nova Venécia','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3151,'3204005','Pancas','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3152,'3204054','Pedro Canário','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3153,'3204104','Pinheiros','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3154,'3204203','Piúma','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3155,'3204252','Ponto Belo','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3156,'3204302','Presidente Kennedy','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3157,'3204351','Rio Bananal','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3158,'3204401','Rio Novo do Sul','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3159,'3204500','Santa Leopoldina','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3160,'3204559','Santa Maria de Jetibá','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3161,'3204609','Santa Teresa','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3162,'3204658','São Domingos do Norte','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3163,'3204708','São Gabriel da Palha','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3164,'3204807','São José do Calçado','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3165,'3204906','São Mateus','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3166,'3204955','São Roque do Canaã','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3167,'3205002','Serra','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3168,'3205010','Sooretama','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3169,'3205036','Vargem Alta','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3170,'3205069','Venda Nova do Imigrante','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3171,'3205101','Viana','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3172,'3205150','Vila Pavão','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3173,'3205176','Vila Valério','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3174,'3205200','Vila Velha','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3175,'3205309','Vitória','ES','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3176,'3300100','Angra dos Reis','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3177,'3300159','Aperibé','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3178,'3300209','Araruama','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3179,'3300225','Areal','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3180,'3300233','Armação dos Búzios','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3181,'3300258','Arraial do Cabo','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3182,'3300308','Barra do Piraí','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3183,'3300407','Barra Mansa','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3184,'3300456','Belford Roxo','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3185,'3300506','Bom Jardim','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3186,'3300605','Bom Jesus do Itabapoana','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3187,'3300704','Cabo Frio','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3188,'3300803','Cachoeiras de Macacu','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3189,'3300902','Cambuci','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3190,'3300936','Carapebus','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3191,'3300951','Comendador Levy Gasparian','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3192,'3301009','Campos dos Goytacazes','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3193,'3301108','Cantagalo','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3194,'3301157','Cardoso Moreira','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3195,'3301207','Carmo','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3196,'3301306','Casimiro de Abreu','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3197,'3301405','Conceição de Macabu','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3198,'3301504','Cordeiro','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3199,'3301603','Duas Barras','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3200,'3301702','Duque de Caxias','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3201,'3301801','Engenheiro Paulo de Frontin','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3202,'3301850','Guapimirim','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3203,'3301876','Iguaba Grande','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3204,'3301900','Itaboraí','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3205,'3302007','Itaguaí','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3206,'3302056','Italva','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3207,'3302106','Itaocara','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3208,'3302205','Itaperuna','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3209,'3302254','Itatiaia','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3210,'3302270','Japeri','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3211,'3302304','Laje do Muriaé','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3212,'3302403','Macaé','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3213,'3302452','Macuco','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3214,'3302502','Magé','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3215,'3302601','Mangaratiba','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3216,'3302700','Maricá','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3217,'3302809','Mendes','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3218,'3302858','Mesquita','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3219,'3302908','Miguel Pereira','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3220,'3303005','Miracema','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3221,'3303104','Natividade','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3222,'3303203','Nilópolis','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3223,'3303302','Niterói','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3224,'3303401','Nova Friburgo','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3225,'3303500','Nova Iguaçu','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3226,'3303609','Paracambi','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3227,'3303708','Paraíba do Sul','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3228,'3303807','Paraty','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3229,'3303856','Paty do Alferes','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3230,'3303906','Petrópolis','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3231,'3303955','Pinheiral','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3232,'3304003','Piraí','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3233,'3304102','Porciúncula','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3234,'3304110','Porto Real','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3235,'3304128','Quatis','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3236,'3304144','Queimados','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3237,'3304151','Quissamã','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3238,'3304201','Resende','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3239,'3304300','Rio Bonito','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3240,'3304409','Rio Claro','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3241,'3304508','Rio das Flores','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3242,'3304524','Rio das Ostras','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3243,'3304557','Rio de Janeiro','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3244,'3304607','Santa Maria Madalena','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3245,'3304706','Santo Antônio de Pádua','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3246,'3304755','São Francisco de Itabapoana','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3247,'3304805','São Fidélis','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3248,'3304904','São Gonçalo','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3249,'3305000','São João da Barra','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3250,'3305109','São João de Meriti','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3251,'3305133','São José de Ubá','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3252,'3305158','São José do Vale do Rio Preto','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3253,'3305208','São Pedro da Aldeia','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3254,'3305307','São Sebastião do Alto','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3255,'3305406','Sapucaia','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3256,'3305505','Saquarema','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3257,'3305554','Seropédica','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3258,'3305604','Silva Jardim','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3259,'3305703','Sumidouro','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3260,'3305752','Tanguá','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3261,'3305802','Teresópolis','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3262,'3305901','Trajano de Moraes','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3263,'3306008','Três Rios','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3264,'3306107','Valença','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3265,'3306156','Varre-Sai','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3266,'3306206','Vassouras','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3267,'3306305','Volta Redonda','RJ','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3268,'3500105','Adamantina','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3269,'3500204','Adolfo','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3270,'3500303','Aguaí','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3271,'3500402','Águas da Prata','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3272,'3500501','Águas de Lindóia','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3273,'3500550','Águas de Santa Bárbara','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3274,'3500600','Águas de São Pedro','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3275,'3500709','Agudos','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3276,'3500758','Alambari','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3277,'3500808','Alfredo Marcondes','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3278,'3500907','Altair','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3279,'3501004','Altinópolis','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3280,'3501103','Alto Alegre','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3281,'3501152','Alumínio','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3282,'3501202','Álvares Florence','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3283,'3501301','Álvares Machado','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3284,'3501400','Álvaro de Carvalho','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3285,'3501509','Alvinlândia','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3286,'3501608','Americana','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3287,'3501707','Américo Brasiliense','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3288,'3501806','Américo de Campos','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3289,'3501905','Amparo','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3290,'3502002','Analândia','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3291,'3502101','Andradina','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3292,'3502200','Angatuba','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3293,'3502309','Anhembi','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3294,'3502408','Anhumas','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3295,'3502507','Aparecida','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3296,'3502606','Aparecida D\'Oeste','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3297,'3502705','Apiaí','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3298,'3502754','Araçariguama','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3299,'3502804','Araçatuba','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3300,'3502903','Araçoiaba da Serra','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3301,'3503000','Aramina','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3302,'3503109','Arandu','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3303,'3503158','Arapeí','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3304,'3503208','Araraquara','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3305,'3503307','Araras','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3306,'3503356','Arco-Íris','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3307,'3503406','Arealva','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3308,'3503505','Areias','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3309,'3503604','Areiópolis','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3310,'3503703','Ariranha','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3311,'3503802','Artur Nogueira','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3312,'3503901','Arujá','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3313,'3503950','Aspásia','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3314,'3504008','Assis','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3315,'3504107','Atibaia','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3316,'3504206','Auriflama','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3317,'3504305','Avaí','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3318,'3504404','Avanhandava','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3319,'3504503','Avaré','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3320,'3504602','Bady Bassitt','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3321,'3504701','Balbinos','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3322,'3504800','Bálsamo','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3323,'3504909','Bananal','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3324,'3505005','Barão de Antonina','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3325,'3505104','Barbosa','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3326,'3505203','Bariri','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3327,'3505302','Barra Bonita','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3328,'3505351','Barra do Chapéu','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3329,'3505401','Barra do Turvo','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3330,'3505500','Barretos','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3331,'3505609','Barrinha','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3332,'3505708','Barueri','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3333,'3505807','Bastos','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3334,'3505906','Batatais','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3335,'3506003','Bauru','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3336,'3506102','Bebedouro','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3337,'3506201','Bento de Abreu','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3338,'3506300','Bernardino de Campos','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3339,'3506359','Bertioga','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3340,'3506409','Bilac','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3341,'3506508','Birigui','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3342,'3506607','Biritiba-Mirim','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3343,'3506706','Boa Esperança do Sul','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3344,'3506805','Bocaina','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3345,'3506904','Bofete','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3346,'3507001','Boituva','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3347,'3507100','Bom Jesus dos Perdões','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3348,'3507159','Bom Sucesso de Itararé','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3349,'3507209','Borá','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3350,'3507308','Boracéia','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3351,'3507407','Borborema','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3352,'3507456','Borebi','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3353,'3507506','Botucatu','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3354,'3507605','Bragança Paulista','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3355,'3507704','Braúna','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3356,'3507753','Brejo Alegre','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3357,'3507803','Brodowski','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3358,'3507902','Brotas','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3359,'3508009','Buri','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3360,'3508108','Buritama','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3361,'3508207','Buritizal','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3362,'3508306','Cabrália Paulista','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3363,'3508405','Cabreúva','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3364,'3508504','Caçapava','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3365,'3508603','Cachoeira Paulista','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3366,'3508702','Caconde','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3367,'3508801','Cafelândia','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3368,'3508900','Caiabu','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3369,'3509007','Caieiras','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3370,'3509106','Caiuá','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3371,'3509205','Cajamar','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3372,'3509254','Cajati','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3373,'3509304','Cajobi','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3374,'3509403','Cajuru','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3375,'3509452','Campina do Monte Alegre','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3376,'3509502','Campinas','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3377,'3509601','Campo Limpo Paulista','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3378,'3509700','Campos do Jordão','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3379,'3509809','Campos Novos Paulista','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3380,'3509908','Cananéia','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3381,'3509957','Canas','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3382,'3510005','Cândido Mota','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3383,'3510104','Cândido Rodrigues','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3384,'3510153','Canitar','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3385,'3510203','Capão Bonito','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3386,'3510302','Capela do Alto','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3387,'3510401','Capivari','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3388,'3510500','Caraguatatuba','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3389,'3510609','Carapicuíba','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3390,'3510708','Cardoso','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3391,'3510807','Casa Branca','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3392,'3510906','Cássia dos Coqueiros','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3393,'3511003','Castilho','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3394,'3511102','Catanduva','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3395,'3511201','Catiguá','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3396,'3511300','Cedral','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3397,'3511409','Cerqueira César','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3398,'3511508','Cerquilho','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3399,'3511607','Cesário Lange','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3400,'3511706','Charqueada','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3401,'3511904','Clementina','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3402,'3512001','Colina','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3403,'3512100','Colômbia','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3404,'3512209','Conchal','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3405,'3512308','Conchas','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3406,'3512407','Cordeirópolis','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3407,'3512506','Coroados','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3408,'3512605','Coronel Macedo','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3409,'3512704','Corumbataí','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3410,'3512803','Cosmópolis','SP','2023-08-23 12:55:42','2023-08-23 12:55:42'),(3411,'3512902','Cosmorama','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3412,'3513009','Cotia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3413,'3513108','Cravinhos','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3414,'3513207','Cristais Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3415,'3513306','Cruzália','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3416,'3513405','Cruzeiro','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3417,'3513504','Cubatão','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3418,'3513603','Cunha','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3419,'3513702','Descalvado','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3420,'3513801','Diadema','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3421,'3513850','Dirce Reis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3422,'3513900','Divinolândia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3423,'3514007','Dobrada','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3424,'3514106','Dois Córregos','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3425,'3514205','Dolcinópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3426,'3514304','Dourado','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3427,'3514403','Dracena','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3428,'3514502','Duartina','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3429,'3514601','Dumont','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3430,'3514700','Echaporã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3431,'3514809','Eldorado','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3432,'3514908','Elias Fausto','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3433,'3514924','Elisiário','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3434,'3514957','Embaúba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3435,'3515004','Embu das Artes','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3436,'3515103','Embu-Guaçu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3437,'3515129','Emilianópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3438,'3515152','Engenheiro Coelho','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3439,'3515186','Espírito Santo do Pinhal','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3440,'3515194','Espírito Santo do Turvo','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3441,'3515202','Estrela D\'Oeste','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3442,'3515301','Estrela do Norte','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3443,'3515350','Euclides da Cunha Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3444,'3515400','Fartura','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3445,'3515509','Fernandópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3446,'3515608','Fernando Prestes','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3447,'3515657','Fernão','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3448,'3515707','Ferraz de Vasconcelos','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3449,'3515806','Flora Rica','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3450,'3515905','Floreal','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3451,'3516002','Flórida Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3452,'3516101','Florínia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3453,'3516200','Franca','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3454,'3516309','Francisco Morato','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3455,'3516408','Franco da Rocha','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3456,'3516507','Gabriel Monteiro','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3457,'3516606','Gália','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3458,'3516705','Garça','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3459,'3516804','Gastão Vidigal','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3460,'3516853','Gavião Peixoto','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3461,'3516903','General Salgado','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3462,'3517000','Getulina','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3463,'3517109','Glicério','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3464,'3517208','Guaiçara','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3465,'3517307','Guaimbê','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3466,'3517406','Guaíra','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3467,'3517505','Guapiaçu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3468,'3517604','Guapiara','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3469,'3517703','Guará','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3470,'3517802','Guaraçaí','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3471,'3517901','Guaraci','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3472,'3518008','Guarani D\'Oeste','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3473,'3518107','Guarantã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3474,'3518206','Guararapes','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3475,'3518305','Guararema','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3476,'3518404','Guaratinguetá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3477,'3518503','Guareí','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3478,'3518602','Guariba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3479,'3518701','Guarujá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3480,'3518800','Guarulhos','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3481,'3518859','Guatapará','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3482,'3518909','Guzolândia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3483,'3519006','Herculândia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3484,'3519055','Holambra','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3485,'3519071','Hortolândia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3486,'3519105','Iacanga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3487,'3519204','Iacri','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3488,'3519253','Iaras','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3489,'3519303','Ibaté','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3490,'3519402','Ibirá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3491,'3519501','Ibirarema','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3492,'3519600','Ibitinga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3493,'3519709','Ibiúna','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3494,'3519808','Icém','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3495,'3519907','Iepê','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3496,'3520004','Igaraçu do Tietê','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3497,'3520103','Igarapava','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3498,'3520202','Igaratá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3499,'3520301','Iguape','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3500,'3520400','Ilhabela','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3501,'3520426','Ilha Comprida','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3502,'3520442','Ilha Solteira','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3503,'3520509','Indaiatuba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3504,'3520608','Indiana','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3505,'3520707','Indiaporã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3506,'3520806','Inúbia Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3507,'3520905','Ipaussu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3508,'3521002','Iperó','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3509,'3521101','Ipeúna','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3510,'3521150','Ipiguá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3511,'3521200','Iporanga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3512,'3521309','Ipuã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3513,'3521408','Iracemápolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3514,'3521507','Irapuã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3515,'3521606','Irapuru','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3516,'3521705','Itaberá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3517,'3521804','Itaí','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3518,'3521903','Itajobi','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3519,'3522000','Itaju','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3520,'3522109','Itanhaém','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3521,'3522158','Itaóca','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3522,'3522208','Itapecerica da Serra','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3523,'3522307','Itapetininga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3524,'3522406','Itapeva','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3525,'3522505','Itapevi','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3526,'3522604','Itapira','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3527,'3522653','Itapirapuã Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3528,'3522703','Itápolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3529,'3522802','Itaporanga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3530,'3522901','Itapuí','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3531,'3523008','Itapura','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3532,'3523107','Itaquaquecetuba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3533,'3523206','Itararé','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3534,'3523305','Itariri','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3535,'3523404','Itatiba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3536,'3523503','Itatinga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3537,'3523602','Itirapina','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3538,'3523701','Itirapuã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3539,'3523800','Itobi','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3540,'3523909','Itu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3541,'3524006','Itupeva','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3542,'3524105','Ituverava','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3543,'3524204','Jaborandi','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3544,'3524303','Jaboticabal','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3545,'3524402','Jacareí','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3546,'3524501','Jaci','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3547,'3524600','Jacupiranga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3548,'3524709','Jaguariúna','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3549,'3524808','Jales','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3550,'3524907','Jambeiro','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3551,'3525003','Jandira','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3552,'3525102','Jardinópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3553,'3525201','Jarinu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3554,'3525300','Jaú','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3555,'3525409','Jeriquara','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3556,'3525508','Joanópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3557,'3525607','João Ramalho','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3558,'3525706','José Bonifácio','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3559,'3525805','Júlio Mesquita','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3560,'3525854','Jumirim','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3561,'3525904','Jundiaí','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3562,'3526001','Junqueirópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3563,'3526100','Juquiá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3564,'3526209','Juquitiba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3565,'3526308','Lagoinha','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3566,'3526407','Laranjal Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3567,'3526506','Lavínia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3568,'3526605','Lavrinhas','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3569,'3526704','Leme','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3570,'3526803','Lençóis Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3571,'3526902','Limeira','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3572,'3527009','Lindóia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3573,'3527108','Lins','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3574,'3527207','Lorena','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3575,'3527256','Lourdes','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3576,'3527306','Louveira','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3577,'3527405','Lucélia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3578,'3527504','Lucianópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3579,'3527603','Luís Antônio','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3580,'3527702','Luiziânia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3581,'3527801','Lupércio','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3582,'3527900','Lutécia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3583,'3528007','Macatuba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3584,'3528106','Macaubal','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3585,'3528205','Macedônia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3586,'3528304','Magda','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3587,'3528403','Mairinque','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3588,'3528502','Mairiporã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3589,'3528601','Manduri','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3590,'3528700','Marabá Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3591,'3528809','Maracaí','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3592,'3528858','Marapoama','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3593,'3528908','Mariápolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3594,'3529005','Marília','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3595,'3529104','Marinópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3596,'3529203','Martinópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3597,'3529302','Matão','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3598,'3529401','Mauá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3599,'3529500','Mendonça','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3600,'3529609','Meridiano','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3601,'3529658','Mesópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3602,'3529708','Miguelópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3603,'3529807','Mineiros do Tietê','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3604,'3529906','Miracatu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3605,'3530003','Mira Estrela','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3606,'3530102','Mirandópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3607,'3530201','Mirante do Paranapanema','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3608,'3530300','Mirassol','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3609,'3530409','Mirassolândia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3610,'3530508','Mococa','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3611,'3530607','Mogi das Cruzes','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3612,'3530706','Mogi Guaçu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3613,'3530805','Moji Mirim','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3614,'3530904','Mombuca','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3615,'3531001','Monções','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3616,'3531100','Mongaguá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3617,'3531209','Monte Alegre do Sul','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3618,'3531308','Monte Alto','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3619,'3531407','Monte Aprazível','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3620,'3531506','Monte Azul Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3621,'3531605','Monte Castelo','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3622,'3531704','Monteiro Lobato','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3623,'3531803','Monte Mor','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3624,'3531902','Morro Agudo','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3625,'3532009','Morungaba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3626,'3532058','Motuca','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3627,'3532108','Murutinga do Sul','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3628,'3532157','Nantes','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3629,'3532207','Narandiba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3630,'3532306','Natividade da Serra','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3631,'3532405','Nazaré Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3632,'3532504','Neves Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3633,'3532603','Nhandeara','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3634,'3532702','Nipoã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3635,'3532801','Nova Aliança','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3636,'3532827','Nova Campina','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3637,'3532843','Nova Canaã Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3638,'3532868','Nova Castilho','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3639,'3532900','Nova Europa','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3640,'3533007','Nova Granada','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3641,'3533106','Nova Guataporanga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3642,'3533205','Nova Independência','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3643,'3533254','Novais','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3644,'3533304','Nova Luzitânia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3645,'3533403','Nova Odessa','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3646,'3533502','Novo Horizonte','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3647,'3533601','Nuporanga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3648,'3533700','Ocauçu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3649,'3533809','Óleo','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3650,'3533908','Olímpia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3651,'3534005','Onda Verde','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3652,'3534104','Oriente','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3653,'3534203','Orindiúva','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3654,'3534302','Orlândia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3655,'3534401','Osasco','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3656,'3534500','Oscar Bressane','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3657,'3534609','Osvaldo Cruz','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3658,'3534708','Ourinhos','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3659,'3534757','Ouroeste','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3660,'3534807','Ouro Verde','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3661,'3534906','Pacaembu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3662,'3535002','Palestina','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3663,'3535101','Palmares Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3664,'3535200','Palmeira D\'Oeste','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3665,'3535309','Palmital','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3666,'3535408','Panorama','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3667,'3535507','Paraguaçu Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3668,'3535606','Paraibuna','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3669,'3535705','Paraíso','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3670,'3535804','Paranapanema','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3671,'3535903','Paranapuã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3672,'3536000','Parapuã','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3673,'3536109','Pardinho','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3674,'3536208','Pariquera-Açu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3675,'3536257','Parisi','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3676,'3536307','Patrocínio Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3677,'3536406','Paulicéia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3678,'3536505','Paulínia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3679,'3536570','Paulistânia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3680,'3536604','Paulo de Faria','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3681,'3536703','Pederneiras','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3682,'3536802','Pedra Bela','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3683,'3536901','Pedranópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3684,'3537008','Pedregulho','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3685,'3537107','Pedreira','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3686,'3537156','Pedrinhas Paulista','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3687,'3537206','Pedro de Toledo','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3688,'3537305','Penápolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3689,'3537404','Pereira Barreto','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3690,'3537503','Pereiras','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3691,'3537602','Peruíbe','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3692,'3537701','Piacatu','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3693,'3537800','Piedade','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3694,'3537909','Pilar do Sul','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3695,'3538006','Pindamonhangaba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3696,'3538105','Pindorama','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3697,'3538204','Pinhalzinho','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3698,'3538303','Piquerobi','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3699,'3538501','Piquete','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3700,'3538600','Piracaia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3701,'3538709','Piracicaba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3702,'3538808','Piraju','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3703,'3538907','Pirajuí','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3704,'3539004','Pirangi','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3705,'3539103','Pirapora do Bom Jesus','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3706,'3539202','Pirapozinho','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3707,'3539301','Pirassununga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3708,'3539400','Piratininga','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3709,'3539509','Pitangueiras','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3710,'3539608','Planalto','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3711,'3539707','Platina','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3712,'3539806','Poá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3713,'3539905','Poloni','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3714,'3540002','Pompéia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3715,'3540101','Pongaí','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3716,'3540200','Pontal','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3717,'3540259','Pontalinda','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3718,'3540309','Pontes Gestal','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3719,'3540408','Populina','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3720,'3540507','Porangaba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3721,'3540606','Porto Feliz','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3722,'3540705','Porto Ferreira','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3723,'3540754','Potim','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3724,'3540804','Potirendaba','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3725,'3540853','Pracinha','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3726,'3540903','Pradópolis','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3727,'3541000','Praia Grande','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3728,'3541059','Pratânia','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3729,'3541109','Presidente Alves','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3730,'3541208','Presidente Bernardes','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3731,'3541307','Presidente Epitácio','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3732,'3541406','Presidente Prudente','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3733,'3541505','Presidente Venceslau','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3734,'3541604','Promissão','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3735,'3541653','Quadra','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3736,'3541703','Quatá','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3737,'3541802','Queiroz','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3738,'3541901','Queluz','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3739,'3542008','Quintana','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3740,'3542107','Rafard','SP','2023-08-23 12:55:43','2023-08-23 12:55:43'),(3741,'3542206','Rancharia','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3742,'3542305','Redenção da Serra','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3743,'3542404','Regente Feijó','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3744,'3542503','Reginópolis','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3745,'3542602','Registro','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3746,'3542701','Restinga','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3747,'3542800','Ribeira','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3748,'3542909','Ribeirão Bonito','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3749,'3543006','Ribeirão Branco','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3750,'3543105','Ribeirão Corrente','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3751,'3543204','Ribeirão do Sul','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3752,'3543238','Ribeirão dos Índios','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3753,'3543253','Ribeirão Grande','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3754,'3543303','Ribeirão Pires','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3755,'3543402','Ribeirão Preto','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3756,'3543501','Riversul','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3757,'3543600','Rifaina','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3758,'3543709','Rincão','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3759,'3543808','Rinópolis','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3760,'3543907','Rio Claro','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3761,'3544004','Rio das Pedras','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3762,'3544103','Rio Grande da Serra','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3763,'3544202','Riolândia','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3764,'3544251','Rosana','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3765,'3544301','Roseira','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3766,'3544400','Rubiácea','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3767,'3544509','Rubinéia','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3768,'3544608','Sabino','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3769,'3544707','Sagres','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3770,'3544806','Sales','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3771,'3544905','Sales Oliveira','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3772,'3545001','Salesópolis','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3773,'3545100','Salmourão','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3774,'3545159','Saltinho','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3775,'3545209','Salto','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3776,'3545308','Salto de Pirapora','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3777,'3545407','Salto Grande','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3778,'3545506','Sandovalina','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3779,'3545605','Santa Adélia','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3780,'3545704','Santa Albertina','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3781,'3545803','Santa Bárbara D\'Oeste','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3782,'3546009','Santa Branca','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3783,'3546108','Santa Clara D\'Oeste','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3784,'3546207','Santa Cruz da Conceição','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3785,'3546256','Santa Cruz da Esperança','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3786,'3546306','Santa Cruz das Palmeiras','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3787,'3546405','Santa Cruz do Rio Pardo','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3788,'3546504','Santa Ernestina','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3789,'3546603','Santa Fé do Sul','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3790,'3546702','Santa Gertrudes','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3791,'3546801','Santa Isabel','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3792,'3546900','Santa Lúcia','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3793,'3547007','Santa Maria da Serra','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3794,'3547106','Santa Mercedes','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3795,'3547205','Santana da Ponte Pensa','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3796,'3547304','Santana de Parnaíba','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3797,'3547403','Santa Rita D\'Oeste','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3798,'3547502','Santa Rita do Passa Quatro','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3799,'3547601','Santa Rosa de Viterbo','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3800,'3547650','Santa Salete','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3801,'3547700','Santo Anastácio','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3802,'3547809','Santo André','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3803,'3547908','Santo Antônio da Alegria','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3804,'3548005','Santo Antônio de Posse','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3805,'3548054','Santo Antônio do Aracanguá','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3806,'3548104','Santo Antônio do Jardim','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3807,'3548203','Santo Antônio do Pinhal','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3808,'3548302','Santo Expedito','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3809,'3548401','Santópolis do Aguapeí','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3810,'3548500','Santos','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3811,'3548609','São Bento do Sapucaí','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3812,'3548708','São Bernardo do Campo','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3813,'3548807','São Caetano do Sul','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3814,'3548906','São Carlos','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3815,'3549003','São Francisco','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3816,'3549102','São João da Boa Vista','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3817,'3549201','São João das Duas Pontes','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3818,'3549250','São João de Iracema','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3819,'3549300','São João do Pau D\'Alho','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3820,'3549409','São Joaquim da Barra','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3821,'3549508','São José da Bela Vista','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3822,'3549607','São José do Barreiro','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3823,'3549706','São José do Rio Pardo','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3824,'3549805','São José do Rio Preto','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3825,'3549904','São José dos Campos','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3826,'3549953','São Lourenço da Serra','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3827,'3550001','São Luís do Paraitinga','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3828,'3550100','São Manuel','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3829,'3550209','São Miguel Arcanjo','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3830,'3550308','São Paulo','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3831,'3550407','São Pedro','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3832,'3550506','São Pedro do Turvo','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3833,'3550605','São Roque','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3834,'3550704','São Sebastião','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3835,'3550803','São Sebastião da Grama','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3836,'3550902','São Simão','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3837,'3551009','São Vicente','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3838,'3551108','Sarapuí','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3839,'3551207','Sarutaiá','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3840,'3551306','Sebastianópolis do Sul','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3841,'3551405','Serra Azul','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3842,'3551504','Serrana','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3843,'3551603','Serra Negra','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3844,'3551702','Sertãozinho','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3845,'3551801','Sete Barras','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3846,'3551900','Severínia','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3847,'3552007','Silveiras','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3848,'3552106','Socorro','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3849,'3552205','Sorocaba','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3850,'3552304','Sud Mennucci','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3851,'3552403','Sumaré','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3852,'3552502','Suzano','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3853,'3552551','Suzanápolis','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3854,'3552601','Tabapuã','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3855,'3552700','Tabatinga','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3856,'3552809','Taboão da Serra','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3857,'3552908','Taciba','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3858,'3553005','Taguaí','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3859,'3553104','Taiaçu','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3860,'3553203','Taiúva','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3861,'3553302','Tambaú','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3862,'3553401','Tanabi','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3863,'3553500','Tapiraí','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3864,'3553609','Tapiratiba','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3865,'3553658','Taquaral','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3866,'3553708','Taquaritinga','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3867,'3553807','Taquarituba','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3868,'3553856','Taquarivaí','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3869,'3553906','Tarabai','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3870,'3553955','Tarumã','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3871,'3554003','Tatuí','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3872,'3554102','Taubaté','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3873,'3554201','Tejupá','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3874,'3554300','Teodoro Sampaio','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3875,'3554409','Terra Roxa','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3876,'3554508','Tietê','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3877,'3554607','Timburi','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3878,'3554656','Torre de Pedra','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3879,'3554706','Torrinha','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3880,'3554755','Trabiju','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3881,'3554805','Tremembé','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3882,'3554904','Três Fronteiras','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3883,'3554953','Tuiuti','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3884,'3555000','Tupã','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3885,'3555109','Tupi Paulista','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3886,'3555208','Turiúba','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3887,'3555307','Turmalina','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3888,'3555356','Ubarana','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3889,'3555406','Ubatuba','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3890,'3555505','Ubirajara','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3891,'3555604','Uchoa','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3892,'3555703','União Paulista','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3893,'3555802','Urânia','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3894,'3555901','Uru','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3895,'3556008','Urupês','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3896,'3556107','Valentim Gentil','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3897,'3556206','Valinhos','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3898,'3556305','Valparaíso','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3899,'3556354','Vargem','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3900,'3556404','Vargem Grande do Sul','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3901,'3556453','Vargem Grande Paulista','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3902,'3556503','Várzea Paulista','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3903,'3556602','Vera Cruz','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3904,'3556701','Vinhedo','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3905,'3556800','Viradouro','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3906,'3556909','Vista Alegre do Alto','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3907,'3556958','Vitória Brasil','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3908,'3557006','Votorantim','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3909,'3557105','Votuporanga','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3910,'3557154','Zacarias','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3911,'3557204','Chavantes','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3912,'3557303','Estiva Gerbi','SP','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3913,'4100103','Abatiá','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3914,'4100202','Adrianópolis','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3915,'4100301','Agudos do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3916,'4100400','Almirante Tamandaré','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3917,'4100459','Altamira do Paraná','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3918,'4100509','Altônia','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3919,'4100608','Alto Paraná','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3920,'4100707','Alto Piquiri','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3921,'4100806','Alvorada do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3922,'4100905','Amaporã','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3923,'4101002','Ampére','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3924,'4101051','Anahy','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3925,'4101101','Andirá','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3926,'4101150','Ângulo','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3927,'4101200','Antonina','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3928,'4101309','Antônio Olinto','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3929,'4101408','Apucarana','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3930,'4101507','Arapongas','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3931,'4101606','Arapoti','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3932,'4101655','Arapuã','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3933,'4101705','Araruna','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3934,'4101804','Araucária','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3935,'4101853','Ariranha do Ivaí','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3936,'4101903','Assaí','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3937,'4102000','Assis Chateaubriand','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3938,'4102109','Astorga','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3939,'4102208','Atalaia','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3940,'4102307','Balsa Nova','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3941,'4102406','Bandeirantes','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3942,'4102505','Barbosa Ferraz','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3943,'4102604','Barracão','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3944,'4102703','Barra do Jacaré','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3945,'4102752','Bela Vista da Caroba','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3946,'4102802','Bela Vista do Paraíso','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3947,'4102901','Bituruna','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3948,'4103008','Boa Esperança','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3949,'4103024','Boa Esperança do Iguaçu','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3950,'4103040','Boa Ventura de São Roque','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3951,'4103057','Boa Vista da Aparecida','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3952,'4103107','Bocaiúva do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3953,'4103156','Bom Jesus do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3954,'4103206','Bom Sucesso','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3955,'4103222','Bom Sucesso do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3956,'4103305','Borrazópolis','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3957,'4103354','Braganey','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3958,'4103370','Brasilândia do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3959,'4103404','Cafeara','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3960,'4103453','Cafelândia','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3961,'4103479','Cafezal do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3962,'4103503','Califórnia','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3963,'4103602','Cambará','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3964,'4103701','Cambé','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3965,'4103800','Cambira','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3966,'4103909','Campina da Lagoa','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3967,'4103958','Campina do Simão','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3968,'4104006','Campina Grande do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3969,'4104055','Campo Bonito','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3970,'4104105','Campo do Tenente','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3971,'4104204','Campo Largo','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3972,'4104253','Campo Magro','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3973,'4104303','Campo Mourão','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3974,'4104402','Cândido de Abreu','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3975,'4104428','Candói','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3976,'4104451','Cantagalo','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3977,'4104501','Capanema','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3978,'4104600','Capitão Leônidas Marques','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3979,'4104659','Carambeí','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3980,'4104709','Carlópolis','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3981,'4104808','Cascavel','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3982,'4104907','Castro','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3983,'4105003','Catanduvas','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3984,'4105102','Centenário do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3985,'4105201','Cerro Azul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3986,'4105300','Céu Azul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3987,'4105409','Chopinzinho','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3988,'4105508','Cianorte','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3989,'4105607','cidades Gaúcha','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3990,'4105706','Clevelândia','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3991,'4105805','Colombo','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3992,'4105904','Colorado','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3993,'4106001','Congonhinhas','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3994,'4106100','Conselheiro Mairinck','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3995,'4106209','Contenda','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3996,'4106308','Corbélia','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3997,'4106407','Cornélio Procópio','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3998,'4106456','Coronel Domingos Soares','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(3999,'4106506','Coronel Vivida','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4000,'4106555','Corumbataí do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4001,'4106571','Cruzeiro do Iguaçu','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4002,'4106605','Cruzeiro do Oeste','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4003,'4106704','Cruzeiro do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4004,'4106803','Cruz Machado','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4005,'4106852','Cruzmaltina','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4006,'4106902','Curitiba','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4007,'4107009','Curiúva','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4008,'4107108','Diamante do Norte','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4009,'4107124','Diamante do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4010,'4107157','Diamante D\'Oeste','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4011,'4107207','Dois Vizinhos','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4012,'4107256','Douradina','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4013,'4107306','Doutor Camargo','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4014,'4107405','Enéas Marques','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4015,'4107504','Engenheiro Beltrão','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4016,'4107520','Esperança Nova','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4017,'4107538','Entre Rios do Oeste','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4018,'4107546','Espigão Alto do Iguaçu','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4019,'4107553','Farol','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4020,'4107603','Faxinal','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4021,'4107652','Fazenda Rio Grande','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4022,'4107702','Fênix','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4023,'4107736','Fernandes Pinheiro','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4024,'4107751','Figueira','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4025,'4107801','Floraí','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4026,'4107850','Flor da Serra do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4027,'4107900','Floresta','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4028,'4108007','Florestópolis','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4029,'4108106','Flórida','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4030,'4108205','Formosa do Oeste','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4031,'4108304','Foz do Iguaçu','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4032,'4108320','Francisco Alves','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4033,'4108403','Francisco Beltrão','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4034,'4108452','Foz do Jordão','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4035,'4108502','General Carneiro','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4036,'4108551','Godoy Moreira','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4037,'4108601','Goioerê','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4038,'4108650','Goioxim','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4039,'4108700','Grandes Rios','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4040,'4108809','Guaíra','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4041,'4108908','Guairaçá','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4042,'4108957','Guamiranga','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4043,'4109005','Guapirama','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4044,'4109104','Guaporema','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4045,'4109203','Guaraci','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4046,'4109302','Guaraniaçu','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4047,'4109401','Guarapuava','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4048,'4109500','Guaraqueçaba','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4049,'4109609','Guaratuba','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4050,'4109658','Honório Serpa','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4051,'4109708','Ibaiti','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4052,'4109757','Ibema','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4053,'4109807','Ibiporã','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4054,'4109906','Icaraíma','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4055,'4110003','Iguaraçu','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4056,'4110052','Iguatu','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4057,'4110078','Imbaú','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4058,'4110102','Imbituva','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4059,'4110201','Inácio Martins','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4060,'4110300','Inajá','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4061,'4110409','Indianópolis','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4062,'4110508','Ipiranga','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4063,'4110607','Iporã','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4064,'4110656','Iracema do Oeste','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4065,'4110706','Irati','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4066,'4110805','Iretama','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4067,'4110904','Itaguajé','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4068,'4110953','Itaipulândia','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4069,'4111001','Itambaracá','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4070,'4111100','Itambé','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4071,'4111209','Itapejara D\'Oeste','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4072,'4111258','Itaperuçu','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4073,'4111308','Itaúna do Sul','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4074,'4111407','Ivaí','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4075,'4111506','Ivaiporã','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4076,'4111555','Ivaté','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4077,'4111605','Ivatuba','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4078,'4111704','Jaboti','PR','2023-08-23 12:55:44','2023-08-23 12:55:44'),(4079,'4111803','Jacarezinho','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4080,'4111902','Jaguapitã','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4081,'4112009','Jaguariaíva','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4082,'4112108','Jandaia do Sul','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4083,'4112207','Janiópolis','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4084,'4112306','Japira','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4085,'4112405','Japurá','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4086,'4112504','Jardim Alegre','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4087,'4112603','Jardim Olinda','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4088,'4112702','Jataizinho','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4089,'4112751','Jesuítas','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4090,'4112801','Joaquim Távora','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4091,'4112900','Jundiaí do Sul','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4092,'4112959','Juranda','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4093,'4113007','Jussara','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4094,'4113106','Kaloré','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4095,'4113205','Lapa','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4096,'4113254','Laranjal','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4097,'4113304','Laranjeiras do Sul','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4098,'4113403','Leópolis','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4099,'4113429','Lidianópolis','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4100,'4113452','Lindoeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4101,'4113502','Loanda','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4102,'4113601','Lobato','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4103,'4113700','Londrina','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4104,'4113734','Luiziana','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4105,'4113759','Lunardelli','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4106,'4113809','Lupionópolis','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4107,'4113908','Mallet','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4108,'4114005','Mamborê','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4109,'4114104','Mandaguaçu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4110,'4114203','Mandaguari','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4111,'4114302','Mandirituba','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4112,'4114351','Manfrinópolis','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4113,'4114401','Mangueirinha','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4114,'4114500','Manoel Ribas','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4115,'4114609','Marechal Cândido Rondon','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4116,'4114708','Maria Helena','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4117,'4114807','Marialva','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4118,'4114906','Marilândia do Sul','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4119,'4115002','Marilena','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4120,'4115101','Mariluz','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4121,'4115200','Maringá','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4122,'4115309','Mariópolis','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4123,'4115358','Maripá','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4124,'4115408','Marmeleiro','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4125,'4115457','Marquinho','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4126,'4115507','Marumbi','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4127,'4115606','Matelândia','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4128,'4115705','Matinhos','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4129,'4115739','Mato Rico','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4130,'4115754','Mauá da Serra','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4131,'4115804','Medianeira','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4132,'4115853','Mercedes','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4133,'4115903','Mirador','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4134,'4116000','Miraselva','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4135,'4116059','Missal','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4136,'4116109','Moreira Sales','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4137,'4116208','Morretes','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4138,'4116307','Munhoz de Melo','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4139,'4116406','Nossa Senhora das Graças','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4140,'4116505','Nova Aliança do Ivaí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4141,'4116604','Nova América da Colina','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4142,'4116703','Nova Aurora','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4143,'4116802','Nova Cantu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4144,'4116901','Nova Esperança','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4145,'4116950','Nova Esperança do Sudoeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4146,'4117008','Nova Fátima','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4147,'4117057','Nova Laranjeiras','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4148,'4117107','Nova Londrina','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4149,'4117206','Nova Olímpia','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4150,'4117214','Nova Santa Bárbara','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4151,'4117222','Nova Santa Rosa','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4152,'4117255','Nova Prata do Iguaçu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4153,'4117271','Nova Tebas','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4154,'4117297','Novo Itacolomi','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4155,'4117305','Ortigueira','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4156,'4117404','Ourizona','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4157,'4117453','Ouro Verde do Oeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4158,'4117503','Paiçandu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4159,'4117602','Palmas','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4160,'4117701','Palmeira','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4161,'4117800','Palmital','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4162,'4117909','Palotina','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4163,'4118006','Paraíso do Norte','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4164,'4118105','Paranacity','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4165,'4118204','Paranaguá','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4166,'4118303','Paranapoema','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4167,'4118402','Paranavaí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4168,'4118451','Pato Bragado','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4169,'4118501','Pato Branco','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4170,'4118600','Paula Freitas','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4171,'4118709','Paulo Frontin','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4172,'4118808','Peabiru','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4173,'4118857','Perobal','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4174,'4118907','Pérola','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4175,'4119004','Pérola D\'Oeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4176,'4119103','Piên','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4177,'4119152','Pinhais','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4178,'4119202','Pinhalão','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4179,'4119251','Pinhal de São Bento','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4180,'4119301','Pinhão','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4181,'4119400','Piraí do Sul','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4182,'4119509','Piraquara','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4183,'4119608','Pitanga','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4184,'4119657','Pitangueiras','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4185,'4119707','Planaltina do Paraná','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4186,'4119806','Planalto','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4187,'4119905','Ponta Grossa','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4188,'4119954','Pontal do Paraná','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4189,'4120002','Porecatu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4190,'4120101','Porto Amazonas','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4191,'4120150','Porto Barreiro','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4192,'4120200','Porto Rico','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4193,'4120309','Porto Vitória','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4194,'4120333','Prado Ferreira','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4195,'4120358','Pranchita','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4196,'4120408','Presidente Castelo Branco','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4197,'4120507','Primeiro de Maio','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4198,'4120606','Prudentópolis','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4199,'4120655','Quarto Centenário','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4200,'4120705','Quatiguá','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4201,'4120804','Quatro Barras','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4202,'4120853','Quatro Pontes','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4203,'4120903','Quedas do Iguaçu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4204,'4121000','Querência do Norte','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4205,'4121109','Quinta do Sol','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4206,'4121208','Quitandinha','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4207,'4121257','Ramilândia','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4208,'4121307','Rancho Alegre','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4209,'4121356','Rancho Alegre D\'Oeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4210,'4121406','Realeza','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4211,'4121505','Rebouças','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4212,'4121604','Renascença','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4213,'4121703','Reserva','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4214,'4121752','Reserva do Iguaçu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4215,'4121802','Ribeirão Claro','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4216,'4121901','Ribeirão do Pinhal','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4217,'4122008','Rio Azul','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4218,'4122107','Rio Bom','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4219,'4122156','Rio Bonito do Iguaçu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4220,'4122172','Rio Branco do Ivaí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4221,'4122206','Rio Branco do Sul','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4222,'4122305','Rio Negro','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4223,'4122404','Rolândia','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4224,'4122503','Roncador','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4225,'4122602','Rondon','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4226,'4122651','Rosário do Ivaí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4227,'4122701','Sabáudia','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4228,'4122800','Salgado Filho','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4229,'4122909','Salto do Itararé','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4230,'4123006','Salto do Lontra','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4231,'4123105','Santa Amélia','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4232,'4123204','Santa Cecília do Pavão','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4233,'4123303','Santa Cruz de Monte Castelo','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4234,'4123402','Santa Fé','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4235,'4123501','Santa Helena','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4236,'4123600','Santa Inês','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4237,'4123709','Santa Isabel do Ivaí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4238,'4123808','Santa Izabel do Oeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4239,'4123824','Santa Lúcia','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4240,'4123857','Santa Maria do Oeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4241,'4123907','Santa Mariana','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4242,'4123956','Santa Mônica','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4243,'4124004','Santana do Itararé','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4244,'4124020','Santa Tereza do Oeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4245,'4124053','Santa Terezinha de Itaipu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4246,'4124103','Santo Antônio da Platina','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4247,'4124202','Santo Antônio do Caiuá','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4248,'4124301','Santo Antônio do Paraíso','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4249,'4124400','Santo Antônio do Sudoeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4250,'4124509','Santo Inácio','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4251,'4124608','São Carlos do Ivaí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4252,'4124707','São Jerônimo da Serra','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4253,'4124806','São João','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4254,'4124905','São João do Caiuá','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4255,'4125001','São João do Ivaí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4256,'4125100','São João do Triunfo','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4257,'4125209','São Jorge D\'Oeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4258,'4125308','São Jorge do Ivaí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4259,'4125357','São Jorge do Patrocínio','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4260,'4125407','São José da Boa Vista','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4261,'4125456','São José das Palmeiras','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4262,'4125506','São José dos Pinhais','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4263,'4125555','São Manoel do Paraná','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4264,'4125605','São Mateus do Sul','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4265,'4125704','São Miguel do Iguaçu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4266,'4125753','São Pedro do Iguaçu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4267,'4125803','São Pedro do Ivaí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4268,'4125902','São Pedro do Paraná','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4269,'4126009','São Sebastião da Amoreira','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4270,'4126108','São Tomé','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4271,'4126207','Sapopema','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4272,'4126256','Sarandi','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4273,'4126272','Saudade do Iguaçu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4274,'4126306','Sengés','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4275,'4126355','Serranópolis do Iguaçu','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4276,'4126405','Sertaneja','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4277,'4126504','Sertanópolis','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4278,'4126603','Siqueira Campos','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4279,'4126652','Sulina','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4280,'4126678','Tamarana','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4281,'4126702','Tamboara','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4282,'4126801','Tapejara','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4283,'4126900','Tapira','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4284,'4127007','Teixeira Soares','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4285,'4127106','Telêmaco Borba','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4286,'4127205','Terra Boa','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4287,'4127304','Terra Rica','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4288,'4127403','Terra Roxa','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4289,'4127502','Tibagi','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4290,'4127601','Tijucas do Sul','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4291,'4127700','Toledo','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4292,'4127809','Tomazina','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4293,'4127858','Três Barras do Paraná','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4294,'4127882','Tunas do Paraná','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4295,'4127908','Tuneiras do Oeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4296,'4127957','Tupãssi','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4297,'4127965','Turvo','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4298,'4128005','Ubiratã','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4299,'4128104','Umuarama','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4300,'4128203','União da Vitória','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4301,'4128302','Uniflor','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4302,'4128401','Uraí','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4303,'4128500','Wenceslau Braz','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4304,'4128534','Ventania','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4305,'4128559','Vera Cruz do Oeste','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4306,'4128609','Verê','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4307,'4128625','Alto Paraíso','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4308,'4128633','Doutor Ulysses','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4309,'4128658','Virmond','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4310,'4128708','Vitorino','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4311,'4128807','Xambrê','PR','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4312,'4200051','Abdon Batista','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4313,'4200101','Abelardo Luz','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4314,'4200200','Agrolândia','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4315,'4200309','Agronômica','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4316,'4200408','Água Doce','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4317,'4200507','Águas de Chapecó','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4318,'4200556','Águas Frias','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4319,'4200606','Águas Mornas','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4320,'4200705','Alfredo Wagner','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4321,'4200754','Alto Bela Vista','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4322,'4200804','Anchieta','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4323,'4200903','Angelina','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4324,'4201000','Anita Garibaldi','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4325,'4201109','Anitápolis','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4326,'4201208','Antônio Carlos','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4327,'4201257','Apiúna','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4328,'4201273','Arabutã','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4329,'4201307','Araquari','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4330,'4201406','Araranguá','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4331,'4201505','Armazém','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4332,'4201604','Arroio Trinta','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4333,'4201653','Arvoredo','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4334,'4201703','Ascurra','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4335,'4201802','Atalanta','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4336,'4201901','Aurora','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4337,'4201950','Balneário Arroio do Silva','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4338,'4202008','Balneário Camboriú','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4339,'4202057','Balneário Barra do Sul','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4340,'4202073','Balneário Gaivota','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4341,'4202081','Bandeirante','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4342,'4202099','Barra Bonita','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4343,'4202107','Barra Velha','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4344,'4202131','Bela Vista do Toldo','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4345,'4202156','Belmonte','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4346,'4202206','Benedito Novo','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4347,'4202305','Biguaçu','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4348,'4202404','Blumenau','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4349,'4202438','Bocaina do Sul','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4350,'4202453','Bombinhas','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4351,'4202503','Bom Jardim da Serra','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4352,'4202537','Bom Jesus','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4353,'4202578','Bom Jesus do Oeste','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4354,'4202602','Bom Retiro','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4355,'4202701','Botuverá','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4356,'4202800','Braço do Norte','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4357,'4202859','Braço do Trombudo','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4358,'4202875','Brunópolis','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4359,'4202909','Brusque','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4360,'4203006','Caçador','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4361,'4203105','Caibi','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4362,'4203154','Calmon','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4363,'4203204','Camboriú','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4364,'4203253','Capão Alto','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4365,'4203303','Campo Alegre','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4366,'4203402','Campo Belo do Sul','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4367,'4203501','Campo Erê','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4368,'4203600','Campos Novos','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4369,'4203709','Canelinha','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4370,'4203808','Canoinhas','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4371,'4203907','Capinzal','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4372,'4203956','Capivari de Baixo','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4373,'4204004','Catanduvas','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4374,'4204103','Caxambu do Sul','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4375,'4204152','Celso Ramos','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4376,'4204178','Cerro Negro','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4377,'4204194','Chapadão do Lageado','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4378,'4204202','Chapecó','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4379,'4204251','Cocal do Sul','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4380,'4204301','Concórdia','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4381,'4204350','Cordilheira Alta','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4382,'4204400','Coronel Freitas','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4383,'4204459','Coronel Martins','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4384,'4204509','Corupá','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4385,'4204558','Correia Pinto','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4386,'4204608','Criciúma','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4387,'4204707','Cunha Porã','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4388,'4204756','Cunhataí','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4389,'4204806','Curitibanos','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4390,'4204905','Descanso','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4391,'4205001','Dionísio Cerqueira','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4392,'4205100','Dona Emma','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4393,'4205159','Doutor Pedrinho','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4394,'4205175','Entre Rios','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4395,'4205191','Ermo','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4396,'4205209','Erval Velho','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4397,'4205308','Faxinal dos Guedes','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4398,'4205357','Flor do Sertão','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4399,'4205407','Florianópolis','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4400,'4205431','Formosa do Sul','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4401,'4205456','Forquilhinha','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4402,'4205506','Fraiburgo','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4403,'4205555','Frei Rogério','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4404,'4205605','Galvão','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4405,'4205704','Garopaba','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4406,'4205803','Garuva','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4407,'4205902','Gaspar','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4408,'4206009','Governador Celso Ramos','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4409,'4206108','Grão Pará','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4410,'4206207','Gravatal','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4411,'4206306','Guabiruba','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4412,'4206405','Guaraciaba','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4413,'4206504','Guaramirim','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4414,'4206603','Guarujá do Sul','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4415,'4206652','Guatambú','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4416,'4206702','Herval D\'Oeste','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4417,'4206751','Ibiam','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4418,'4206801','Ibicaré','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4419,'4206900','Ibirama','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4420,'4207007','Içara','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4421,'4207106','Ilhota','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4422,'4207205','Imaruí','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4423,'4207304','Imbituba','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4424,'4207403','Imbuia','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4425,'4207502','Indaial','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4426,'4207577','Iomerê','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4427,'4207601','Ipira','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4428,'4207650','Iporã do Oeste','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4429,'4207684','Ipuaçu','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4430,'4207700','Ipumirim','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4431,'4207759','Iraceminha','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4432,'4207809','Irani','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4433,'4207858','Irati','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4434,'4207908','Irineópolis','SC','2023-08-23 12:55:45','2023-08-23 12:55:45'),(4435,'4208005','Itá','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4436,'4208104','Itaiópolis','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4437,'4208203','Itajaí','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4438,'4208302','Itapema','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4439,'4208401','Itapiranga','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4440,'4208450','Itapoá','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4441,'4208500','Ituporanga','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4442,'4208609','Jaborá','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4443,'4208708','Jacinto Machado','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4444,'4208807','Jaguaruna','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4445,'4208906','Jaraguá do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4446,'4208955','Jardinópolis','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4447,'4209003','Joaçaba','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4448,'4209102','Joinville','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4449,'4209151','José Boiteux','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4450,'4209177','Jupiá','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4451,'4209201','Lacerdópolis','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4452,'4209300','Lages','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4453,'4209409','Laguna','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4454,'4209458','Lajeado Grande','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4455,'4209508','Laurentino','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4456,'4209607','Lauro Muller','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4457,'4209706','Lebon Régis','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4458,'4209805','Leoberto Leal','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4459,'4209854','Lindóia do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4460,'4209904','Lontras','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4461,'4210001','Luiz Alves','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4462,'4210035','Luzerna','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4463,'4210050','Macieira','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4464,'4210100','Mafra','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4465,'4210209','Major Gercino','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4466,'4210308','Major Vieira','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4467,'4210407','Maracajá','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4468,'4210506','Maravilha','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4469,'4210555','Marema','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4470,'4210605','Massaranduba','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4471,'4210704','Matos Costa','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4472,'4210803','Meleiro','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4473,'4210852','Mirim Doce','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4474,'4210902','Modelo','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4475,'4211009','Mondaí','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4476,'4211058','Monte Carlo','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4477,'4211108','Monte Castelo','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4478,'4211207','Morro da Fumaça','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4479,'4211256','Morro Grande','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4480,'4211306','Navegantes','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4481,'4211405','Nova Erechim','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4482,'4211454','Nova Itaberaba','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4483,'4211504','Nova Trento','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4484,'4211603','Nova Veneza','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4485,'4211652','Novo Horizonte','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4486,'4211702','Orleans','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4487,'4211751','Otacílio Costa','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4488,'4211801','Ouro','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4489,'4211850','Ouro Verde','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4490,'4211876','Paial','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4491,'4211892','Painel','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4492,'4211900','Palhoça','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4493,'4212007','Palma Sola','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4494,'4212056','Palmeira','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4495,'4212106','Palmitos','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4496,'4212205','Papanduva','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4497,'4212239','Paraíso','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4498,'4212254','Passo de Torres','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4499,'4212270','Passos Maia','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4500,'4212304','Paulo Lopes','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4501,'4212403','Pedras Grandes','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4502,'4212502','Penha','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4503,'4212601','Peritiba','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4504,'4212650','Pescaria Brava','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4505,'4212700','Petrolândia','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4506,'4212809','Balneário Piçarras','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4507,'4212908','Pinhalzinho','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4508,'4213005','Pinheiro Preto','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4509,'4213104','Piratuba','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4510,'4213153','Planalto Alegre','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4511,'4213203','Pomerode','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4512,'4213302','Ponte Alta','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4513,'4213351','Ponte Alta do Norte','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4514,'4213401','Ponte Serrada','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4515,'4213500','Porto Belo','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4516,'4213609','Porto União','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4517,'4213708','Pouso Redondo','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4518,'4213807','Praia Grande','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4519,'4213906','Presidente Castello Branco','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4520,'4214003','Presidente Getúlio','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4521,'4214102','Presidente Nereu','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4522,'4214151','Princesa','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4523,'4214201','Quilombo','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4524,'4214300','Rancho Queimado','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4525,'4214409','Rio das Antas','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4526,'4214508','Rio do Campo','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4527,'4214607','Rio do Oeste','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4528,'4214706','Rio dos Cedros','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4529,'4214805','Rio do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4530,'4214904','Rio Fortuna','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4531,'4215000','Rio Negrinho','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4532,'4215059','Rio Rufino','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4533,'4215075','Riqueza','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4534,'4215109','Rodeio','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4535,'4215208','Romelândia','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4536,'4215307','Salete','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4537,'4215356','Saltinho','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4538,'4215406','Salto Veloso','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4539,'4215455','Sangão','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4540,'4215505','Santa Cecília','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4541,'4215554','Santa Helena','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4542,'4215604','Santa Rosa de Lima','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4543,'4215653','Santa Rosa do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4544,'4215679','Santa Terezinha','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4545,'4215687','Santa Terezinha do Progresso','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4546,'4215695','Santiago do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4547,'4215703','Santo Amaro da Imperatriz','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4548,'4215752','São Bernardino','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4549,'4215802','São Bento do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4550,'4215901','São Bonifácio','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4551,'4216008','São Carlos','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4552,'4216057','São Cristovão do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4553,'4216107','São Domingos','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4554,'4216206','São Francisco do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4555,'4216255','São João do Oeste','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4556,'4216305','São João Batista','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4557,'4216354','São João do Itaperiú','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4558,'4216404','São João do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4559,'4216503','São Joaquim','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4560,'4216602','São José','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4561,'4216701','São José do Cedro','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4562,'4216800','São José do Cerrito','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4563,'4216909','São Lourenço do Oeste','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4564,'4217006','São Ludgero','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4565,'4217105','São Martinho','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4566,'4217154','São Miguel da Boa Vista','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4567,'4217204','São Miguel do Oeste','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4568,'4217253','São Pedro de Alcântara','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4569,'4217303','Saudades','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4570,'4217402','Schroeder','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4571,'4217501','Seara','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4572,'4217550','Serra Alta','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4573,'4217600','Siderópolis','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4574,'4217709','Sombrio','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4575,'4217758','Sul Brasil','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4576,'4217808','Taió','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4577,'4217907','Tangará','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4578,'4217956','Tigrinhos','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4579,'4218004','Tijucas','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4580,'4218103','Timbé do Sul','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4581,'4218202','Timbó','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4582,'4218251','Timbó Grande','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4583,'4218301','Três Barras','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4584,'4218350','Treviso','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4585,'4218400','Treze de Maio','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4586,'4218509','Treze Tílias','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4587,'4218608','Trombudo Central','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4588,'4218707','Tubarão','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4589,'4218756','Tunápolis','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4590,'4218806','Turvo','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4591,'4218855','União do Oeste','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4592,'4218905','Urubici','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4593,'4218954','Urupema','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4594,'4219002','Urussanga','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4595,'4219101','Vargeão','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4596,'4219150','Vargem','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4597,'4219176','Vargem Bonita','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4598,'4219200','Vidal Ramos','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4599,'4219309','Videira','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4600,'4219358','Vitor Meireles','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4601,'4219408','Witmarsum','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4602,'4219507','Xanxerê','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4603,'4219606','Xavantina','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4604,'4219705','Xaxim','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4605,'4219853','Zortéa','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4606,'4220000','Balneário Rincão','SC','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4607,'4300034','Aceguá','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4608,'4300059','Água Santa','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4609,'4300109','Agudo','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4610,'4300208','Ajuricaba','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4611,'4300307','Alecrim','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4612,'4300406','Alegrete','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4613,'4300455','Alegria','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4614,'4300471','Almirante Tamandaré do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4615,'4300505','Alpestre','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4616,'4300554','Alto Alegre','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4617,'4300570','Alto Feliz','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4618,'4300604','Alvorada','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4619,'4300638','Amaral Ferrador','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4620,'4300646','Ametista do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4621,'4300661','André da Rocha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4622,'4300703','Anta Gorda','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4623,'4300802','Antônio Prado','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4624,'4300851','Arambaré','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4625,'4300877','Araricá','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4626,'4300901','Aratiba','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4627,'4301008','Arroio do Meio','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4628,'4301057','Arroio do Sal','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4629,'4301073','Arroio do Padre','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4630,'4301107','Arroio dos Ratos','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4631,'4301206','Arroio do Tigre','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4632,'4301305','Arroio Grande','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4633,'4301404','Arvorezinha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4634,'4301503','Augusto Pestana','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4635,'4301552','Áurea','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4636,'4301602','Bagé','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4637,'4301636','Balneário Pinhal','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4638,'4301651','Barão','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4639,'4301701','Barão de Cotegipe','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4640,'4301750','Barão do Triunfo','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4641,'4301800','Barracão','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4642,'4301859','Barra do Guarita','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4643,'4301875','Barra do Quaraí','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4644,'4301909','Barra do Ribeiro','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4645,'4301925','Barra do Rio Azul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4646,'4301958','Barra Funda','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4647,'4302006','Barros Cassal','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4648,'4302055','Benjamin Constant do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4649,'4302105','Bento Gonçalves','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4650,'4302154','Boa Vista das Missões','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4651,'4302204','Boa Vista do Buricá','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4652,'4302220','Boa Vista do Cadeado','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4653,'4302238','Boa Vista do Incra','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4654,'4302253','Boa Vista do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4655,'4302303','Bom Jesus','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4656,'4302352','Bom Princípio','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4657,'4302378','Bom Progresso','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4658,'4302402','Bom Retiro do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4659,'4302451','Boqueirão do Leão','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4660,'4302501','Bossoroca','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4661,'4302584','Bozano','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4662,'4302600','Braga','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4663,'4302659','Brochier','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4664,'4302709','Butiá','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4665,'4302808','Caçapava do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4666,'4302907','Cacequi','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4667,'4303004','Cachoeira do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4668,'4303103','Cachoeirinha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4669,'4303202','Cacique Doble','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4670,'4303301','Caibaté','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4671,'4303400','Caiçara','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4672,'4303509','Camaquã','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4673,'4303558','Camargo','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4674,'4303608','Cambará do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4675,'4303673','Campestre da Serra','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4676,'4303707','Campina das Missões','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4677,'4303806','Campinas do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4678,'4303905','Campo Bom','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4679,'4304002','Campo Novo','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4680,'4304101','Campos Borges','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4681,'4304200','Candelária','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4682,'4304309','Cândido Godói','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4683,'4304358','Candiota','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4684,'4304408','Canela','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4685,'4304507','Canguçu','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4686,'4304606','Canoas','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4687,'4304614','Canudos do Vale','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4688,'4304622','Capão Bonito do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4689,'4304630','Capão da Canoa','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4690,'4304655','Capão do Cipó','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4691,'4304663','Capão do Leão','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4692,'4304671','Capivari do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4693,'4304689','Capela de Santana','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4694,'4304697','Capitão','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4695,'4304705','Carazinho','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4696,'4304713','Caraá','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4697,'4304804','Carlos Barbosa','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4698,'4304853','Carlos Gomes','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4699,'4304903','Casca','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4700,'4304952','Caseiros','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4701,'4305009','Catuípe','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4702,'4305108','Caxias do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4703,'4305116','Centenário','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4704,'4305124','Cerrito','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4705,'4305132','Cerro Branco','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4706,'4305157','Cerro Grande','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4707,'4305173','Cerro Grande do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4708,'4305207','Cerro Largo','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4709,'4305306','Chapada','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4710,'4305355','Charqueadas','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4711,'4305371','Charrua','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4712,'4305405','Chiapetta','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4713,'4305439','Chuí','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4714,'4305447','Chuvisca','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4715,'4305454','Cidreira','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4716,'4305504','Ciríaco','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4717,'4305587','Colinas','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4718,'4305603','Colorado','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4719,'4305702','Condor','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4720,'4305801','Constantina','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4721,'4305835','Coqueiro Baixo','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4722,'4305850','Coqueiros do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4723,'4305871','Coronel Barros','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4724,'4305900','Coronel Bicaco','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4725,'4305934','Coronel Pilar','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4726,'4305959','Cotiporã','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4727,'4305975','Coxilha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4728,'4306007','Crissiumal','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4729,'4306056','Cristal','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4730,'4306072','Cristal do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4731,'4306106','Cruz Alta','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4732,'4306130','Cruzaltense','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4733,'4306205','Cruzeiro do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4734,'4306304','David Canabarro','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4735,'4306320','Derrubadas','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4736,'4306353','Dezesseis de Novembro','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4737,'4306379','Dilermando de Aguiar','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4738,'4306403','Dois Irmãos','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4739,'4306429','Dois Irmãos das Missões','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4740,'4306452','Dois Lajeados','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4741,'4306502','Dom Feliciano','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4742,'4306551','Dom Pedro de Alcântara','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4743,'4306601','Dom Pedrito','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4744,'4306700','Dona Francisca','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4745,'4306734','Doutor Maurício Cardoso','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4746,'4306759','Doutor Ricardo','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4747,'4306767','Eldorado do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4748,'4306809','Encantado','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4749,'4306908','Encruzilhada do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4750,'4306924','Engenho Velho','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4751,'4306932','Entre-Ijuís','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4752,'4306957','Entre Rios do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4753,'4306973','Erebango','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4754,'4307005','Erechim','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4755,'4307054','Ernestina','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4756,'4307104','Herval','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4757,'4307203','Erval Grande','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4758,'4307302','Erval Seco','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4759,'4307401','Esmeralda','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4760,'4307450','Esperança do Sul','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4761,'4307500','Espumoso','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4762,'4307559','Estação','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4763,'4307609','Estância Velha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4764,'4307708','Esteio','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4765,'4307807','Estrela','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4766,'4307815','Estrela Velha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4767,'4307831','Eugênio de Castro','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4768,'4307864','Fagundes Varela','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4769,'4307906','Farroupilha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4770,'4308003','Faxinal do Soturno','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4771,'4308052','Faxinalzinho','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4772,'4308078','Fazenda Vilanova','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4773,'4308102','Feliz','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4774,'4308201','Flores da Cunha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4775,'4308250','Floriano Peixoto','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4776,'4308300','Fontoura Xavier','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4777,'4308409','Formigueiro','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4778,'4308433','Forquetinha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4779,'4308458','Fortaleza dos Valos','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4780,'4308508','Frederico Westphalen','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4781,'4308607','Garibaldi','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4782,'4308656','Garruchos','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4783,'4308706','Gaurama','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4784,'4308805','General Câmara','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4785,'4308854','Gentil','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4786,'4308904','Getúlio Vargas','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4787,'4309001','Giruá','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4788,'4309050','Glorinha','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4789,'4309100','Gramado','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4790,'4309126','Gramado dos Loureiros','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4791,'4309159','Gramado Xavier','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4792,'4309209','Gravataí','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4793,'4309258','Guabiju','RS','2023-08-23 12:55:46','2023-08-23 12:55:46'),(4794,'4309308','Guaíba','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4795,'4309407','Guaporé','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4796,'4309506','Guarani das Missões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4797,'4309555','Harmonia','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4798,'4309571','Herveiras','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4799,'4309605','Horizontina','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4800,'4309654','Hulha Negra','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4801,'4309704','Humaitá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4802,'4309753','Ibarama','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4803,'4309803','Ibiaçá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4804,'4309902','Ibiraiaras','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4805,'4309951','Ibirapuitã','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4806,'4310009','Ibirubá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4807,'4310108','Igrejinha','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4808,'4310207','Ijuí','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4809,'4310306','Ilópolis','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4810,'4310330','Imbé','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4811,'4310363','Imigrante','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4812,'4310405','Independência','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4813,'4310413','Inhacorá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4814,'4310439','Ipê','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4815,'4310462','Ipiranga do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4816,'4310504','Iraí','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4817,'4310538','Itaara','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4818,'4310553','Itacurubi','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4819,'4310579','Itapuca','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4820,'4310603','Itaqui','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4821,'4310652','Itati','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4822,'4310702','Itatiba do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4823,'4310751','Ivorá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4824,'4310801','Ivoti','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4825,'4310850','Jaboticaba','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4826,'4310876','Jacuizinho','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4827,'4310900','Jacutinga','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4828,'4311007','Jaguarão','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4829,'4311106','Jaguari','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4830,'4311122','Jaquirana','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4831,'4311130','Jari','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4832,'4311155','Jóia','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4833,'4311205','Júlio de Castilhos','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4834,'4311239','Lagoa Bonita do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4835,'4311254','Lagoão','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4836,'4311270','Lagoa dos Três Cantos','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4837,'4311304','Lagoa Vermelha','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4838,'4311403','Lajeado','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4839,'4311429','Lajeado do Bugre','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4840,'4311502','Lavras do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4841,'4311601','Liberato Salzano','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4842,'4311627','Lindolfo Collor','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4843,'4311643','Linha Nova','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4844,'4311700','Machadinho','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4845,'4311718','Maçambará','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4846,'4311734','Mampituba','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4847,'4311759','Manoel Viana','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4848,'4311775','Maquiné','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4849,'4311791','Maratá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4850,'4311809','Marau','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4851,'4311908','Marcelino Ramos','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4852,'4311981','Mariana Pimentel','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4853,'4312005','Mariano Moro','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4854,'4312054','Marques de Souza','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4855,'4312104','Mata','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4856,'4312138','Mato Castelhano','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4857,'4312153','Mato Leitão','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4858,'4312179','Mato Queimado','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4859,'4312203','Maximiliano de Almeida','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4860,'4312252','Minas do Leão','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4861,'4312302','Miraguaí','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4862,'4312351','Montauri','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4863,'4312377','Monte Alegre dos Campos','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4864,'4312385','Monte Belo do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4865,'4312401','Montenegro','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4866,'4312427','Mormaço','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4867,'4312443','Morrinhos do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4868,'4312450','Morro Redondo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4869,'4312476','Morro Reuter','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4870,'4312500','Mostardas','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4871,'4312609','Muçum','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4872,'4312617','Muitos Capões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4873,'4312625','Muliterno','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4874,'4312658','Não-Me-Toque','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4875,'4312674','Nicolau Vergueiro','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4876,'4312708','Nonoai','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4877,'4312757','Nova Alvorada','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4878,'4312807','Nova Araçá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4879,'4312906','Nova Bassano','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4880,'4312955','Nova Boa Vista','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4881,'4313003','Nova Bréscia','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4882,'4313011','Nova Candelária','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4883,'4313037','Nova Esperança do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4884,'4313060','Nova Hartz','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4885,'4313086','Nova Pádua','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4886,'4313102','Nova Palma','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4887,'4313201','Nova Petrópolis','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4888,'4313300','Nova Prata','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4889,'4313334','Nova Ramada','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4890,'4313359','Nova Roma do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4891,'4313375','Nova Santa Rita','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4892,'4313391','Novo Cabrais','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4893,'4313409','Novo Hamburgo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4894,'4313425','Novo Machado','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4895,'4313441','Novo Tiradentes','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4896,'4313466','Novo Xingu','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4897,'4313490','Novo Barreiro','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4898,'4313508','Osório','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4899,'4313607','Paim Filho','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4900,'4313656','Palmares do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4901,'4313706','Palmeira das Missões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4902,'4313805','Palmitinho','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4903,'4313904','Panambi','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4904,'4313953','Pantano Grande','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4905,'4314001','Paraí','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4906,'4314027','Paraíso do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4907,'4314035','Pareci Novo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4908,'4314050','Parobé','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4909,'4314068','Passa Sete','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4910,'4314076','Passo do Sobrado','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4911,'4314100','Passo Fundo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4912,'4314134','Paulo Bento','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4913,'4314159','Paverama','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4914,'4314175','Pedras Altas','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4915,'4314209','Pedro Osório','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4916,'4314308','Pejuçara','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4917,'4314407','Pelotas','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4918,'4314423','Picada Café','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4919,'4314456','Pinhal','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4920,'4314464','Pinhal da Serra','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4921,'4314472','Pinhal Grande','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4922,'4314498','Pinheirinho do Vale','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4923,'4314506','Pinheiro Machado','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4924,'4314548','Pinto Bandeira','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4925,'4314555','Pirapó','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4926,'4314605','Piratini','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4927,'4314704','Planalto','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4928,'4314753','Poço das Antas','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4929,'4314779','Pontão','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4930,'4314787','Ponte Preta','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4931,'4314803','Portão','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4932,'4314902','Porto Alegre','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4933,'4315008','Porto Lucena','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4934,'4315057','Porto Mauá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4935,'4315073','Porto Vera Cruz','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4936,'4315107','Porto Xavier','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4937,'4315131','Pouso Novo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4938,'4315149','Presidente Lucena','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4939,'4315156','Progresso','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4940,'4315172','Protásio Alves','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4941,'4315206','Putinga','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4942,'4315305','Quaraí','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4943,'4315313','Quatro Irmãos','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4944,'4315321','Quevedos','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4945,'4315354','Quinze de Novembro','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4946,'4315404','Redentora','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4947,'4315453','Relvado','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4948,'4315503','Restinga Seca','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4949,'4315552','Rio dos Índios','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4950,'4315602','Rio Grande','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4951,'4315701','Rio Pardo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4952,'4315750','Riozinho','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4953,'4315800','Roca Sales','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4954,'4315909','Rodeio Bonito','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4955,'4315958','Rolador','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4956,'4316006','Rolante','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4957,'4316105','Ronda Alta','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4958,'4316204','Rondinha','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4959,'4316303','Roque Gonzales','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4960,'4316402','Rosário do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4961,'4316428','Sagrada Família','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4962,'4316436','Saldanha Marinho','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4963,'4316451','Salto do Jacuí','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4964,'4316477','Salvador das Missões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4965,'4316501','Salvador do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4966,'4316600','Sananduva','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4967,'4316709','Santa Bárbara do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4968,'4316733','Santa Cecília do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4969,'4316758','Santa Clara do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4970,'4316808','Santa Cruz do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4971,'4316907','Santa Maria','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4972,'4316956','Santa Maria do Herval','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4973,'4316972','Santa Margarida do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4974,'4317004','Santana da Boa Vista','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4975,'4317103','Sant\'Ana do Livramento','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4976,'4317202','Santa Rosa','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4977,'4317251','Santa Tereza','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4978,'4317301','Santa Vitória do Palmar','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4979,'4317400','Santiago','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4980,'4317509','Santo Ângelo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4981,'4317558','Santo Antônio do Palma','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4982,'4317608','Santo Antônio da Patrulha','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4983,'4317707','Santo Antônio das Missões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4984,'4317756','Santo Antônio do Planalto','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4985,'4317806','Santo Augusto','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4986,'4317905','Santo Cristo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4987,'4317954','Santo Expedito do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4988,'4318002','São Borja','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4989,'4318051','São Domingos do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4990,'4318101','São Francisco de Assis','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4991,'4318200','São Francisco de Paula','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4992,'4318309','São Gabriel','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4993,'4318408','São Jerônimo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4994,'4318424','São João da Urtiga','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4995,'4318432','São João do Polêsine','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4996,'4318440','São Jorge','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4997,'4318457','São José das Missões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4998,'4318465','São José do Herval','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(4999,'4318481','São José do Hortêncio','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5000,'4318499','São José do Inhacorá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5001,'4318507','São José do Norte','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5002,'4318606','São José do Ouro','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5003,'4318614','São José do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5004,'4318622','São José dos Ausentes','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5005,'4318705','São Leopoldo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5006,'4318804','São Lourenço do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5007,'4318903','São Luiz Gonzaga','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5008,'4319000','São Marcos','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5009,'4319109','São Martinho','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5010,'4319125','São Martinho da Serra','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5011,'4319158','São Miguel das Missões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5012,'4319208','São Nicolau','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5013,'4319307','São Paulo das Missões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5014,'4319356','São Pedro da Serra','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5015,'4319364','São Pedro das Missões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5016,'4319372','São Pedro do Butiá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5017,'4319406','São Pedro do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5018,'4319505','São Sebastião do Caí','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5019,'4319604','São Sepé','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5020,'4319703','São Valentim','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5021,'4319711','São Valentim do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5022,'4319737','São Valério do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5023,'4319752','São Vendelino','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5024,'4319802','São Vicente do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5025,'4319901','Sapiranga','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5026,'4320008','Sapucaia do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5027,'4320107','Sarandi','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5028,'4320206','Seberi','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5029,'4320230','Sede Nova','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5030,'4320263','Segredo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5031,'4320305','Selbach','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5032,'4320321','Senador Salgado Filho','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5033,'4320354','Sentinela do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5034,'4320404','Serafina Corrêa','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5035,'4320453','Sério','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5036,'4320503','Sertão','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5037,'4320552','Sertão Santana','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5038,'4320578','Sete de Setembro','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5039,'4320602','Severiano de Almeida','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5040,'4320651','Silveira Martins','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5041,'4320677','Sinimbu','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5042,'4320701','Sobradinho','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5043,'4320800','Soledade','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5044,'4320859','Tabaí','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5045,'4320909','Tapejara','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5046,'4321006','Tapera','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5047,'4321105','Tapes','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5048,'4321204','Taquara','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5049,'4321303','Taquari','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5050,'4321329','Taquaruçu do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5051,'4321352','Tavares','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5052,'4321402','Tenente Portela','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5053,'4321436','Terra de Areia','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5054,'4321451','Teutônia','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5055,'4321469','Tio Hugo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5056,'4321477','Tiradentes do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5057,'4321493','Toropi','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5058,'4321501','Torres','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5059,'4321600','Tramandaí','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5060,'4321626','Travesseiro','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5061,'4321634','Três Arroios','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5062,'4321667','Três Cachoeiras','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5063,'4321709','Três Coroas','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5064,'4321808','Três de Maio','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5065,'4321832','Três Forquilhas','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5066,'4321857','Três Palmeiras','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5067,'4321907','Três Passos','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5068,'4321956','Trindade do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5069,'4322004','Triunfo','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5070,'4322103','Tucunduva','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5071,'4322152','Tunas','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5072,'4322186','Tupanci do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5073,'4322202','Tupanciretã','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5074,'4322251','Tupandi','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5075,'4322301','Tuparendi','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5076,'4322327','Turuçu','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5077,'4322343','Ubiretama','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5078,'4322350','União da Serra','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5079,'4322376','Unistalda','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5080,'4322400','Uruguaiana','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5081,'4322509','Vacaria','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5082,'4322525','Vale Verde','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5083,'4322533','Vale do Sol','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5084,'4322541','Vale Real','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5085,'4322558','Vanini','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5086,'4322608','Venâncio Aires','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5087,'4322707','Vera Cruz','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5088,'4322806','Veranópolis','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5089,'4322855','Vespasiano Correa','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5090,'4322905','Viadutos','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5091,'4323002','Viamão','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5092,'4323101','Vicente Dutra','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5093,'4323200','Victor Graeff','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5094,'4323309','Vila Flores','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5095,'4323358','Vila Lângaro','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5096,'4323408','Vila Maria','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5097,'4323457','Vila Nova do Sul','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5098,'4323507','Vista Alegre','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5099,'4323606','Vista Alegre do Prata','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5100,'4323705','Vista Gaúcha','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5101,'4323754','Vitória das Missões','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5102,'4323770','Westfalia','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5103,'4323804','Xangri-lá','RS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5104,'5000203','Água Clara','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5105,'5000252','Alcinópolis','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5106,'5000609','Amambai','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5107,'5000708','Anastácio','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5108,'5000807','Anaurilândia','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5109,'5000856','Angélica','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5110,'5000906','Antônio João','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5111,'5001003','Aparecida do Taboado','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5112,'5001102','Aquidauana','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5113,'5001243','Aral Moreira','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5114,'5001508','Bandeirantes','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5115,'5001904','Bataguassu','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5116,'5002001','Batayporã','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5117,'5002100','Bela Vista','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5118,'5002159','Bodoquena','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5119,'5002209','Bonito','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5120,'5002308','Brasilândia','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5121,'5002407','Caarapó','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5122,'5002605','Camapuã','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5123,'5002704','Campo Grande','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5124,'5002803','Caracol','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5125,'5002902','Cassilândia','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5126,'5002951','Chapadão do Sul','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5127,'5003108','Corguinho','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5128,'5003157','Coronel Sapucaia','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5129,'5003207','Corumbá','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5130,'5003256','Costa Rica','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5131,'5003306','Coxim','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5132,'5003454','Deodápolis','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5133,'5003488','Dois Irmãos do Buriti','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5134,'5003504','Douradina','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5135,'5003702','Dourados','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5136,'5003751','Eldorado','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5137,'5003801','Fátima do Sul','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5138,'5003900','Figueirão','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5139,'5004007','Glória de Dourados','MS','2023-08-23 12:55:47','2023-08-23 12:55:47'),(5140,'5004106','Guia Lopes da Laguna','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5141,'5004304','Iguatemi','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5142,'5004403','Inocência','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5143,'5004502','Itaporã','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5144,'5004601','Itaquiraí','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5145,'5004700','Ivinhema','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5146,'5004809','Japorã','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5147,'5004908','Jaraguari','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5148,'5005004','Jardim','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5149,'5005103','Jateí','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5150,'5005152','Juti','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5151,'5005202','Ladário','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5152,'5005251','Laguna Carapã','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5153,'5005400','Maracaju','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5154,'5005608','Miranda','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5155,'5005681','Mundo Novo','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5156,'5005707','Naviraí','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5157,'5005806','Nioaque','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5158,'5006002','Nova Alvorada do Sul','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5159,'5006200','Nova Andradina','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5160,'5006259','Novo Horizonte do Sul','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5161,'5006275','Paraíso das Águas','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5162,'5006309','Paranaíba','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5163,'5006358','Paranhos','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5164,'5006408','Pedro Gomes','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5165,'5006606','Ponta Porã','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5166,'5006903','Porto Murtinho','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5167,'5007109','Ribas do Rio Pardo','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5168,'5007208','Rio Brilhante','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5169,'5007307','Rio Negro','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5170,'5007406','Rio Verde de Mato Grosso','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5171,'5007505','Rochedo','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5172,'5007554','Santa Rita do Pardo','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5173,'5007695','São Gabriel do Oeste','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5174,'5007703','Sete Quedas','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5175,'5007802','Selvíria','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5176,'5007901','Sidrolândia','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5177,'5007935','Sonora','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5178,'5007950','Tacuru','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5179,'5007976','Taquarussu','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5180,'5008008','Terenos','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5181,'5008305','Três Lagoas','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5182,'5008404','Vicentina','MS','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5183,'5100102','Acorizal','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5184,'5100201','Água Boa','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5185,'5100250','Alta Floresta','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5186,'5100300','Alto Araguaia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5187,'5100359','Alto Boa Vista','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5188,'5100409','Alto Garças','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5189,'5100508','Alto Paraguai','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5190,'5100607','Alto Taquari','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5191,'5100805','Apiacás','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5192,'5101001','Araguaiana','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5193,'5101209','Araguainha','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5194,'5101258','Araputanga','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5195,'5101308','Arenápolis','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5196,'5101407','Aripuanã','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5197,'5101605','Barão de Melgaço','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5198,'5101704','Barra do Bugres','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5199,'5101803','Barra do Garças','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5200,'5101852','Bom Jesus do Araguaia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5201,'5101902','Brasnorte','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5202,'5102504','Cáceres','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5203,'5102603','Campinápolis','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5204,'5102637','Campo Novo do Parecis','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5205,'5102678','Campo Verde','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5206,'5102686','Campos de Júlio','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5207,'5102694','Canabrava do Norte','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5208,'5102702','Canarana','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5209,'5102793','Carlinda','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5210,'5102850','Castanheira','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5211,'5103007','Chapada dos Guimarães','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5212,'5103056','Cláudia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5213,'5103106','Cocalinho','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5214,'5103205','Colíder','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5215,'5103254','Colniza','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5216,'5103304','Comodoro','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5217,'5103353','Confresa','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5218,'5103361','Conquista D\'Oeste','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5219,'5103379','Cotriguaçu','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5220,'5103403','Cuiabá','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5221,'5103437','Curvelândia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5222,'5103452','Denise','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5223,'5103502','Diamantino','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5224,'5103601','Dom Aquino','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5225,'5103700','Feliz Natal','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5226,'5103809','Figueirópolis D\'Oeste','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5227,'5103858','Gaúcha do Norte','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5228,'5103908','General Carneiro','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5229,'5103957','Glória D\'Oeste','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5230,'5104104','Guarantã do Norte','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5231,'5104203','Guiratinga','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5232,'5104500','Indiavaí','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5233,'5104526','Ipiranga do Norte','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5234,'5104542','Itanhangá','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5235,'5104559','Itaúba','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5236,'5104609','Itiquira','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5237,'5104807','Jaciara','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5238,'5104906','Jangada','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5239,'5105002','Jauru','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5240,'5105101','Juara','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5241,'5105150','Juína','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5242,'5105176','Juruena','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5243,'5105200','Juscimeira','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5244,'5105234','Lambari D\'Oeste','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5245,'5105259','Lucas do Rio Verde','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5246,'5105309','Luciara','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5247,'5105507','Vila Bela da Santíssima Trindade','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5248,'5105580','Marcelândia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5249,'5105606','Matupá','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5250,'5105622','Mirassol D\'Oeste','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5251,'5105903','Nobres','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5252,'5106000','Nortelândia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5253,'5106109','Nossa Senhora do Livramento','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5254,'5106158','Nova Bandeirantes','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5255,'5106174','Nova Nazaré','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5256,'5106182','Nova Lacerda','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5257,'5106190','Nova Santa Helena','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5258,'5106208','Nova Brasilândia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5259,'5106216','Nova Canaã do Norte','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5260,'5106224','Nova Mutum','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5261,'5106232','Nova Olímpia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5262,'5106240','Nova Ubiratã','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5263,'5106257','Nova Xavantina','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5264,'5106265','Novo Mundo','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5265,'5106273','Novo Horizonte do Norte','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5266,'5106281','Novo São Joaquim','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5267,'5106299','Paranaíta','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5268,'5106307','Paranatinga','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5269,'5106315','Novo Santo Antônio','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5270,'5106372','Pedra Preta','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5271,'5106422','Peixoto de Azevedo','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5272,'5106455','Planalto da Serra','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5273,'5106505','Poconé','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5274,'5106653','Pontal do Araguaia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5275,'5106703','Ponte Branca','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5276,'5106752','Pontes e Lacerda','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5277,'5106778','Porto Alegre do Norte','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5278,'5106802','Porto dos Gaúchos','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5279,'5106828','Porto Esperidião','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5280,'5106851','Porto Estrela','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5281,'5107008','Poxoréo','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5282,'5107040','Primavera do Leste','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5283,'5107065','Querência','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5284,'5107107','São José dos Quatro Marcos','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5285,'5107156','Reserva do Cabaçal','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5286,'5107180','Ribeirão Cascalheira','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5287,'5107198','Ribeirãozinho','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5288,'5107206','Rio Branco','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5289,'5107248','Santa Carmem','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5290,'5107263','Santo Afonso','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5291,'5107297','São José do Povo','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5292,'5107305','São José do Rio Claro','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5293,'5107354','São José do Xingu','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5294,'5107404','São Pedro da Cipa','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5295,'5107578','Rondolândia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5296,'5107602','Rondonópolis','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5297,'5107701','Rosário Oeste','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5298,'5107743','Santa Cruz do Xingu','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5299,'5107750','Salto do Céu','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5300,'5107768','Santa Rita do Trivelato','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5301,'5107776','Santa Terezinha','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5302,'5107792','Santo Antônio do Leste','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5303,'5107800','Santo Antônio do Leverger','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5304,'5107859','São Félix do Araguaia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5305,'5107875','Sapezal','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5306,'5107883','Serra Nova Dourada','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5307,'5107909','Sinop','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5308,'5107925','Sorriso','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5309,'5107941','Tabaporã','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5310,'5107958','Tangará da Serra','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5311,'5108006','Tapurah','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5312,'5108055','Terra Nova do Norte','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5313,'5108105','Tesouro','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5314,'5108204','Torixoréu','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5315,'5108303','União do Sul','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5316,'5108352','Vale de São Domingos','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5317,'5108402','Várzea Grande','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5318,'5108501','Vera','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5319,'5108600','Vila Rica','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5320,'5108808','Nova Guarita','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5321,'5108857','Nova Marilândia','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5322,'5108907','Nova Maringá','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5323,'5108956','Nova Monte Verde','MT','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5324,'5200050','Abadia de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5325,'5200100','Abadiânia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5326,'5200134','Acreúna','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5327,'5200159','Adelândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5328,'5200175','Água Fria de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5329,'5200209','Água Limpa','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5330,'5200258','Águas Lindas de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5331,'5200308','Alexânia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5332,'5200506','Aloândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5333,'5200555','Alto Horizonte','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5334,'5200605','Alto Paraíso de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5335,'5200803','Alvorada do Norte','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5336,'5200829','Amaralina','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5337,'5200852','Americano do Brasil','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5338,'5200902','Amorinópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5339,'5201108','Anápolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5340,'5201207','Anhanguera','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5341,'5201306','Anicuns','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5342,'5201405','Aparecida de Goiânia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5343,'5201454','Aparecida do Rio Doce','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5344,'5201504','Aporé','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5345,'5201603','Araçu','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5346,'5201702','Aragarças','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5347,'5201801','Aragoiânia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5348,'5202155','Araguapaz','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5349,'5202353','Arenópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5350,'5202502','Aruanã','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5351,'5202601','Aurilândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5352,'5202809','Avelinópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5353,'5203104','Baliza','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5354,'5203203','Barro Alto','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5355,'5203302','Bela Vista de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5356,'5203401','Bom Jardim de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5357,'5203500','Bom Jesus de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5358,'5203559','Bonfinópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5359,'5203575','Bonópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5360,'5203609','Brazabrantes','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5361,'5203807','Britânia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5362,'5203906','Buriti Alegre','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5363,'5203939','Buriti de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5364,'5203962','Buritinópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5365,'5204003','Cabeceiras','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5366,'5204102','Cachoeira Alta','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5367,'5204201','Cachoeira de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5368,'5204250','Cachoeira Dourada','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5369,'5204300','Caçu','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5370,'5204409','Caiapônia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5371,'5204508','Caldas Novas','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5372,'5204557','Caldazinha','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5373,'5204607','Campestre de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5374,'5204656','Campinaçu','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5375,'5204706','Campinorte','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5376,'5204805','Campo Alegre de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5377,'5204854','Campo Limpo de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5378,'5204904','Campos Belos','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5379,'5204953','Campos Verdes','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5380,'5205000','Carmo do Rio Verde','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5381,'5205059','Castelândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5382,'5205109','Catalão','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5383,'5205208','Caturaí','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5384,'5205307','Cavalcante','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5385,'5205406','Ceres','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5386,'5205455','Cezarina','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5387,'5205471','Chapadão do Céu','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5388,'5205497','cidades Ocidental','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5389,'5205513','Cocalzinho de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5390,'5205521','Colinas do Sul','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5391,'5205703','Córrego do Ouro','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5392,'5205802','Corumbá de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5393,'5205901','Corumbaíba','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5394,'5206206','Cristalina','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5395,'5206305','Cristianópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5396,'5206404','Crixás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5397,'5206503','Cromínia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5398,'5206602','Cumari','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5399,'5206701','Damianópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5400,'5206800','Damolândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5401,'5206909','Davinópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5402,'5207105','Diorama','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5403,'5207253','Doverlândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5404,'5207352','Edealina','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5405,'5207402','Edéia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5406,'5207501','Estrela do Norte','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5407,'5207535','Faina','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5408,'5207600','Fazenda Nova','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5409,'5207808','Firminópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5410,'5207907','Flores de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5411,'5208004','Formosa','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5412,'5208103','Formoso','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5413,'5208152','Gameleira de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5414,'5208301','Divinópolis de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5415,'5208400','Goianápolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5416,'5208509','Goiandira','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5417,'5208608','Goianésia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5418,'5208707','Goiânia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5419,'5208806','Goianira','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5420,'5208905','Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5421,'5209101','Goiatuba','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5422,'5209150','Gouvelândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5423,'5209200','Guapó','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5424,'5209291','Guaraíta','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5425,'5209408','Guarani de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5426,'5209457','Guarinos','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5427,'5209606','Heitoraí','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5428,'5209705','Hidrolândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5429,'5209804','Hidrolina','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5430,'5209903','Iaciara','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5431,'5209937','Inaciolândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5432,'5209952','Indiara','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5433,'5210000','Inhumas','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5434,'5210109','Ipameri','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5435,'5210158','Ipiranga de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5436,'5210208','Iporá','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5437,'5210307','Israelândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5438,'5210406','Itaberaí','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5439,'5210562','Itaguari','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5440,'5210604','Itaguaru','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5441,'5210802','Itajá','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5442,'5210901','Itapaci','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5443,'5211008','Itapirapuã','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5444,'5211206','Itapuranga','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5445,'5211305','Itarumã','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5446,'5211404','Itauçu','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5447,'5211503','Itumbiara','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5448,'5211602','Ivolândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5449,'5211701','Jandaia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5450,'5211800','Jaraguá','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5451,'5211909','Jataí','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5452,'5212006','Jaupaci','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5453,'5212055','Jesúpolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5454,'5212105','Joviânia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5455,'5212204','Jussara','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5456,'5212253','Lagoa Santa','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5457,'5212303','Leopoldo de Bulhões','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5458,'5212501','Luziânia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5459,'5212600','Mairipotaba','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5460,'5212709','Mambaí','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5461,'5212808','Mara Rosa','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5462,'5212907','Marzagão','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5463,'5212956','Matrinchã','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5464,'5213004','Maurilândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5465,'5213053','Mimoso de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5466,'5213087','Minaçu','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5467,'5213103','Mineiros','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5468,'5213400','Moiporá','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5469,'5213509','Monte Alegre de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5470,'5213707','Montes Claros de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5471,'5213756','Montividiu','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5472,'5213772','Montividiu do Norte','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5473,'5213806','Morrinhos','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5474,'5213855','Morro Agudo de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5475,'5213905','Mossâmedes','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5476,'5214002','Mozarlândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5477,'5214051','Mundo Novo','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5478,'5214101','Mutunópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5479,'5214408','Nazário','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5480,'5214507','Nerópolis','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5481,'5214606','Niquelândia','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5482,'5214705','Nova América','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5483,'5214804','Nova Aurora','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5484,'5214838','Nova Crixás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5485,'5214861','Nova Glória','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5486,'5214879','Nova Iguaçu de Goiás','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5487,'5214903','Nova Roma','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5488,'5215009','Nova Veneza','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5489,'5215207','Novo Brasil','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5490,'5215231','Novo Gama','GO','2023-08-23 12:55:48','2023-08-23 12:55:48'),(5491,'5215256','Novo Planalto','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5492,'5215306','Orizona','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5493,'5215405','Ouro Verde de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5494,'5215504','Ouvidor','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5495,'5215603','Padre Bernardo','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5496,'5215652','Palestina de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5497,'5215702','Palmeiras de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5498,'5215801','Palmelo','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5499,'5215900','Palminópolis','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5500,'5216007','Panamá','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5501,'5216304','Paranaiguara','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5502,'5216403','Paraúna','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5503,'5216452','Perolândia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5504,'5216809','Petrolina de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5505,'5216908','Pilar de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5506,'5217104','Piracanjuba','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5507,'5217203','Piranhas','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5508,'5217302','Pirenópolis','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5509,'5217401','Pires do Rio','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5510,'5217609','Planaltina','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5511,'5217708','Pontalina','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5512,'5218003','Porangatu','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5513,'5218052','Porteirão','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5514,'5218102','Portelândia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5515,'5218300','Posse','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5516,'5218391','Professor Jamil','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5517,'5218508','Quirinópolis','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5518,'5218607','Rialma','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5519,'5218706','Rianápolis','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5520,'5218789','Rio Quente','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5521,'5218805','Rio Verde','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5522,'5218904','Rubiataba','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5523,'5219001','Sanclerlândia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5524,'5219100','Santa Bárbara de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5525,'5219209','Santa Cruz de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5526,'5219258','Santa Fé de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5527,'5219308','Santa Helena de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5528,'5219357','Santa Isabel','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5529,'5219407','Santa Rita do Araguaia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5530,'5219456','Santa Rita do Novo Destino','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5531,'5219506','Santa Rosa de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5532,'5219605','Santa Tereza de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5533,'5219704','Santa Terezinha de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5534,'5219712','Santo Antônio da Barra','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5535,'5219738','Santo Antônio de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5536,'5219753','Santo Antônio do Descoberto','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5537,'5219803','São Domingos','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5538,'5219902','São Francisco de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5539,'5220009','São João D\'Aliança','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5540,'5220058','São João da Paraúna','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5541,'5220108','São Luís de Montes Belos','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5542,'5220157','São Luíz do Norte','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5543,'5220207','São Miguel do Araguaia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5544,'5220264','São Miguel do Passa Quatro','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5545,'5220280','São Patrício','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5546,'5220405','São Simão','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5547,'5220454','Senador Canedo','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5548,'5220504','Serranópolis','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5549,'5220603','Silvânia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5550,'5220686','Simolândia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5551,'5220702','Sítio D\'Abadia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5552,'5221007','Taquaral de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5553,'5221080','Teresina de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5554,'5221197','Terezópolis de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5555,'5221304','Três Ranchos','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5556,'5221403','Trindade','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5557,'5221452','Trombas','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5558,'5221502','Turvânia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5559,'5221551','Turvelândia','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5560,'5221577','Uirapuru','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5561,'5221601','Uruaçu','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5562,'5221700','Uruana','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5563,'5221809','Urutaí','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5564,'5221858','Valparaíso de Goiás','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5565,'5221908','Varjão','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5566,'5222005','Vianópolis','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5567,'5222054','Vicentinópolis','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5568,'5222203','Vila Boa','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5569,'5222302','Vila Propício','GO','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5570,'5300108','Brasília','DF','2023-08-23 12:55:49','2023-08-23 12:55:49');
/*!40000 ALTER TABLE `cidades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ciots`
--

DROP TABLE IF EXISTS `ciots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ciots` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mdfe_id` int unsigned NOT NULL,
  `cpf_cnpj` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ciots_mdfe_id_foreign` (`mdfe_id`),
  CONSTRAINT `ciots_mdfe_id_foreign` FOREIGN KEY (`mdfe_id`) REFERENCES `mdves` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ciots`
--

LOCK TABLES `ciots` WRITE;
/*!40000 ALTER TABLE `ciots` DISABLE KEYS */;
/*!40000 ALTER TABLE `ciots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_deliveries`
--

DROP TABLE IF EXISTS `cliente_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uid` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sobre_nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `senha` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `celular` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` int NOT NULL,
  `ativo` tinyint(1) NOT NULL,
  `foto` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cliente_deliveries_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `cliente_deliveries_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_deliveries`
--

LOCK TABLES `cliente_deliveries` WRITE;
/*!40000 ALTER TABLE `cliente_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `cliente_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_ecommerces`
--

DROP TABLE IF EXISTS `cliente_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sobre_nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ie` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `email` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `senha` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cliente_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `cliente_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_ecommerces`
--

LOCK TABLES `cliente_ecommerces` WRITE;
/*!40000 ALTER TABLE `cliente_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `cliente_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_oticas`
--

DROP TABLE IF EXISTS `cliente_oticas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_oticas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cliente_id` int unsigned DEFAULT NULL,
  `esf_od_longe` decimal(6,2) NOT NULL,
  `cil_od_longe` decimal(6,2) NOT NULL,
  `eixo_od_longe` decimal(6,2) NOT NULL,
  `dnp_od_longe` decimal(6,2) NOT NULL,
  `dp_od_longe` decimal(6,2) NOT NULL,
  `esf_oe_longe` decimal(6,2) NOT NULL,
  `cli_oe_longe` decimal(6,2) NOT NULL,
  `eixo_oe_longe` decimal(6,2) NOT NULL,
  `dnp_oe_longe` decimal(6,2) NOT NULL,
  `esf_od_perto` decimal(6,2) NOT NULL,
  `cil_od_perto` decimal(6,2) NOT NULL,
  `eixo_od_perto` decimal(6,2) NOT NULL,
  `adicao_od_perto` decimal(6,2) NOT NULL,
  `altura_od_perto` decimal(6,2) NOT NULL,
  `dnp_od_perto` decimal(6,2) NOT NULL,
  `dp_od_perto` decimal(6,2) NOT NULL,
  `esf_oe_perto` decimal(6,2) NOT NULL,
  `cil_oe_perto` decimal(6,2) NOT NULL,
  `eixo_oe_perto` decimal(6,2) NOT NULL,
  `adicao_oe_perto` decimal(6,2) NOT NULL,
  `altura_oe_perto` decimal(6,2) NOT NULL,
  `dnp_oe_perto` decimal(6,2) NOT NULL,
  `armacao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qtd_armacao` int NOT NULL,
  `valor_armacao` decimal(10,2) NOT NULL,
  `lente` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qtd_lente` int NOT NULL,
  `valor_lente` decimal(10,2) NOT NULL,
  `tratamento` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `medico` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_lente` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `previsao_retorno_dias` int NOT NULL,
  `data` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cliente_oticas_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `cliente_oticas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_oticas`
--

LOCK TABLES `cliente_oticas` WRITE;
/*!40000 ALTER TABLE `cliente_oticas` DISABLE KEYS */;
/*!40000 ALTER TABLE `cliente_oticas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned DEFAULT NULL,
  `razao_social` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_fantasia` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf_cnpj` varchar(19) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '000.000.000-00',
  `rua` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ie_rg` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `complemento` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `celular` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '00 00000 0000',
  `email` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'null',
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'null',
  `consumidor_final` int NOT NULL,
  `contribuinte` int NOT NULL,
  `inativo` tinyint(1) NOT NULL DEFAULT '0',
  `cidade_id` int unsigned NOT NULL,
  `limite_venda` decimal(10,2) NOT NULL DEFAULT '0.00',
  `rua_cobranca` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_cobranca` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro_cobranca` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep_cobranca` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade_cobranca_id` int unsigned DEFAULT NULL,
  `cod_pais` int NOT NULL DEFAULT '1058',
  `id_estrangeiro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `grupo_id` int NOT NULL DEFAULT '0',
  `acessor_id` int NOT NULL DEFAULT '0',
  `contador_nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `contador_telefone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `contador_email` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `funcionario_id` int NOT NULL DEFAULT '0',
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `data_aniversario` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `data_nascimento` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `nuvemshop_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `imagem` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `instagram` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `facebook` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `linkedin` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tiktok` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `whatsapp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `clientes_empresa_id_foreign` (`empresa_id`),
  KEY `clientes_cidade_id_foreign` (`cidade_id`),
  KEY `clientes_cidade_cobranca_id_foreign` (`cidade_cobranca_id`),
  CONSTRAINT `clientes_cidade_cobranca_id_foreign` FOREIGN KEY (`cidade_cobranca_id`) REFERENCES `cidades` (`id`) ON DELETE CASCADE,
  CONSTRAINT `clientes_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidades` (`id`) ON DELETE CASCADE,
  CONSTRAINT `clientes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `codigo_descontos`
--

DROP TABLE IF EXISTS `codigo_descontos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `codigo_descontos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `codigo` int NOT NULL,
  `descricao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `tipo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,4) NOT NULL,
  `valor_minimo_pedido` decimal(12,4) NOT NULL,
  `ativo` tinyint(1) NOT NULL,
  `push` tinyint(1) NOT NULL,
  `sms` tinyint(1) NOT NULL,
  `expiracao` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `codigo_descontos_empresa_id_foreign` (`empresa_id`),
  KEY `codigo_descontos_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `codigo_descontos_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `codigo_descontos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `codigo_descontos`
--

LOCK TABLES `codigo_descontos` WRITE;
/*!40000 ALTER TABLE `codigo_descontos` DISABLE KEYS */;
/*!40000 ALTER TABLE `codigo_descontos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comissao_assessors`
--

DROP TABLE IF EXISTS `comissao_assessors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comissao_assessors` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `venda_caixa_id` int unsigned DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `assessor_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `comissao_assessors_venda_caixa_id_foreign` (`venda_caixa_id`),
  KEY `comissao_assessors_assessor_id_foreign` (`assessor_id`),
  CONSTRAINT `comissao_assessors_assessor_id_foreign` FOREIGN KEY (`assessor_id`) REFERENCES `acessors` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comissao_assessors_venda_caixa_id_foreign` FOREIGN KEY (`venda_caixa_id`) REFERENCES `venda_caixas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comissao_assessors`
--

LOCK TABLES `comissao_assessors` WRITE;
/*!40000 ALTER TABLE `comissao_assessors` DISABLE KEYS */;
/*!40000 ALTER TABLE `comissao_assessors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comissao_vendas`
--

DROP TABLE IF EXISTS `comissao_vendas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comissao_vendas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `funcionario_id` int unsigned DEFAULT NULL,
  `venda_id` int NOT NULL,
  `tabela` varchar(14) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `comissao_vendas_empresa_id_foreign` (`empresa_id`),
  KEY `comissao_vendas_funcionario_id_foreign` (`funcionario_id`),
  CONSTRAINT `comissao_vendas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comissao_vendas_funcionario_id_foreign` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comissao_vendas`
--

LOCK TABLES `comissao_vendas` WRITE;
/*!40000 ALTER TABLE `comissao_vendas` DISABLE KEYS */;
/*!40000 ALTER TABLE `comissao_vendas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complemento_deliveries`
--

DROP TABLE IF EXISTS `complemento_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `complemento_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `complemento_deliveries_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `complemento_deliveries_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complemento_deliveries`
--

LOCK TABLES `complemento_deliveries` WRITE;
/*!40000 ALTER TABLE `complemento_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `complemento_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `componente_ctes`
--

DROP TABLE IF EXISTS `componente_ctes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `componente_ctes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,4) NOT NULL,
  `cte_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `componente_ctes_cte_id_foreign` (`cte_id`),
  CONSTRAINT `componente_ctes_cte_id_foreign` FOREIGN KEY (`cte_id`) REFERENCES `ctes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `componente_ctes`
--

LOCK TABLES `componente_ctes` WRITE;
/*!40000 ALTER TABLE `componente_ctes` DISABLE KEYS */;
/*!40000 ALTER TABLE `componente_ctes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compra_referencias`
--

DROP TABLE IF EXISTS `compra_referencias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compra_referencias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `compra_id` int unsigned NOT NULL,
  `chave` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `compra_referencias_compra_id_foreign` (`compra_id`),
  CONSTRAINT `compra_referencias_compra_id_foreign` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compra_referencias`
--

LOCK TABLES `compra_referencias` WRITE;
/*!40000 ALTER TABLE `compra_referencias` DISABLE KEYS */;
/*!40000 ALTER TABLE `compra_referencias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compras`
--

DROP TABLE IF EXISTS `compras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `fornecedor_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `xml_path` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `chave` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nf` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_emissao` int NOT NULL,
  `estado` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(16,7) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `sequencia_cce` int NOT NULL,
  `placa` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_frete` decimal(10,2) NOT NULL,
  `tipo` int NOT NULL,
  `qtdVolumes` int NOT NULL,
  `numeracaoVolumes` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `especie` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `peso_liquido` decimal(8,3) NOT NULL,
  `peso_bruto` decimal(8,3) NOT NULL,
  `transportadora_id` int unsigned DEFAULT NULL,
  `tipo_pagamento` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `natureza_id` int NOT NULL DEFAULT '0',
  `data_emissao` timestamp NULL DEFAULT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `numero_sequencial` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `compras_empresa_id_foreign` (`empresa_id`),
  KEY `compras_fornecedor_id_foreign` (`fornecedor_id`),
  KEY `compras_usuario_id_foreign` (`usuario_id`),
  KEY `compras_transportadora_id_foreign` (`transportadora_id`),
  KEY `compras_filial_id_foreign` (`filial_id`),
  CONSTRAINT `compras_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `compras_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `compras_fornecedor_id_foreign` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedors` (`id`) ON DELETE CASCADE,
  CONSTRAINT `compras_transportadora_id_foreign` FOREIGN KEY (`transportadora_id`) REFERENCES `transportadoras` (`id`) ON DELETE CASCADE,
  CONSTRAINT `compras_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compras`
--

LOCK TABLES `compras` WRITE;
/*!40000 ALTER TABLE `compras` DISABLE KEYS */;
/*!40000 ALTER TABLE `compras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config_caixas`
--

DROP TABLE IF EXISTS `config_caixas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `config_caixas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `finalizar` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reiniciar` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `editar_desconto` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `editar_acrescimo` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `editar_observacao` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setar_valor_recebido` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `forma_pagamento_dinheiro` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `forma_pagamento_debito` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `forma_pagamento_credito` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `forma_pagamento_pix` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setar_leitor` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setar_quantidade` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `finalizar_fiscal` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `finalizar_nao_fiscal` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `botao_nao_fiscal` tinyint(1) NOT NULL DEFAULT '1',
  `valor_recebido_automatico` tinyint(1) NOT NULL,
  `balanca_valor_peso` tinyint(1) NOT NULL,
  `balanca_digito_verificador` int NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `mercadopago_public_key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mercadopago_access_token` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipos_pagamento` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '[]',
  `tipo_pagamento_padrao` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `impressora_modelo` int NOT NULL DEFAULT '80',
  `cupom_modelo` int NOT NULL DEFAULT '1',
  `modelo_pdv` int NOT NULL DEFAULT '0',
  `exibe_produtos` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `config_caixas_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `config_caixas_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config_caixas`
--

LOCK TABLES `config_caixas` WRITE;
/*!40000 ALTER TABLE `config_caixas` DISABLE KEYS */;
/*!40000 ALTER TABLE `config_caixas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config_ecommerces`
--

DROP TABLE IF EXISTS `config_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `config_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_facebook` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_twiter` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_instagram` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `frete_gratis_valor` decimal(10,2) NOT NULL,
  `mercadopago_public_key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mercadopago_access_token` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `funcionamento` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `longitude` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `politica_privacidade` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `src_mapa` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `cor_principal` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tema_ecommerce` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `habilitar_retirada` tinyint(1) NOT NULL DEFAULT '0',
  `desconto_padrao_boleto` decimal(4,2) NOT NULL,
  `desconto_padrao_pix` decimal(4,2) NOT NULL,
  `desconto_padrao_cartao` decimal(4,2) NOT NULL,
  `google_api` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `empresa_id` int unsigned NOT NULL,
  `api_token` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `usar_api` tinyint(1) NOT NULL DEFAULT '0',
  `cor_fundo` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#000',
  `cor_btn` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#000',
  `mensagem_agradecimento` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `img_contato` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `fav_icon` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `timer_carrossel` int NOT NULL DEFAULT '5',
  `modelo_orcamento` tinyint(1) NOT NULL DEFAULT '0',
  `formas_pagamento` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `config_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `config_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config_ecommerces`
--

LOCK TABLES `config_ecommerces` WRITE;
/*!40000 ALTER TABLE `config_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `config_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config_notas`
--

DROP TABLE IF EXISTS `config_notas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `config_notas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `razao_social` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_fantasia` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj` varchar(19) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ie` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logradouro` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `complemento` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pais` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `municipio` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codPais` int NOT NULL,
  `codMun` int NOT NULL,
  `UF` char(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CST_CSOSN_padrao` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CST_COFINS_padrao` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CST_PIS_padrao` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CST_IPI_padrao` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `frete_padrao` int NOT NULL,
  `tipo_pagamento_padrao` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nat_op_padrao` int NOT NULL,
  `ambiente` int NOT NULL,
  `cUF` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_serie_nfe` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_serie_nfce` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_serie_cte` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_serie_mdfe` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ultimo_numero_nfe` int NOT NULL,
  `ultimo_numero_nfce` int NOT NULL,
  `ultimo_numero_cte` int NOT NULL,
  `ultimo_numero_mdfe` int NOT NULL,
  `csc` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `csc_id` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `certificado_a3` tinyint(1) NOT NULL DEFAULT '0',
  `inscricao_municipal` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `aut_xml` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `logo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `validade_orcamento` int NOT NULL DEFAULT '0',
  `casas_decimais` int NOT NULL DEFAULT '2',
  `casas_decimais_qtd` int NOT NULL DEFAULT '2',
  `campo_obs_nfe` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `campo_obs_pedido` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `senha_remover` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `percentual_lucro_padrao` decimal(6,2) NOT NULL DEFAULT '0.00',
  `percentual_max_desconto` decimal(6,2) NOT NULL DEFAULT '0.00',
  `sobrescrita_csonn_consumidor_final` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caixa_por_usuario` tinyint(1) NOT NULL DEFAULT '1',
  `usar_email_proprio` tinyint(1) NOT NULL DEFAULT '0',
  `gerenciar_estoque_produto` tinyint(1) NOT NULL DEFAULT '0',
  `token_ibpt` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_nfse` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_tributacao_municipio` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alerta_sonoro` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parcelamento_maximo` int NOT NULL DEFAULT '12',
  `graficos_dash` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `busca_documento_automatico` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `config_notas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `config_notas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config_notas`
--

LOCK TABLES `config_notas` WRITE;
/*!40000 ALTER TABLE `config_notas` DISABLE KEYS */;
/*!40000 ALTER TABLE `config_notas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config_systems`
--

DROP TABLE IF EXISTS `config_systems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `config_systems` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cor` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mensagem_plano_indeterminado` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inicio_mensagem_plano` int DEFAULT NULL,
  `fim_mensagem_plano` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config_systems`
--

LOCK TABLES `config_systems` WRITE;
/*!40000 ALTER TABLE `config_systems` DISABLE KEYS */;
/*!40000 ALTER TABLE `config_systems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conta_bancarias`
--

DROP TABLE IF EXISTS `conta_bancarias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conta_bancarias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `banco` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `agencia` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conta` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `titular` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `padrao` tinyint(1) NOT NULL DEFAULT '0',
  `usar_logo` tinyint(1) NOT NULL DEFAULT '0',
  `cnpj` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `endereco` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade_id` int unsigned NOT NULL,
  `carteira` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `convenio` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `juros` decimal(10,2) NOT NULL DEFAULT '0.00',
  `multa` decimal(10,2) NOT NULL DEFAULT '0.00',
  `juros_apos` int NOT NULL DEFAULT '0',
  `tipo` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `conta_bancarias_empresa_id_foreign` (`empresa_id`),
  KEY `conta_bancarias_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `conta_bancarias_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidades` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_bancarias_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conta_bancarias`
--

LOCK TABLES `conta_bancarias` WRITE;
/*!40000 ALTER TABLE `conta_bancarias` DISABLE KEYS */;
/*!40000 ALTER TABLE `conta_bancarias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conta_financeiras`
--

DROP TABLE IF EXISTS `conta_financeiras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conta_financeiras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `categoria_id` int unsigned NOT NULL,
  `sub_categoria_id` int unsigned DEFAULT NULL,
  `nome` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `saldo_inicial` decimal(20,7) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `conta_financeiras_empresa_id_foreign` (`empresa_id`),
  KEY `conta_financeiras_categoria_id_foreign` (`categoria_id`),
  KEY `conta_financeiras_sub_categoria_id_foreign` (`sub_categoria_id`),
  CONSTRAINT `conta_financeiras_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_conta_financeiras` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_financeiras_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_financeiras_sub_categoria_id_foreign` FOREIGN KEY (`sub_categoria_id`) REFERENCES `sub_categoria_conta_financeiras` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conta_financeiras`
--

LOCK TABLES `conta_financeiras` WRITE;
/*!40000 ALTER TABLE `conta_financeiras` DISABLE KEYS */;
/*!40000 ALTER TABLE `conta_financeiras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conta_pagars`
--

DROP TABLE IF EXISTS `conta_pagars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conta_pagars` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `compra_id` int unsigned DEFAULT NULL,
  `categoria_id` int unsigned NOT NULL,
  `fornecedor_id` int NOT NULL DEFAULT '0',
  `referencia` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_integral` decimal(16,7) NOT NULL,
  `valor_pago` decimal(16,7) NOT NULL DEFAULT '0.0000000',
  `date_register` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `data_vencimento` date NOT NULL,
  `data_pagamento` date NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `tipo_pagamento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_nota_fiscal` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `observacao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `estorno` tinyint(1) NOT NULL DEFAULT '0',
  `motivo_estorno` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `conta_pagars_empresa_id_foreign` (`empresa_id`),
  KEY `conta_pagars_compra_id_foreign` (`compra_id`),
  KEY `conta_pagars_categoria_id_foreign` (`categoria_id`),
  KEY `conta_pagars_filial_id_foreign` (`filial_id`),
  CONSTRAINT `conta_pagars_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_contas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_pagars_compra_id_foreign` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_pagars_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_pagars_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conta_pagars`
--

LOCK TABLES `conta_pagars` WRITE;
/*!40000 ALTER TABLE `conta_pagars` DISABLE KEYS */;
/*!40000 ALTER TABLE `conta_pagars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conta_recebers`
--

DROP TABLE IF EXISTS `conta_recebers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conta_recebers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `venda_id` int unsigned DEFAULT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `categoria_id` int unsigned NOT NULL,
  `referencia` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_integral` decimal(16,7) NOT NULL,
  `valor_recebido` decimal(16,7) NOT NULL DEFAULT '0.0000000',
  `date_register` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `data_vencimento` date NOT NULL,
  `data_recebimento` date NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `juros` decimal(16,7) NOT NULL DEFAULT '0.0000000',
  `multa` decimal(16,7) NOT NULL DEFAULT '0.0000000',
  `venda_caixa_id` int unsigned DEFAULT NULL,
  `observacao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_pagamento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `entrada` tinyint(1) NOT NULL DEFAULT '0',
  `estorno` tinyint(1) NOT NULL DEFAULT '0',
  `motivo_estorno` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `conta_recebers_empresa_id_foreign` (`empresa_id`),
  KEY `conta_recebers_venda_id_foreign` (`venda_id`),
  KEY `conta_recebers_cliente_id_foreign` (`cliente_id`),
  KEY `conta_recebers_categoria_id_foreign` (`categoria_id`),
  KEY `conta_recebers_venda_caixa_id_foreign` (`venda_caixa_id`),
  KEY `conta_recebers_filial_id_foreign` (`filial_id`),
  CONSTRAINT `conta_recebers_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_contas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_recebers_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_recebers_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_recebers_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_recebers_venda_caixa_id_foreign` FOREIGN KEY (`venda_caixa_id`) REFERENCES `venda_caixas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conta_recebers_venda_id_foreign` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conta_recebers`
--

LOCK TABLES `conta_recebers` WRITE;
/*!40000 ALTER TABLE `conta_recebers` DISABLE KEYS */;
/*!40000 ALTER TABLE `conta_recebers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contadors`
--

DROP TABLE IF EXISTS `contadors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contadors` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `razao_social` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_fantasia` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj` varchar(19) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ie` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logradouro` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `percentual_comissao` decimal(5,2) NOT NULL,
  `cidade_id` int NOT NULL,
  `cadastrado_por_cliente` tinyint(1) NOT NULL DEFAULT '0',
  `contador_parceiro` tinyint(1) NOT NULL DEFAULT '0',
  `dados_bancarios` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `agencia` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `conta` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `banco` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `chave_pix` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `empresa_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contadors`
--

LOCK TABLES `contadors` WRITE;
/*!40000 ALTER TABLE `contadors` DISABLE KEYS */;
/*!40000 ALTER TABLE `contadors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contato_ecommerces`
--

DROP TABLE IF EXISTS `contato_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contato_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contato_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `contato_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contato_ecommerces`
--

LOCK TABLES `contato_ecommerces` WRITE;
/*!40000 ALTER TABLE `contato_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `contato_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contato_funcionarios`
--

DROP TABLE IF EXISTS `contato_funcionarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contato_funcionarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `funcionario_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contato_funcionarios_funcionario_id_foreign` (`funcionario_id`),
  CONSTRAINT `contato_funcionarios_funcionario_id_foreign` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contato_funcionarios`
--

LOCK TABLES `contato_funcionarios` WRITE;
/*!40000 ALTER TABLE `contato_funcionarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `contato_funcionarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contigencias`
--

DROP TABLE IF EXISTS `contigencias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contigencias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `status` tinyint(1) NOT NULL,
  `tipo` enum('SVCAN','SVCRS','OFFLINE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `motivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_retorno` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento` enum('NFe','NFCe','CTe','MDFe') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contigencias_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `contigencias_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contigencias`
--

LOCK TABLES `contigencias` WRITE;
/*!40000 ALTER TABLE `contigencias` DISABLE KEYS */;
/*!40000 ALTER TABLE `contigencias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contratos`
--

DROP TABLE IF EXISTS `contratos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contratos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `accessos_forcar_assinar` int NOT NULL DEFAULT '0',
  `usar_certificado` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contratos`
--

LOCK TABLES `contratos` WRITE;
/*!40000 ALTER TABLE `contratos` DISABLE KEYS */;
/*!40000 ALTER TABLE `contratos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cotacaos`
--

DROP TABLE IF EXISTS `cotacaos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cotacaos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `fornecedor_id` int unsigned NOT NULL,
  `forma_pagamento` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `responsavel` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `resposta` tinyint(1) NOT NULL,
  `ativa` tinyint(1) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `escolhida` tinyint(1) NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cotacaos_empresa_id_foreign` (`empresa_id`),
  KEY `cotacaos_fornecedor_id_foreign` (`fornecedor_id`),
  CONSTRAINT `cotacaos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cotacaos_fornecedor_id_foreign` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedors` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cotacaos`
--

LOCK TABLES `cotacaos` WRITE;
/*!40000 ALTER TABLE `cotacaos` DISABLE KEYS */;
/*!40000 ALTER TABLE `cotacaos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credito_vendas`
--

DROP TABLE IF EXISTS `credito_vendas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credito_vendas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `venda_id` int unsigned NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `credito_vendas_empresa_id_foreign` (`empresa_id`),
  KEY `credito_vendas_venda_id_foreign` (`venda_id`),
  KEY `credito_vendas_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `credito_vendas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `credito_vendas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `credito_vendas_venda_id_foreign` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credito_vendas`
--

LOCK TABLES `credito_vendas` WRITE;
/*!40000 ALTER TABLE `credito_vendas` DISABLE KEYS */;
/*!40000 ALTER TABLE `credito_vendas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cte_os`
--

DROP TABLE IF EXISTS `cte_os`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cte_os` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `emitente_id` int unsigned NOT NULL,
  `tomador_id` int unsigned NOT NULL,
  `municipio_envio` int unsigned NOT NULL,
  `municipio_inicio` int unsigned NOT NULL,
  `municipio_fim` int unsigned NOT NULL,
  `veiculo_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `modal` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cst` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '00',
  `perc_icms` decimal(5,2) NOT NULL DEFAULT '0.00',
  `valor_transporte` decimal(10,2) NOT NULL,
  `valor_receber` decimal(10,2) NOT NULL,
  `descricao_servico` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `quantidade_carga` decimal(12,4) NOT NULL,
  `natureza_id` int unsigned NOT NULL,
  `tomador` int NOT NULL,
  `sequencia_cce` int NOT NULL,
  `observacao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_emissao` int NOT NULL DEFAULT '0',
  `chave` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('NOVO','APROVADO','CANCELADO','REJEITADO') COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_emissao` timestamp NULL DEFAULT NULL,
  `data_viagem` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `horario_viagem` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cte_os_empresa_id_foreign` (`empresa_id`),
  KEY `cte_os_emitente_id_foreign` (`emitente_id`),
  KEY `cte_os_tomador_id_foreign` (`tomador_id`),
  KEY `cte_os_municipio_envio_foreign` (`municipio_envio`),
  KEY `cte_os_municipio_inicio_foreign` (`municipio_inicio`),
  KEY `cte_os_municipio_fim_foreign` (`municipio_fim`),
  KEY `cte_os_veiculo_id_foreign` (`veiculo_id`),
  KEY `cte_os_usuario_id_foreign` (`usuario_id`),
  KEY `cte_os_natureza_id_foreign` (`natureza_id`),
  CONSTRAINT `cte_os_emitente_id_foreign` FOREIGN KEY (`emitente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `cte_os_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cte_os_municipio_envio_foreign` FOREIGN KEY (`municipio_envio`) REFERENCES `cidades` (`id`),
  CONSTRAINT `cte_os_municipio_fim_foreign` FOREIGN KEY (`municipio_fim`) REFERENCES `cidades` (`id`),
  CONSTRAINT `cte_os_municipio_inicio_foreign` FOREIGN KEY (`municipio_inicio`) REFERENCES `cidades` (`id`),
  CONSTRAINT `cte_os_natureza_id_foreign` FOREIGN KEY (`natureza_id`) REFERENCES `natureza_operacaos` (`id`),
  CONSTRAINT `cte_os_tomador_id_foreign` FOREIGN KEY (`tomador_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `cte_os_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `cte_os_veiculo_id_foreign` FOREIGN KEY (`veiculo_id`) REFERENCES `veiculos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cte_os`
--

LOCK TABLES `cte_os` WRITE;
/*!40000 ALTER TABLE `cte_os` DISABLE KEYS */;
/*!40000 ALTER TABLE `cte_os` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ctes`
--

DROP TABLE IF EXISTS `ctes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ctes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `chave_nfe` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `remetente_id` int unsigned NOT NULL,
  `destinatario_id` int unsigned NOT NULL,
  `recebedor_id` int unsigned DEFAULT NULL,
  `expedidor_id` int unsigned DEFAULT NULL,
  `usuario_id` int unsigned NOT NULL,
  `natureza_id` int unsigned NOT NULL,
  `tomador` int NOT NULL,
  `municipio_envio` int unsigned NOT NULL,
  `municipio_inicio` int unsigned NOT NULL,
  `municipio_fim` int unsigned NOT NULL,
  `logradouro_tomador` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `numero_tomador` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bairro_tomador` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cep_tomador` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `municipio_tomador` int unsigned DEFAULT NULL,
  `valor_transporte` decimal(10,2) NOT NULL,
  `valor_receber` decimal(10,2) NOT NULL,
  `valor_carga` decimal(10,2) NOT NULL,
  `produto_predominante` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_previsata_entrega` date NOT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sequencia_cce` int NOT NULL,
  `cte_numero` int NOT NULL DEFAULT '0',
  `chave` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path_xml` varchar(51) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `retira` tinyint(1) NOT NULL,
  `detalhes_retira` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `modal` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `veiculo_id` int unsigned NOT NULL,
  `tpDoc` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descOutros` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nDoc` int NOT NULL,
  `vDocFisc` decimal(10,2) NOT NULL,
  `globalizado` int NOT NULL,
  `cst` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '00',
  `perc_icms` decimal(5,2) NOT NULL DEFAULT '0.00',
  `pRedBC` decimal(5,2) NOT NULL DEFAULT '0.00',
  `status_pagamento` tinyint(1) NOT NULL DEFAULT '0',
  `filial_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ctes_empresa_id_foreign` (`empresa_id`),
  KEY `ctes_remetente_id_foreign` (`remetente_id`),
  KEY `ctes_destinatario_id_foreign` (`destinatario_id`),
  KEY `ctes_recebedor_id_foreign` (`recebedor_id`),
  KEY `ctes_expedidor_id_foreign` (`expedidor_id`),
  KEY `ctes_usuario_id_foreign` (`usuario_id`),
  KEY `ctes_natureza_id_foreign` (`natureza_id`),
  KEY `ctes_municipio_envio_foreign` (`municipio_envio`),
  KEY `ctes_municipio_inicio_foreign` (`municipio_inicio`),
  KEY `ctes_municipio_fim_foreign` (`municipio_fim`),
  KEY `ctes_municipio_tomador_foreign` (`municipio_tomador`),
  KEY `ctes_veiculo_id_foreign` (`veiculo_id`),
  KEY `ctes_filial_id_foreign` (`filial_id`),
  CONSTRAINT `ctes_destinatario_id_foreign` FOREIGN KEY (`destinatario_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `ctes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ctes_expedidor_id_foreign` FOREIGN KEY (`expedidor_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `ctes_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ctes_municipio_envio_foreign` FOREIGN KEY (`municipio_envio`) REFERENCES `cidades` (`id`),
  CONSTRAINT `ctes_municipio_fim_foreign` FOREIGN KEY (`municipio_fim`) REFERENCES `cidades` (`id`),
  CONSTRAINT `ctes_municipio_inicio_foreign` FOREIGN KEY (`municipio_inicio`) REFERENCES `cidades` (`id`),
  CONSTRAINT `ctes_municipio_tomador_foreign` FOREIGN KEY (`municipio_tomador`) REFERENCES `cidades` (`id`),
  CONSTRAINT `ctes_natureza_id_foreign` FOREIGN KEY (`natureza_id`) REFERENCES `natureza_operacaos` (`id`),
  CONSTRAINT `ctes_recebedor_id_foreign` FOREIGN KEY (`recebedor_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `ctes_remetente_id_foreign` FOREIGN KEY (`remetente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `ctes_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `ctes_veiculo_id_foreign` FOREIGN KEY (`veiculo_id`) REFERENCES `veiculos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ctes`
--

LOCK TABLES `ctes` WRITE;
/*!40000 ALTER TABLE `ctes` DISABLE KEYS */;
/*!40000 ALTER TABLE `ctes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cupom_desconto_ecommerces`
--

DROP TABLE IF EXISTS `cupom_desconto_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cupom_desconto_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `descricao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `valor_minimo_pedido` decimal(10,2) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `codigo` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('percentual','fixo') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cupom_desconto_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `cupom_desconto_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cupom_desconto_ecommerces`
--

LOCK TABLES `cupom_desconto_ecommerces` WRITE;
/*!40000 ALTER TABLE `cupom_desconto_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `cupom_desconto_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cupom_ecommerce_utilizados`
--

DROP TABLE IF EXISTS `cupom_ecommerce_utilizados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cupom_ecommerce_utilizados` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cupom_id` int unsigned NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cupom_ecommerce_utilizados_cupom_id_foreign` (`cupom_id`),
  KEY `cupom_ecommerce_utilizados_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `cupom_ecommerce_utilizados_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_ecommerces` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cupom_ecommerce_utilizados_cupom_id_foreign` FOREIGN KEY (`cupom_id`) REFERENCES `cupom_desconto_ecommerces` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cupom_ecommerce_utilizados`
--

LOCK TABLES `cupom_ecommerce_utilizados` WRITE;
/*!40000 ALTER TABLE `cupom_ecommerce_utilizados` DISABLE KEYS */;
/*!40000 ALTER TABLE `cupom_ecommerce_utilizados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `curtida_lojas`
--

DROP TABLE IF EXISTS `curtida_lojas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `curtida_lojas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `curtida_lojas_empresa_id_foreign` (`empresa_id`),
  KEY `curtida_lojas_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `curtida_lojas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `curtida_lojas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `curtida_lojas`
--

LOCK TABLES `curtida_lojas` WRITE;
/*!40000 ALTER TABLE `curtida_lojas` DISABLE KEYS */;
/*!40000 ALTER TABLE `curtida_lojas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `curtida_produto_ecommerces`
--

DROP TABLE IF EXISTS `curtida_produto_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `curtida_produto_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `curtida_produto_ecommerces_produto_id_foreign` (`produto_id`),
  KEY `curtida_produto_ecommerces_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `curtida_produto_ecommerces_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_ecommerces` (`id`) ON DELETE CASCADE,
  CONSTRAINT `curtida_produto_ecommerces_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_ecommerces` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `curtida_produto_ecommerces`
--

LOCK TABLES `curtida_produto_ecommerces` WRITE;
/*!40000 ALTER TABLE `curtida_produto_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `curtida_produto_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `delivery_config_galerias`
--

DROP TABLE IF EXISTS `delivery_config_galerias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery_config_galerias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `config_id` int unsigned NOT NULL,
  `imagem` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `delivery_config_galerias_config_id_foreign` (`config_id`),
  CONSTRAINT `delivery_config_galerias_config_id_foreign` FOREIGN KEY (`config_id`) REFERENCES `delivery_configs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery_config_galerias`
--

LOCK TABLES `delivery_config_galerias` WRITE;
/*!40000 ALTER TABLE `delivery_config_galerias` DISABLE KEYS */;
/*!40000 ALTER TABLE `delivery_config_galerias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `delivery_configs`
--

DROP TABLE IF EXISTS `delivery_configs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery_configs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cidade_id` int unsigned NOT NULL,
  `link_face` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_twiteer` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_google` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_instagram` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tempo_medio_entrega` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tempo_maximo_cancelamento` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_entrega` decimal(10,2) NOT NULL,
  `nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `longitude` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `politica_privacidade` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_km` decimal(10,2) NOT NULL,
  `valor_entrega_gratis` int NOT NULL,
  `maximo_km_entrega` int NOT NULL,
  `tipo_entrega` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usar_bairros` tinyint(1) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `notificacao_novo_pedido` tinyint(1) NOT NULL DEFAULT '1',
  `mercadopago_public_key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mercadopago_access_token` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `maximo_adicionais` int NOT NULL,
  `maximo_adicionais_pizza` int NOT NULL,
  `tipo_divisao_pizza` int NOT NULL,
  `maximo_sabores_pizza` int NOT NULL,
  `logo` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `one_signal_app_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `one_signal_key` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipos_pagamento` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '[]',
  `pedido_minimo` decimal(10,2) NOT NULL,
  `avaliacao_media` decimal(10,2) NOT NULL,
  `api_token` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `autenticacao_sms` tinyint(1) NOT NULL DEFAULT '0',
  `confirmacao_pedido_cliente` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `delivery_configs_empresa_id_foreign` (`empresa_id`),
  KEY `delivery_configs_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `delivery_configs_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidade_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `delivery_configs_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery_configs`
--

LOCK TABLES `delivery_configs` WRITE;
/*!40000 ALTER TABLE `delivery_configs` DISABLE KEYS */;
/*!40000 ALTER TABLE `delivery_configs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `despesa_ctes`
--

DROP TABLE IF EXISTS `despesa_ctes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `despesa_ctes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` int unsigned NOT NULL,
  `cte_id` int unsigned NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `descricao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `despesa_ctes_categoria_id_foreign` (`categoria_id`),
  KEY `despesa_ctes_cte_id_foreign` (`cte_id`),
  CONSTRAINT `despesa_ctes_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_despesa_ctes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `despesa_ctes_cte_id_foreign` FOREIGN KEY (`cte_id`) REFERENCES `ctes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `despesa_ctes`
--

LOCK TABLES `despesa_ctes` WRITE;
/*!40000 ALTER TABLE `despesa_ctes` DISABLE KEYS */;
/*!40000 ALTER TABLE `despesa_ctes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `destaque_deliveries`
--

DROP TABLE IF EXISTS `destaque_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `destaque_deliveries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned DEFAULT NULL,
  `produto_id` int unsigned DEFAULT NULL,
  `img` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `ordem` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `destaque_deliveries_empresa_id_foreign` (`empresa_id`),
  KEY `destaque_deliveries_produto_id_foreign` (`produto_id`),
  CONSTRAINT `destaque_deliveries_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `destaque_deliveries_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `destaque_deliveries`
--

LOCK TABLES `destaque_deliveries` WRITE;
/*!40000 ALTER TABLE `destaque_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `destaque_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `destaque_delivery_masters`
--

DROP TABLE IF EXISTS `destaque_delivery_masters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `destaque_delivery_masters` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `img` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `titulo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  `acao` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `destaque_delivery_masters`
--

LOCK TABLES `destaque_delivery_masters` WRITE;
/*!40000 ALTER TABLE `destaque_delivery_masters` DISABLE KEYS */;
/*!40000 ALTER TABLE `destaque_delivery_masters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `devolucaos`
--

DROP TABLE IF EXISTS `devolucaos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `devolucaos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `fornecedor_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `natureza_id` int unsigned NOT NULL,
  `transportadora_id` int unsigned DEFAULT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valor_integral` decimal(10,2) NOT NULL,
  `valor_devolvido` decimal(10,2) NOT NULL,
  `motivo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` int NOT NULL,
  `devolucao_parcial` tinyint(1) NOT NULL,
  `chave_nf_entrada` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nNf` int NOT NULL,
  `vFrete` decimal(10,2) NOT NULL,
  `vDesc` decimal(10,2) NOT NULL,
  `chave_gerada` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_gerado` int NOT NULL,
  `tipo` int NOT NULL,
  `sequencia_cce` int NOT NULL DEFAULT '0',
  `transportadora_nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `transportadora_cidade` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `transportadora_uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `transportadora_cpf_cnpj` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `transportadora_ie` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `transportadora_endereco` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `frete_quantidade` decimal(6,2) NOT NULL DEFAULT '0.00',
  `frete_especie` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `frete_marca` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `frete_numero` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `frete_tipo` int NOT NULL DEFAULT '0',
  `veiculo_placa` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `veiculo_uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `frete_peso_bruto` decimal(10,3) NOT NULL DEFAULT '0.000',
  `frete_peso_liquido` decimal(10,3) NOT NULL DEFAULT '0.000',
  `despesa_acessorias` decimal(10,2) NOT NULL DEFAULT '0.00',
  `altera_manual` tinyint(1) NOT NULL DEFAULT '0',
  `vbc_manual` decimal(10,2) NOT NULL DEFAULT '0.00',
  `filial_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `devolucaos_empresa_id_foreign` (`empresa_id`),
  KEY `devolucaos_fornecedor_id_foreign` (`fornecedor_id`),
  KEY `devolucaos_usuario_id_foreign` (`usuario_id`),
  KEY `devolucaos_natureza_id_foreign` (`natureza_id`),
  KEY `devolucaos_transportadora_id_foreign` (`transportadora_id`),
  KEY `devolucaos_filial_id_foreign` (`filial_id`),
  CONSTRAINT `devolucaos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `devolucaos_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `devolucaos_fornecedor_id_foreign` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedors` (`id`),
  CONSTRAINT `devolucaos_natureza_id_foreign` FOREIGN KEY (`natureza_id`) REFERENCES `natureza_operacaos` (`id`),
  CONSTRAINT `devolucaos_transportadora_id_foreign` FOREIGN KEY (`transportadora_id`) REFERENCES `transportadoras` (`id`),
  CONSTRAINT `devolucaos_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `devolucaos`
--

LOCK TABLES `devolucaos` WRITE;
/*!40000 ALTER TABLE `devolucaos` DISABLE KEYS */;
/*!40000 ALTER TABLE `devolucaos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `divisao_grades`
--

DROP TABLE IF EXISTS `divisao_grades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `divisao_grades` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `sub_divisao` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `divisao_grades_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `divisao_grades_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `divisao_grades`
--

LOCK TABLES `divisao_grades` WRITE;
/*!40000 ALTER TABLE `divisao_grades` DISABLE KEYS */;
/*!40000 ALTER TABLE `divisao_grades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dre_categorias`
--

DROP TABLE IF EXISTS `dre_categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dre_categorias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dre_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dre_categorias_dre_id_foreign` (`dre_id`),
  CONSTRAINT `dre_categorias_dre_id_foreign` FOREIGN KEY (`dre_id`) REFERENCES `dres` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dre_categorias`
--

LOCK TABLES `dre_categorias` WRITE;
/*!40000 ALTER TABLE `dre_categorias` DISABLE KEYS */;
/*!40000 ALTER TABLE `dre_categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dres`
--

DROP TABLE IF EXISTS `dres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dres` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `inicio` date NOT NULL,
  `fim` date NOT NULL,
  `observacao` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  `percentual_imposto` decimal(5,2) NOT NULL DEFAULT '0.00',
  `lucro_prejuizo` decimal(12,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dres_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `dres_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dres`
--

LOCK TABLES `dres` WRITE;
/*!40000 ALTER TABLE `dres` DISABLE KEYS */;
/*!40000 ALTER TABLE `dres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_configs`
--

DROP TABLE IF EXISTS `email_configs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_configs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `host` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `senha` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `porta` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cripitografia` enum('ssl','tls') COLLATE utf8mb4_unicode_ci NOT NULL,
  `smtp_auth` tinyint(1) NOT NULL,
  `smtp_debug` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `email_configs_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `email_configs_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_configs`
--

LOCK TABLES `email_configs` WRITE;
/*!40000 ALTER TABLE `email_configs` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_configs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empresa_contratos`
--

DROP TABLE IF EXISTS `empresa_contratos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa_contratos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `cpf_cnpj` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `empresa_contratos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `empresa_contratos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresa_contratos`
--

LOCK TABLES `empresa_contratos` WRITE;
/*!40000 ALTER TABLE `empresa_contratos` DISABLE KEYS */;
/*!40000 ALTER TABLE `empresa_contratos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empresa_logadas`
--

DROP TABLE IF EXISTS `empresa_logadas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa_logadas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `total` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresa_logadas`
--

LOCK TABLES `empresa_logadas` WRITE;
/*!40000 ALTER TABLE `empresa_logadas` DISABLE KEYS */;
/*!40000 ALTER TABLE `empresa_logadas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empresas`
--

DROP TABLE IF EXISTS `empresas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_fantasia` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permissao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `tipo_representante` tinyint(1) NOT NULL DEFAULT '0',
  `tipo_contador` tinyint(1) NOT NULL DEFAULT '0',
  `perfil_id` int NOT NULL DEFAULT '0',
  `mensagem_bloqueio` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `info_contador` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `contador_id` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresas`
--

LOCK TABLES `empresas` WRITE;
/*!40000 ALTER TABLE `empresas` DISABLE KEYS */;
INSERT INTO `empresas` VALUES (1,'Slym','','Aldo ribas','00000000000','master@master.com','190','Centro','Jaguariaiva','','',1,0,0,0,'','',0,'2023-08-23 12:55:32','2023-08-23 12:55:32');
/*!40000 ALTER TABLE `empresas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `endereco_deliveries`
--

DROP TABLE IF EXISTS `endereco_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `endereco_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cliente_id` int unsigned NOT NULL,
  `cidade_id` int unsigned NOT NULL,
  `rua` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro_id` int NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `longitude` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('casa','trabalho') COLLATE utf8mb4_unicode_ci NOT NULL,
  `principal` tinyint(1) NOT NULL,
  `padrao` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `endereco_deliveries_cliente_id_foreign` (`cliente_id`),
  KEY `endereco_deliveries_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `endereco_deliveries_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidade_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `endereco_deliveries_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `endereco_deliveries`
--

LOCK TABLES `endereco_deliveries` WRITE;
/*!40000 ALTER TABLE `endereco_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `endereco_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `endereco_ecommerces`
--

DROP TABLE IF EXISTS `endereco_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `endereco_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cliente_id` int unsigned NOT NULL,
  `rua` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `complemento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `endereco_ecommerces_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `endereco_ecommerces_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_ecommerces` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `endereco_ecommerces`
--

LOCK TABLES `endereco_ecommerces` WRITE;
/*!40000 ALTER TABLE `endereco_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `endereco_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `erro_logs`
--

DROP TABLE IF EXISTS `erro_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `erro_logs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `arquivo` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `linha` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `erro` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `erro_logs_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `erro_logs_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `erro_logs`
--

LOCK TABLES `erro_logs` WRITE;
/*!40000 ALTER TABLE `erro_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `erro_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `escritorio_contabils`
--

DROP TABLE IF EXISTS `escritorio_contabils`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `escritorio_contabils` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `razao_social` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_fantasia` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj` varchar(19) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ie` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logradouro` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_sieg` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `envio_automatico_xml_contador` tinyint(1) NOT NULL DEFAULT '0',
  `cidade_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `escritorio_contabils_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `escritorio_contabils_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `escritorio_contabils`
--

LOCK TABLES `escritorio_contabils` WRITE;
/*!40000 ALTER TABLE `escritorio_contabils` DISABLE KEYS */;
/*!40000 ALTER TABLE `escritorio_contabils` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estoques`
--

DROP TABLE IF EXISTS `estoques`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estoques` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `valor_compra` decimal(10,2) NOT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `estoques_empresa_id_foreign` (`empresa_id`),
  KEY `estoques_produto_id_foreign` (`produto_id`),
  KEY `estoques_filial_id_foreign` (`filial_id`),
  CONSTRAINT `estoques_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `estoques_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `estoques_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estoques`
--

LOCK TABLES `estoques` WRITE;
/*!40000 ALTER TABLE `estoques` DISABLE KEYS */;
/*!40000 ALTER TABLE `estoques` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etiquetas`
--

DROP TABLE IF EXISTS `etiquetas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `etiquetas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned DEFAULT NULL,
  `altura` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `largura` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `etiquestas_por_linha` int NOT NULL,
  `distancia_etiquetas_lateral` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `distancia_etiquetas_topo` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantidade_etiquetas` int NOT NULL,
  `tamanho_fonte` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tamanho_codigo_barras` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_empresa` tinyint(1) NOT NULL,
  `nome_produto` tinyint(1) NOT NULL,
  `valor_produto` tinyint(1) NOT NULL,
  `codigo_produto` tinyint(1) NOT NULL,
  `codigo_barras_numerico` tinyint(1) NOT NULL,
  `tipo` enum('simples','gondola') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `etiquetas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `etiquetas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etiquetas`
--

LOCK TABLES `etiquetas` WRITE;
/*!40000 ALTER TABLE `etiquetas` DISABLE KEYS */;
/*!40000 ALTER TABLE `etiquetas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento_funcionarios`
--

DROP TABLE IF EXISTS `evento_funcionarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento_funcionarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `evento_id` int unsigned NOT NULL,
  `funcionario_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `evento_funcionarios_evento_id_foreign` (`evento_id`),
  KEY `evento_funcionarios_funcionario_id_foreign` (`funcionario_id`),
  CONSTRAINT `evento_funcionarios_evento_id_foreign` FOREIGN KEY (`evento_id`) REFERENCES `eventos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `evento_funcionarios_funcionario_id_foreign` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento_funcionarios`
--

LOCK TABLES `evento_funcionarios` WRITE;
/*!40000 ALTER TABLE `evento_funcionarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `evento_funcionarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento_salarios`
--

DROP TABLE IF EXISTS `evento_salarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento_salarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('semanal','mensal','anual') COLLATE utf8mb4_unicode_ci NOT NULL,
  `metodo` enum('informado','fixo') COLLATE utf8mb4_unicode_ci NOT NULL,
  `condicao` enum('soma','diminui') COLLATE utf8mb4_unicode_ci NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `evento_salarios_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `evento_salarios_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento_salarios`
--

LOCK TABLES `evento_salarios` WRITE;
/*!40000 ALTER TABLE `evento_salarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `evento_salarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos`
--

DROP TABLE IF EXISTS `eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logradouro` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `inicio` date NOT NULL,
  `fim` date NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `eventos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `eventos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos`
--

LOCK TABLES `eventos` WRITE;
/*!40000 ALTER TABLE `eventos` DISABLE KEYS */;
/*!40000 ALTER TABLE `eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fatura_ctes`
--

DROP TABLE IF EXISTS `fatura_ctes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fatura_ctes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `numero_fatura` int NOT NULL,
  `vencimento` date NOT NULL,
  `valor_total` decimal(10,2) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `remetente_id` int unsigned NOT NULL,
  `observacao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fatura_ctes_empresa_id_foreign` (`empresa_id`),
  KEY `fatura_ctes_remetente_id_foreign` (`remetente_id`),
  CONSTRAINT `fatura_ctes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fatura_ctes_remetente_id_foreign` FOREIGN KEY (`remetente_id`) REFERENCES `clientes` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fatura_ctes`
--

LOCK TABLES `fatura_ctes` WRITE;
/*!40000 ALTER TABLE `fatura_ctes` DISABLE KEYS */;
/*!40000 ALTER TABLE `fatura_ctes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fatura_doc_ctes`
--

DROP TABLE IF EXISTS `fatura_doc_ctes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fatura_doc_ctes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `fatura_id` int unsigned NOT NULL,
  `cte_id` int unsigned NOT NULL,
  `unidade` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cte_numero` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `chave_nfe` varchar(44) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valor_mercadoria` decimal(10,2) NOT NULL,
  `peso` decimal(10,2) NOT NULL,
  `frete` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fatura_doc_ctes_fatura_id_foreign` (`fatura_id`),
  KEY `fatura_doc_ctes_cte_id_foreign` (`cte_id`),
  CONSTRAINT `fatura_doc_ctes_cte_id_foreign` FOREIGN KEY (`cte_id`) REFERENCES `ctes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fatura_doc_ctes_fatura_id_foreign` FOREIGN KEY (`fatura_id`) REFERENCES `fatura_ctes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fatura_doc_ctes`
--

LOCK TABLES `fatura_doc_ctes` WRITE;
/*!40000 ALTER TABLE `fatura_doc_ctes` DISABLE KEYS */;
/*!40000 ALTER TABLE `fatura_doc_ctes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fatura_frente_caixas`
--

DROP TABLE IF EXISTS `fatura_frente_caixas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fatura_frente_caixas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `venda_caixa_id` int unsigned NOT NULL,
  `valor` decimal(16,7) NOT NULL,
  `forma_pagamento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entrada` tinyint(1) NOT NULL DEFAULT '0',
  `data_vencimento` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fatura_frente_caixas_venda_caixa_id_foreign` (`venda_caixa_id`),
  CONSTRAINT `fatura_frente_caixas_venda_caixa_id_foreign` FOREIGN KEY (`venda_caixa_id`) REFERENCES `venda_caixas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fatura_frente_caixas`
--

LOCK TABLES `fatura_frente_caixas` WRITE;
/*!40000 ALTER TABLE `fatura_frente_caixas` DISABLE KEYS */;
/*!40000 ALTER TABLE `fatura_frente_caixas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fatura_orcamentos`
--

DROP TABLE IF EXISTS `fatura_orcamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fatura_orcamentos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `orcamento_id` int unsigned DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `vencimento` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fatura_orcamentos_empresa_id_foreign` (`empresa_id`),
  KEY `fatura_orcamentos_orcamento_id_foreign` (`orcamento_id`),
  CONSTRAINT `fatura_orcamentos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fatura_orcamentos_orcamento_id_foreign` FOREIGN KEY (`orcamento_id`) REFERENCES `orcamentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fatura_orcamentos`
--

LOCK TABLES `fatura_orcamentos` WRITE;
/*!40000 ALTER TABLE `fatura_orcamentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `fatura_orcamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `filials`
--

DROP TABLE IF EXISTS `filials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `filials` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `descricao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `razao_social` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_fantasia` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj` varchar(19) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ie` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logradouro` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `complemento` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pais` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `municipio` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codPais` int NOT NULL,
  `codMun` int NOT NULL,
  `UF` char(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nat_op_padrao` int DEFAULT NULL,
  `ambiente` int NOT NULL,
  `cUF` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_serie_nfe` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_serie_nfce` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_serie_cte` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_serie_mdfe` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ultimo_numero_nfe` int NOT NULL,
  `ultimo_numero_nfce` int NOT NULL,
  `ultimo_numero_cte` int NOT NULL,
  `ultimo_numero_mdfe` int NOT NULL,
  `csc` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `csc_id` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `inscricao_municipal` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `aut_xml` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `arquivo_certificado` blob,
  `senha_certificado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `filials_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `filials_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filials`
--

LOCK TABLES `filials` WRITE;
/*!40000 ALTER TABLE `filials` DISABLE KEYS */;
/*!40000 ALTER TABLE `filials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `financeiro_indeterminados`
--

DROP TABLE IF EXISTS `financeiro_indeterminados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `financeiro_indeterminados` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `data_pagamento` date NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `financeiro_indeterminados_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `financeiro_indeterminados_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `financeiro_indeterminados`
--

LOCK TABLES `financeiro_indeterminados` WRITE;
/*!40000 ALTER TABLE `financeiro_indeterminados` DISABLE KEYS */;
/*!40000 ALTER TABLE `financeiro_indeterminados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `financeiro_representantes`
--

DROP TABLE IF EXISTS `financeiro_representantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `financeiro_representantes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `representante_empresa_id` int unsigned NOT NULL,
  `forma_pagamento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(8,2) NOT NULL,
  `pagamento_comissao` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `financeiro_representantes_representante_empresa_id_foreign` (`representante_empresa_id`),
  CONSTRAINT `financeiro_representantes_representante_empresa_id_foreign` FOREIGN KEY (`representante_empresa_id`) REFERENCES `representante_empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `financeiro_representantes`
--

LOCK TABLES `financeiro_representantes` WRITE;
/*!40000 ALTER TABLE `financeiro_representantes` DISABLE KEYS */;
/*!40000 ALTER TABLE `financeiro_representantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forma_pagamentos`
--

DROP TABLE IF EXISTS `forma_pagamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `forma_pagamentos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned DEFAULT NULL,
  `nome` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `chave` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `taxa` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tipo_taxa` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'perc',
  `prazo_dias` int NOT NULL,
  `status` tinyint(1) NOT NULL,
  `infos` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `forma_pagamentos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `forma_pagamentos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forma_pagamentos`
--

LOCK TABLES `forma_pagamentos` WRITE;
/*!40000 ALTER TABLE `forma_pagamentos` DISABLE KEYS */;
INSERT INTO `forma_pagamentos` VALUES (1,1,'A vista','a_vista',0.00,'perc',0,1,'','2023-08-23 12:55:32','2023-08-23 12:55:32'),(2,1,'30 dias','30_dias',0.00,'perc',30,1,'','2023-08-23 12:55:32','2023-08-23 12:55:32'),(3,1,'Personalizado','personalizado',0.00,'perc',0,1,'','2023-08-23 12:55:32','2023-08-23 12:55:32'),(4,1,'Conta crediario','conta_crediario',0.00,'perc',0,1,'','2023-08-23 12:55:32','2023-08-23 12:55:32');
/*!40000 ALTER TABLE `forma_pagamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fornecedors`
--

DROP TABLE IF EXISTS `fornecedors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fornecedors` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `razao_social` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_fantasia` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf_cnpj` varchar(19) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ie_rg` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `complemento` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `celular` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '00 00000 0000',
  `email` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pix` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tipo_pix` enum('cpf','cnpj','email','telefone','chave aleatória') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cpf',
  `cidade_id` int unsigned NOT NULL,
  `contribuinte` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fornecedors_empresa_id_foreign` (`empresa_id`),
  KEY `fornecedors_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `fornecedors_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidades` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fornecedors_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fornecedors`
--

LOCK TABLES `fornecedors` WRITE;
/*!40000 ALTER TABLE `fornecedors` DISABLE KEYS */;
/*!40000 ALTER TABLE `fornecedors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fretes`
--

DROP TABLE IF EXISTS `fretes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fretes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `placa` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `tipo` int NOT NULL,
  `qtdVolumes` int NOT NULL,
  `numeracaoVolumes` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `especie` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `peso_liquido` decimal(8,3) NOT NULL,
  `peso_bruto` decimal(8,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fretes`
--

LOCK TABLES `fretes` WRITE;
/*!40000 ALTER TABLE `fretes` DISABLE KEYS */;
/*!40000 ALTER TABLE `fretes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionamento_deliveries`
--

DROP TABLE IF EXISTS `funcionamento_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionamento_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `ativo` tinyint(1) NOT NULL,
  `dia` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `inicio_expediente` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fim_expediente` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `funcionamento_deliveries_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `funcionamento_deliveries_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionamento_deliveries`
--

LOCK TABLES `funcionamento_deliveries` WRITE;
/*!40000 ALTER TABLE `funcionamento_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `funcionamento_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionario_eventos`
--

DROP TABLE IF EXISTS `funcionario_eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionario_eventos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `evento_id` int unsigned NOT NULL,
  `funcionario_id` int unsigned NOT NULL,
  `condicao` enum('soma','diminui') COLLATE utf8mb4_unicode_ci NOT NULL,
  `metodo` enum('informado','fixo') COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `funcionario_eventos_evento_id_foreign` (`evento_id`),
  KEY `funcionario_eventos_funcionario_id_foreign` (`funcionario_id`),
  CONSTRAINT `funcionario_eventos_evento_id_foreign` FOREIGN KEY (`evento_id`) REFERENCES `evento_salarios` (`id`) ON DELETE CASCADE,
  CONSTRAINT `funcionario_eventos_funcionario_id_foreign` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario_eventos`
--

LOCK TABLES `funcionario_eventos` WRITE;
/*!40000 ALTER TABLE `funcionario_eventos` DISABLE KEYS */;
/*!40000 ALTER TABLE `funcionario_eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionario_os`
--

DROP TABLE IF EXISTS `funcionario_os`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionario_os` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int unsigned NOT NULL,
  `ordem_servico_id` int unsigned NOT NULL,
  `funcionario_id` int unsigned NOT NULL,
  `funcao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `funcionario_os_usuario_id_foreign` (`usuario_id`),
  KEY `funcionario_os_ordem_servico_id_foreign` (`ordem_servico_id`),
  KEY `funcionario_os_funcionario_id_foreign` (`funcionario_id`),
  CONSTRAINT `funcionario_os_funcionario_id_foreign` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`),
  CONSTRAINT `funcionario_os_ordem_servico_id_foreign` FOREIGN KEY (`ordem_servico_id`) REFERENCES `ordem_servicos` (`id`),
  CONSTRAINT `funcionario_os_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario_os`
--

LOCK TABLES `funcionario_os` WRITE;
/*!40000 ALTER TABLE `funcionario_os` DISABLE KEYS */;
/*!40000 ALTER TABLE `funcionario_os` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionarios`
--

DROP TABLE IF EXISTS `funcionarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `usuario_id` int unsigned DEFAULT NULL,
  `percentual_comissao` decimal(6,2) NOT NULL DEFAULT '0.00',
  `salario` decimal(10,2) NOT NULL DEFAULT '0.00',
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '000.000.000-00',
  `rg` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `celular` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '00 00000 0000',
  `email` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'null',
  `data_registro` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `funcionarios_empresa_id_foreign` (`empresa_id`),
  KEY `funcionarios_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `funcionarios_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `funcionarios_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionarios`
--

LOCK TABLES `funcionarios` WRITE;
/*!40000 ALTER TABLE `funcionarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `funcionarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grupo_clientes`
--

DROP TABLE IF EXISTS `grupo_clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grupo_clientes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `grupo_clientes_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `grupo_clientes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupo_clientes`
--

LOCK TABLES `grupo_clientes` WRITE;
/*!40000 ALTER TABLE `grupo_clientes` DISABLE KEYS */;
/*!40000 ALTER TABLE `grupo_clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `i_b_p_ts`
--

DROP TABLE IF EXISTS `i_b_p_ts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_b_p_ts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `versao` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `i_b_p_ts`
--

LOCK TABLES `i_b_p_ts` WRITE;
/*!40000 ALTER TABLE `i_b_p_ts` DISABLE KEYS */;
/*!40000 ALTER TABLE `i_b_p_ts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ifood_configs`
--

DROP TABLE IF EXISTS `ifood_configs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ifood_configs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `clientId` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `clientSecret` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `grantType` enum('authorization_code','client_credentials','refresh_token') COLLATE utf8mb4_unicode_ci NOT NULL,
  `userCode` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `authorizationCode` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `authorizationCodeVerifier` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `verificationUrlComplete` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `accessToken` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `refreshToken` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `merchantId` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catalogId` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ifood_configs_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `ifood_configs_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ifood_configs`
--

LOCK TABLES `ifood_configs` WRITE;
/*!40000 ALTER TABLE `ifood_configs` DISABLE KEYS */;
/*!40000 ALTER TABLE `ifood_configs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `imagem_produto_ecommerces`
--

DROP TABLE IF EXISTS `imagem_produto_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `imagem_produto_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `img` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `imagem_produto_ecommerces_produto_id_foreign` (`produto_id`),
  CONSTRAINT `imagem_produto_ecommerces_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_ecommerces` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imagem_produto_ecommerces`
--

LOCK TABLES `imagem_produto_ecommerces` WRITE;
/*!40000 ALTER TABLE `imagem_produto_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `imagem_produto_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `imagens_produto_deliveries`
--

DROP TABLE IF EXISTS `imagens_produto_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `imagens_produto_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `path` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `imagens_produto_deliveries_produto_id_foreign` (`produto_id`),
  CONSTRAINT `imagens_produto_deliveries_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imagens_produto_deliveries`
--

LOCK TABLES `imagens_produto_deliveries` WRITE;
/*!40000 ALTER TABLE `imagens_produto_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `imagens_produto_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `impressao_pedidos`
--

DROP TABLE IF EXISTS `impressao_pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `impressao_pedidos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `impressora_id` int NOT NULL,
  `produto_id` int NOT NULL,
  `pedido_id` int NOT NULL,
  `quantidade_item` decimal(10,2) NOT NULL,
  `valor_total` decimal(10,2) NOT NULL,
  `tabela` enum('pedidos','delivery') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pedidos',
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `impressao_pedidos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `impressao_pedidos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `impressao_pedidos`
--

LOCK TABLES `impressao_pedidos` WRITE;
/*!40000 ALTER TABLE `impressao_pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `impressao_pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `impressoras`
--

DROP TABLE IF EXISTS `impressoras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `impressoras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `descricao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `porta` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `padrao` tinyint(1) NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `impressoras_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `impressoras_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `impressoras`
--

LOCK TABLES `impressoras` WRITE;
/*!40000 ALTER TABLE `impressoras` DISABLE KEYS */;
/*!40000 ALTER TABLE `impressoras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `info_descargas`
--

DROP TABLE IF EXISTS `info_descargas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `info_descargas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mdfe_id` int unsigned NOT NULL,
  `cidade_id` int unsigned NOT NULL,
  `tp_unid_transp` int NOT NULL,
  `id_unid_transp` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantidade_rateio` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `info_descargas_mdfe_id_foreign` (`mdfe_id`),
  KEY `info_descargas_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `info_descargas_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidades` (`id`) ON DELETE CASCADE,
  CONSTRAINT `info_descargas_mdfe_id_foreign` FOREIGN KEY (`mdfe_id`) REFERENCES `mdves` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `info_descargas`
--

LOCK TABLES `info_descargas` WRITE;
/*!40000 ALTER TABLE `info_descargas` DISABLE KEYS */;
/*!40000 ALTER TABLE `info_descargas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `informativo_ecommerces`
--

DROP TABLE IF EXISTS `informativo_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `informativo_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `informativo_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `informativo_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `informativo_ecommerces`
--

LOCK TABLES `informativo_ecommerces` WRITE;
/*!40000 ALTER TABLE `informativo_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `informativo_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios`
--

DROP TABLE IF EXISTS `inventarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `inicio` date NOT NULL,
  `fim` date NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `referencia` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `inventarios_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios`
--

LOCK TABLES `inventarios` WRITE;
/*!40000 ALTER TABLE `inventarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_agendamentos`
--

DROP TABLE IF EXISTS `item_agendamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_agendamentos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `servico_id` int unsigned NOT NULL,
  `agendamento_id` int unsigned NOT NULL,
  `quantidade` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_agendamentos_servico_id_foreign` (`servico_id`),
  KEY `item_agendamentos_agendamento_id_foreign` (`agendamento_id`),
  CONSTRAINT `item_agendamentos_agendamento_id_foreign` FOREIGN KEY (`agendamento_id`) REFERENCES `agendamentos` (`id`),
  CONSTRAINT `item_agendamentos_servico_id_foreign` FOREIGN KEY (`servico_id`) REFERENCES `servicos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_agendamentos`
--

LOCK TABLES `item_agendamentos` WRITE;
/*!40000 ALTER TABLE `item_agendamentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_agendamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_compras`
--

DROP TABLE IF EXISTS `item_compras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_compras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `compra_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `quantidade` decimal(16,7) NOT NULL,
  `valor_unitario` decimal(16,7) NOT NULL,
  `unidade_compra` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `validade` date DEFAULT NULL,
  `cfop_entrada` varchar(4) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `codigo_siad` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_compras_compra_id_foreign` (`compra_id`),
  KEY `item_compras_produto_id_foreign` (`produto_id`),
  CONSTRAINT `item_compras_compra_id_foreign` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`),
  CONSTRAINT `item_compras_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_compras`
--

LOCK TABLES `item_compras` WRITE;
/*!40000 ALTER TABLE `item_compras` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_compras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_cotacaos`
--

DROP TABLE IF EXISTS `item_cotacaos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_cotacaos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cotacao_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `quantidade` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_cotacaos_cotacao_id_foreign` (`cotacao_id`),
  KEY `item_cotacaos_produto_id_foreign` (`produto_id`),
  CONSTRAINT `item_cotacaos_cotacao_id_foreign` FOREIGN KEY (`cotacao_id`) REFERENCES `cotacaos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_cotacaos_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_cotacaos`
--

LOCK TABLES `item_cotacaos` WRITE;
/*!40000 ALTER TABLE `item_cotacaos` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_cotacaos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_devolucaos`
--

DROP TABLE IF EXISTS `item_devolucaos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_devolucaos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cod` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ncm` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cfop` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codBarras` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_unit` decimal(14,4) NOT NULL,
  `quantidade` decimal(10,4) NOT NULL,
  `item_parcial` tinyint(1) NOT NULL,
  `unidade_medida` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cst_csosn` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cst_pis` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cst_cofins` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cst_ipi` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `perc_icms` decimal(8,2) NOT NULL,
  `perc_pis` decimal(8,2) NOT NULL,
  `perc_cofins` decimal(8,2) NOT NULL,
  `perc_ipi` decimal(8,2) NOT NULL,
  `pRedBC` decimal(10,4) NOT NULL,
  `vBCSTRet` decimal(8,2) NOT NULL DEFAULT '0.00',
  `vFrete` decimal(8,2) NOT NULL DEFAULT '0.00',
  `devolucao_id` int unsigned NOT NULL,
  `modBCST` decimal(8,2) NOT NULL,
  `vBCST` decimal(8,2) NOT NULL,
  `pICMSST` decimal(8,2) NOT NULL,
  `vICMSST` decimal(8,2) NOT NULL,
  `pMVAST` decimal(8,2) NOT NULL,
  `orig` int NOT NULL,
  `pST` decimal(10,2) NOT NULL,
  `vICMSSubstituto` decimal(10,2) NOT NULL,
  `vICMSSTRet` decimal(10,2) NOT NULL,
  `codigo_anp` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `descricao_anp` varchar(95) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `perc_glp` decimal(5,2) NOT NULL DEFAULT '0.00',
  `perc_gnn` decimal(5,2) NOT NULL DEFAULT '0.00',
  `perc_gni` decimal(5,2) NOT NULL DEFAULT '0.00',
  `uf_cons` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor_partida` decimal(10,2) NOT NULL DEFAULT '0.00',
  `unidade_tributavel` varchar(4) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `quantidade_tributavel` decimal(10,2) NOT NULL DEFAULT '0.00',
  `vbc_manual` decimal(10,4) NOT NULL,
  `vicms_manual` decimal(10,4) NOT NULL,
  `vpis_manual` decimal(10,4) NOT NULL,
  `vcofins_manual` decimal(10,4) NOT NULL,
  `vipi_manual` decimal(10,4) NOT NULL,
  `cest` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_devolucaos_devolucao_id_foreign` (`devolucao_id`),
  CONSTRAINT `item_devolucaos_devolucao_id_foreign` FOREIGN KEY (`devolucao_id`) REFERENCES `devolucaos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_devolucaos`
--

LOCK TABLES `item_devolucaos` WRITE;
/*!40000 ALTER TABLE `item_devolucaos` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_devolucaos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_dves`
--

DROP TABLE IF EXISTS `item_dves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_dves` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `numero_nfe` int NOT NULL,
  `produto_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_dves_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `item_dves_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_dves`
--

LOCK TABLES `item_dves` WRITE;
/*!40000 ALTER TABLE `item_dves` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_dves` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_i_b_t_es`
--

DROP TABLE IF EXISTS `item_i_b_t_es`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_i_b_t_es` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ibte_id` int unsigned NOT NULL,
  `codigo` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nacional_federal` decimal(5,2) NOT NULL,
  `importado_federal` decimal(5,2) NOT NULL,
  `estadual` decimal(5,2) NOT NULL,
  `municipal` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_i_b_t_es_ibte_id_foreign` (`ibte_id`),
  CONSTRAINT `item_i_b_t_es_ibte_id_foreign` FOREIGN KEY (`ibte_id`) REFERENCES `i_b_p_ts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_i_b_t_es`
--

LOCK TABLES `item_i_b_t_es` WRITE;
/*!40000 ALTER TABLE `item_i_b_t_es` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_i_b_t_es` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_inventarios`
--

DROP TABLE IF EXISTS `item_inventarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_inventarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `inventario_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `quantidade` decimal(10,2) NOT NULL,
  `observacao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_inventarios_inventario_id_foreign` (`inventario_id`),
  KEY `item_inventarios_produto_id_foreign` (`produto_id`),
  KEY `item_inventarios_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `item_inventarios_inventario_id_foreign` FOREIGN KEY (`inventario_id`) REFERENCES `inventarios` (`id`),
  CONSTRAINT `item_inventarios_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  CONSTRAINT `item_inventarios_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_inventarios`
--

LOCK TABLES `item_inventarios` WRITE;
/*!40000 ALTER TABLE `item_inventarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_inventarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_locacao_disponibilidades`
--

DROP TABLE IF EXISTS `item_locacao_disponibilidades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_locacao_disponibilidades` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `data` date NOT NULL,
  `locacao_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_locacao_disponibilidades_produto_id_foreign` (`produto_id`),
  CONSTRAINT `item_locacao_disponibilidades_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_locacao_disponibilidades`
--

LOCK TABLES `item_locacao_disponibilidades` WRITE;
/*!40000 ALTER TABLE `item_locacao_disponibilidades` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_locacao_disponibilidades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_locacaos`
--

DROP TABLE IF EXISTS `item_locacaos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_locacaos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `locacao_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `observacao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_locacaos_locacao_id_foreign` (`locacao_id`),
  KEY `item_locacaos_produto_id_foreign` (`produto_id`),
  CONSTRAINT `item_locacaos_locacao_id_foreign` FOREIGN KEY (`locacao_id`) REFERENCES `locacaos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_locacaos_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_locacaos`
--

LOCK TABLES `item_locacaos` WRITE;
/*!40000 ALTER TABLE `item_locacaos` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_locacaos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_orcamentos`
--

DROP TABLE IF EXISTS `item_orcamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_orcamentos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `orcamento_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `quantidade` decimal(16,7) NOT NULL,
  `valor` decimal(16,7) NOT NULL,
  `altura` decimal(10,2) DEFAULT NULL,
  `largura` decimal(10,2) DEFAULT NULL,
  `profundidade` decimal(10,2) DEFAULT NULL,
  `acrescimo_perca` decimal(10,2) DEFAULT NULL,
  `esquerda` decimal(10,2) DEFAULT NULL,
  `direita` decimal(10,2) DEFAULT NULL,
  `inferior` decimal(10,2) DEFAULT NULL,
  `superior` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_orcamentos_orcamento_id_foreign` (`orcamento_id`),
  KEY `item_orcamentos_produto_id_foreign` (`produto_id`),
  CONSTRAINT `item_orcamentos_orcamento_id_foreign` FOREIGN KEY (`orcamento_id`) REFERENCES `orcamentos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_orcamentos_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_orcamentos`
--

LOCK TABLES `item_orcamentos` WRITE;
/*!40000 ALTER TABLE `item_orcamentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_orcamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pack_produto_deliveries`
--

DROP TABLE IF EXISTS `item_pack_produto_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pack_produto_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_delivery_id` int unsigned DEFAULT NULL,
  `pack_id` int unsigned DEFAULT NULL,
  `quantidade` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pack_produto_deliveries_produto_delivery_id_foreign` (`produto_delivery_id`),
  KEY `item_pack_produto_deliveries_pack_id_foreign` (`pack_id`),
  CONSTRAINT `item_pack_produto_deliveries_pack_id_foreign` FOREIGN KEY (`pack_id`) REFERENCES `pack_produto_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pack_produto_deliveries_produto_delivery_id_foreign` FOREIGN KEY (`produto_delivery_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pack_produto_deliveries`
--

LOCK TABLES `item_pack_produto_deliveries` WRITE;
/*!40000 ALTER TABLE `item_pack_produto_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pack_produto_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido_complemento_deliveries`
--

DROP TABLE IF EXISTS `item_pedido_complemento_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido_complemento_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_pedido_id` int unsigned NOT NULL,
  `complemento_id` int unsigned NOT NULL,
  `quantidade` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pedido_complemento_deliveries_item_pedido_id_foreign` (`item_pedido_id`),
  KEY `item_pedido_complemento_deliveries_complemento_id_foreign` (`complemento_id`),
  CONSTRAINT `item_pedido_complemento_deliveries_complemento_id_foreign` FOREIGN KEY (`complemento_id`) REFERENCES `complemento_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_complemento_deliveries_item_pedido_id_foreign` FOREIGN KEY (`item_pedido_id`) REFERENCES `item_pedido_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido_complemento_deliveries`
--

LOCK TABLES `item_pedido_complemento_deliveries` WRITE;
/*!40000 ALTER TABLE `item_pedido_complemento_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedido_complemento_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido_complemento_locals`
--

DROP TABLE IF EXISTS `item_pedido_complemento_locals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido_complemento_locals` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_pedido` int unsigned NOT NULL,
  `complemento_id` int unsigned NOT NULL,
  `quantidade` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pedido_complemento_locals_item_pedido_foreign` (`item_pedido`),
  KEY `item_pedido_complemento_locals_complemento_id_foreign` (`complemento_id`),
  CONSTRAINT `item_pedido_complemento_locals_complemento_id_foreign` FOREIGN KEY (`complemento_id`) REFERENCES `complemento_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_complemento_locals_item_pedido_foreign` FOREIGN KEY (`item_pedido`) REFERENCES `item_pedidos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido_complemento_locals`
--

LOCK TABLES `item_pedido_complemento_locals` WRITE;
/*!40000 ALTER TABLE `item_pedido_complemento_locals` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedido_complemento_locals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido_deliveries`
--

DROP TABLE IF EXISTS `item_pedido_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `pedido_id` int unsigned NOT NULL,
  `status` tinyint(1) NOT NULL,
  `quantidade` decimal(8,2) NOT NULL,
  `valor` decimal(12,2) NOT NULL,
  `observacao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tamanho_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pedido_deliveries_produto_id_foreign` (`produto_id`),
  KEY `item_pedido_deliveries_pedido_id_foreign` (`pedido_id`),
  KEY `item_pedido_deliveries_tamanho_id_foreign` (`tamanho_id`),
  CONSTRAINT `item_pedido_deliveries_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedido_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_deliveries_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_deliveries_tamanho_id_foreign` FOREIGN KEY (`tamanho_id`) REFERENCES `tamanho_pizzas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido_deliveries`
--

LOCK TABLES `item_pedido_deliveries` WRITE;
/*!40000 ALTER TABLE `item_pedido_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedido_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido_ecommerces`
--

DROP TABLE IF EXISTS `item_pedido_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `quantidade` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pedido_ecommerces_pedido_id_foreign` (`pedido_id`),
  KEY `item_pedido_ecommerces_produto_id_foreign` (`produto_id`),
  CONSTRAINT `item_pedido_ecommerces_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedido_ecommerces` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_ecommerces_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_ecommerces` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido_ecommerces`
--

LOCK TABLES `item_pedido_ecommerces` WRITE;
/*!40000 ALTER TABLE `item_pedido_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedido_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido_ifoods`
--

DROP TABLE IF EXISTS `item_pedido_ifoods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido_ifoods` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` int unsigned NOT NULL,
  `produto_id` int NOT NULL,
  `nome_produto` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unidade` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_unitario` decimal(10,2) NOT NULL,
  `quantidade` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `valor_adicional` decimal(10,2) NOT NULL,
  `observacao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pedido_ifoods_pedido_id_foreign` (`pedido_id`),
  CONSTRAINT `item_pedido_ifoods_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedido_ifoods` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido_ifoods`
--

LOCK TABLES `item_pedido_ifoods` WRITE;
/*!40000 ALTER TABLE `item_pedido_ifoods` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedido_ifoods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido_mesa_complementos`
--

DROP TABLE IF EXISTS `item_pedido_mesa_complementos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido_mesa_complementos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_pedido_id` int unsigned NOT NULL,
  `complemento_id` int unsigned NOT NULL,
  `quantidade` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pedido_mesa_complementos_item_pedido_id_foreign` (`item_pedido_id`),
  KEY `item_pedido_mesa_complementos_complemento_id_foreign` (`complemento_id`),
  CONSTRAINT `item_pedido_mesa_complementos_complemento_id_foreign` FOREIGN KEY (`complemento_id`) REFERENCES `complemento_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_mesa_complementos_item_pedido_id_foreign` FOREIGN KEY (`item_pedido_id`) REFERENCES `item_pedido_mesas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido_mesa_complementos`
--

LOCK TABLES `item_pedido_mesa_complementos` WRITE;
/*!40000 ALTER TABLE `item_pedido_mesa_complementos` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedido_mesa_complementos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido_mesa_pizzas`
--

DROP TABLE IF EXISTS `item_pedido_mesa_pizzas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido_mesa_pizzas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_pedido` int unsigned NOT NULL,
  `sabor_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pedido_mesa_pizzas_item_pedido_foreign` (`item_pedido`),
  KEY `item_pedido_mesa_pizzas_sabor_id_foreign` (`sabor_id`),
  CONSTRAINT `item_pedido_mesa_pizzas_item_pedido_foreign` FOREIGN KEY (`item_pedido`) REFERENCES `item_pedido_mesas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_mesa_pizzas_sabor_id_foreign` FOREIGN KEY (`sabor_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido_mesa_pizzas`
--

LOCK TABLES `item_pedido_mesa_pizzas` WRITE;
/*!40000 ALTER TABLE `item_pedido_mesa_pizzas` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedido_mesa_pizzas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido_mesas`
--

DROP TABLE IF EXISTS `item_pedido_mesas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido_mesas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `pedido_id` int unsigned NOT NULL,
  `status` tinyint(1) NOT NULL,
  `quantidade` decimal(8,2) NOT NULL,
  `valor` decimal(12,2) NOT NULL,
  `observacao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tamanho_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pedido_mesas_produto_id_foreign` (`produto_id`),
  KEY `item_pedido_mesas_pedido_id_foreign` (`pedido_id`),
  KEY `item_pedido_mesas_tamanho_id_foreign` (`tamanho_id`),
  CONSTRAINT `item_pedido_mesas_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedido_mesas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_mesas_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedido_mesas_tamanho_id_foreign` FOREIGN KEY (`tamanho_id`) REFERENCES `tamanho_pizzas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido_mesas`
--

LOCK TABLES `item_pedido_mesas` WRITE;
/*!40000 ALTER TABLE `item_pedido_mesas` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedido_mesas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedidos`
--

DROP TABLE IF EXISTS `item_pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedidos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `pedido_id` int unsigned NOT NULL,
  `tamanho_pizza_id` int unsigned DEFAULT NULL,
  `observacao` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `quantidade` decimal(8,2) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `impresso` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pedidos_produto_id_foreign` (`produto_id`),
  KEY `item_pedidos_pedido_id_foreign` (`pedido_id`),
  KEY `item_pedidos_tamanho_pizza_id_foreign` (`tamanho_pizza_id`),
  CONSTRAINT `item_pedidos_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pedidos_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  CONSTRAINT `item_pedidos_tamanho_pizza_id_foreign` FOREIGN KEY (`tamanho_pizza_id`) REFERENCES `tamanho_pizzas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedidos`
--

LOCK TABLES `item_pedidos` WRITE;
/*!40000 ALTER TABLE `item_pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pizza_pedido_locals`
--

DROP TABLE IF EXISTS `item_pizza_pedido_locals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pizza_pedido_locals` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_pedido` int unsigned NOT NULL,
  `sabor_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pizza_pedido_locals_item_pedido_foreign` (`item_pedido`),
  KEY `item_pizza_pedido_locals_sabor_id_foreign` (`sabor_id`),
  CONSTRAINT `item_pizza_pedido_locals_item_pedido_foreign` FOREIGN KEY (`item_pedido`) REFERENCES `item_pedidos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pizza_pedido_locals_sabor_id_foreign` FOREIGN KEY (`sabor_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pizza_pedido_locals`
--

LOCK TABLES `item_pizza_pedido_locals` WRITE;
/*!40000 ALTER TABLE `item_pizza_pedido_locals` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pizza_pedido_locals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pizza_pedidos`
--

DROP TABLE IF EXISTS `item_pizza_pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pizza_pedidos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_pedido` int unsigned NOT NULL,
  `sabor_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_pizza_pedidos_item_pedido_foreign` (`item_pedido`),
  KEY `item_pizza_pedidos_sabor_id_foreign` (`sabor_id`),
  CONSTRAINT `item_pizza_pedidos_item_pedido_foreign` FOREIGN KEY (`item_pedido`) REFERENCES `item_pedido_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_pizza_pedidos_sabor_id_foreign` FOREIGN KEY (`sabor_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pizza_pedidos`
--

LOCK TABLES `item_pizza_pedidos` WRITE;
/*!40000 ALTER TABLE `item_pizza_pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pizza_pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_receitas`
--

DROP TABLE IF EXISTS `item_receitas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_receitas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned DEFAULT NULL,
  `receita_id` int unsigned DEFAULT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `medida` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_receitas_produto_id_foreign` (`produto_id`),
  KEY `item_receitas_receita_id_foreign` (`receita_id`),
  CONSTRAINT `item_receitas_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_receitas_receita_id_foreign` FOREIGN KEY (`receita_id`) REFERENCES `receitas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_receitas`
--

LOCK TABLES `item_receitas` WRITE;
/*!40000 ALTER TABLE `item_receitas` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_receitas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_remessa_nves`
--

DROP TABLE IF EXISTS `item_remessa_nves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_remessa_nves` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `remessa_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `quantidade` decimal(16,7) NOT NULL,
  `valor_unitario` decimal(16,7) NOT NULL,
  `sub_total` decimal(16,7) NOT NULL,
  `cfop` varchar(4) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cst_csosn` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cst_pis` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cst_cofins` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cst_ipi` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `perc_icms` decimal(8,2) NOT NULL,
  `perc_pis` decimal(8,2) NOT NULL,
  `perc_cofins` decimal(8,2) NOT NULL,
  `perc_ipi` decimal(8,2) NOT NULL,
  `pRedBC` decimal(10,4) NOT NULL,
  `vbc_icms` decimal(10,4) NOT NULL,
  `vbc_pis` decimal(10,4) NOT NULL,
  `vbc_cofins` decimal(10,4) NOT NULL,
  `vbc_ipi` decimal(10,4) NOT NULL,
  `valor_icms` decimal(10,4) NOT NULL,
  `valor_pis` decimal(10,4) NOT NULL,
  `valor_cofins` decimal(10,4) NOT NULL,
  `valor_ipi` decimal(10,4) NOT NULL,
  `vBCSTRet` decimal(8,2) NOT NULL DEFAULT '0.00',
  `vFrete` decimal(8,2) NOT NULL DEFAULT '0.00',
  `modBCST` decimal(8,2) NOT NULL,
  `vBCST` decimal(8,2) NOT NULL,
  `pICMSST` decimal(8,2) NOT NULL,
  `vICMSST` decimal(8,2) NOT NULL,
  `pMVAST` decimal(8,2) NOT NULL,
  `x_pedido` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `num_item_pedido` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cest` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_remessa_nves_remessa_id_foreign` (`remessa_id`),
  KEY `item_remessa_nves_produto_id_foreign` (`produto_id`),
  CONSTRAINT `item_remessa_nves_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  CONSTRAINT `item_remessa_nves_remessa_id_foreign` FOREIGN KEY (`remessa_id`) REFERENCES `remessa_nves` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_remessa_nves`
--

LOCK TABLES `item_remessa_nves` WRITE;
/*!40000 ALTER TABLE `item_remessa_nves` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_remessa_nves` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_venda_caixa_pre_vendas`
--

DROP TABLE IF EXISTS `item_venda_caixa_pre_vendas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_venda_caixa_pre_vendas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `venda_caixa_prevenda_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `item_pedido_id` int unsigned DEFAULT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `valor` decimal(16,7) NOT NULL,
  `observacao` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cfop` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_venda_caixa_pre_vendas_venda_caixa_prevenda_id_foreign` (`venda_caixa_prevenda_id`),
  KEY `item_venda_caixa_pre_vendas_produto_id_foreign` (`produto_id`),
  KEY `item_venda_caixa_pre_vendas_item_pedido_id_foreign` (`item_pedido_id`),
  CONSTRAINT `item_venda_caixa_pre_vendas_item_pedido_id_foreign` FOREIGN KEY (`item_pedido_id`) REFERENCES `item_pedidos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_venda_caixa_pre_vendas_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  CONSTRAINT `item_venda_caixa_pre_vendas_venda_caixa_prevenda_id_foreign` FOREIGN KEY (`venda_caixa_prevenda_id`) REFERENCES `venda_caixa_pre_vendas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_venda_caixa_pre_vendas`
--

LOCK TABLES `item_venda_caixa_pre_vendas` WRITE;
/*!40000 ALTER TABLE `item_venda_caixa_pre_vendas` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_venda_caixa_pre_vendas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_venda_caixas`
--

DROP TABLE IF EXISTS `item_venda_caixas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_venda_caixas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `venda_caixa_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `item_pedido_id` int unsigned DEFAULT NULL,
  `quantidade` decimal(16,7) NOT NULL,
  `valor` decimal(16,7) NOT NULL,
  `valor_custo` decimal(16,7) NOT NULL DEFAULT '0.0000000',
  `valor_comissao_assessor` decimal(10,2) NOT NULL DEFAULT '0.00',
  `observacao` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cfop` int NOT NULL DEFAULT '0',
  `devolvido` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_venda_caixas_venda_caixa_id_foreign` (`venda_caixa_id`),
  KEY `item_venda_caixas_produto_id_foreign` (`produto_id`),
  KEY `item_venda_caixas_item_pedido_id_foreign` (`item_pedido_id`),
  CONSTRAINT `item_venda_caixas_item_pedido_id_foreign` FOREIGN KEY (`item_pedido_id`) REFERENCES `item_pedidos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_venda_caixas_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  CONSTRAINT `item_venda_caixas_venda_caixa_id_foreign` FOREIGN KEY (`venda_caixa_id`) REFERENCES `venda_caixas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_venda_caixas`
--

LOCK TABLES `item_venda_caixas` WRITE;
/*!40000 ALTER TABLE `item_venda_caixas` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_venda_caixas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_vendas`
--

DROP TABLE IF EXISTS `item_vendas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_vendas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `venda_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `quantidade` decimal(16,7) NOT NULL,
  `quantidade_dimensao` decimal(10,3) NOT NULL DEFAULT '1.000',
  `valor` decimal(16,7) NOT NULL,
  `valor_custo` decimal(16,7) NOT NULL DEFAULT '0.0000000',
  `cfop` int NOT NULL DEFAULT '0',
  `altura` decimal(10,2) NOT NULL,
  `largura` decimal(10,2) NOT NULL,
  `profundidade` decimal(10,2) NOT NULL,
  `acrescimo_perca` decimal(10,2) NOT NULL,
  `esquerda` decimal(10,2) NOT NULL,
  `direita` decimal(10,2) NOT NULL,
  `inferior` decimal(10,2) NOT NULL,
  `superior` decimal(10,2) NOT NULL,
  `devolvido` tinyint(1) NOT NULL DEFAULT '0',
  `x_pedido` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `num_item_pedido` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_vendas_venda_id_foreign` (`venda_id`),
  KEY `item_vendas_produto_id_foreign` (`produto_id`),
  CONSTRAINT `item_vendas_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  CONSTRAINT `item_vendas_venda_id_foreign` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_vendas`
--

LOCK TABLES `item_vendas` WRITE;
/*!40000 ALTER TABLE `item_vendas` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_vendas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lacre_transportes`
--

DROP TABLE IF EXISTS `lacre_transportes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lacre_transportes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `info_id` int unsigned NOT NULL,
  `numero` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lacre_transportes_info_id_foreign` (`info_id`),
  CONSTRAINT `lacre_transportes_info_id_foreign` FOREIGN KEY (`info_id`) REFERENCES `info_descargas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lacre_transportes`
--

LOCK TABLES `lacre_transportes` WRITE;
/*!40000 ALTER TABLE `lacre_transportes` DISABLE KEYS */;
/*!40000 ALTER TABLE `lacre_transportes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lacre_unidade_cargas`
--

DROP TABLE IF EXISTS `lacre_unidade_cargas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lacre_unidade_cargas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `info_id` int unsigned NOT NULL,
  `numero` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lacre_unidade_cargas_info_id_foreign` (`info_id`),
  CONSTRAINT `lacre_unidade_cargas_info_id_foreign` FOREIGN KEY (`info_id`) REFERENCES `info_descargas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lacre_unidade_cargas`
--

LOCK TABLES `lacre_unidade_cargas` WRITE;
/*!40000 ALTER TABLE `lacre_unidade_cargas` DISABLE KEYS */;
/*!40000 ALTER TABLE `lacre_unidade_cargas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lancamento_categorias`
--

DROP TABLE IF EXISTS `lancamento_categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lancamento_categorias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` int unsigned NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `percentual` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lancamento_categorias_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `lancamento_categorias_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `dre_categorias` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lancamento_categorias`
--

LOCK TABLES `lancamento_categorias` WRITE;
/*!40000 ALTER TABLE `lancamento_categorias` DISABLE KEYS */;
/*!40000 ALTER TABLE `lancamento_categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lista_complemento_deliveries`
--

DROP TABLE IF EXISTS `lista_complemento_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lista_complemento_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` int unsigned NOT NULL,
  `complemento_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lista_complemento_deliveries_categoria_id_foreign` (`categoria_id`),
  KEY `lista_complemento_deliveries_complemento_id_foreign` (`complemento_id`),
  CONSTRAINT `lista_complemento_deliveries_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_produto_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `lista_complemento_deliveries_complemento_id_foreign` FOREIGN KEY (`complemento_id`) REFERENCES `complemento_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lista_complemento_deliveries`
--

LOCK TABLES `lista_complemento_deliveries` WRITE;
/*!40000 ALTER TABLE `lista_complemento_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `lista_complemento_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lista_precos`
--

DROP TABLE IF EXISTS `lista_precos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lista_precos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` int NOT NULL,
  `tipo_inc_red` int NOT NULL,
  `percentual_alteracao` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lista_precos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `lista_precos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lista_precos`
--

LOCK TABLES `lista_precos` WRITE;
/*!40000 ALTER TABLE `lista_precos` DISABLE KEYS */;
/*!40000 ALTER TABLE `lista_precos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locacaos`
--

DROP TABLE IF EXISTS `locacaos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locacaos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `inicio` date NOT NULL,
  `fim` date NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `observacao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `locacaos_empresa_id_foreign` (`empresa_id`),
  KEY `locacaos_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `locacaos_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `locacaos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locacaos`
--

LOCK TABLES `locacaos` WRITE;
/*!40000 ALTER TABLE `locacaos` DISABLE KEYS */;
/*!40000 ALTER TABLE `locacaos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manifesta_ctes`
--

DROP TABLE IF EXISTS `manifesta_ctes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manifesta_ctes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `chave` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_emissao` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sequencia_evento` int NOT NULL,
  `tipo` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `manifesta_ctes_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `manifesta_ctes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manifesta_ctes`
--

LOCK TABLES `manifesta_ctes` WRITE;
/*!40000 ALTER TABLE `manifesta_ctes` DISABLE KEYS */;
/*!40000 ALTER TABLE `manifesta_ctes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manifesta_dves`
--

DROP TABLE IF EXISTS `manifesta_dves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manifesta_dves` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `chave` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `num_prot` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_emissao` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sequencia_evento` int NOT NULL,
  `fatura_salva` tinyint(1) NOT NULL,
  `tipo` int NOT NULL,
  `nsu` int NOT NULL,
  `nNf` int NOT NULL DEFAULT '0',
  `compra_id` int NOT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `manifesta_dves_empresa_id_foreign` (`empresa_id`),
  KEY `manifesta_dves_filial_id_foreign` (`filial_id`),
  CONSTRAINT `manifesta_dves_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `manifesta_dves_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manifesta_dves`
--

LOCK TABLES `manifesta_dves` WRITE;
/*!40000 ALTER TABLE `manifesta_dves` DISABLE KEYS */;
/*!40000 ALTER TABLE `manifesta_dves` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manifesto_dias`
--

DROP TABLE IF EXISTS `manifesto_dias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manifesto_dias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `manifesto_dias_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `manifesto_dias_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manifesto_dias`
--

LOCK TABLES `manifesto_dias` WRITE;
/*!40000 ALTER TABLE `manifesto_dias` DISABLE KEYS */;
/*!40000 ALTER TABLE `manifesto_dias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marcas`
--

DROP TABLE IF EXISTS `marcas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marcas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `marcas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `marcas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marcas`
--

LOCK TABLES `marcas` WRITE;
/*!40000 ALTER TABLE `marcas` DISABLE KEYS */;
/*!40000 ALTER TABLE `marcas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mdves`
--

DROP TABLE IF EXISTS `mdves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mdves` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `uf_inicio` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uf_fim` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `encerrado` tinyint(1) NOT NULL,
  `data_inicio_viagem` date NOT NULL,
  `carga_posterior` tinyint(1) NOT NULL,
  `cnpj_contratante` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `veiculo_tracao_id` int unsigned NOT NULL,
  `veiculo_reboque_id` int unsigned DEFAULT NULL,
  `veiculo_reboque2_id` int unsigned DEFAULT NULL,
  `veiculo_reboque3_id` int unsigned DEFAULT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mdfe_numero` int NOT NULL,
  `chave` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `protocolo` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `seguradora_nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `seguradora_cnpj` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_apolice` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_averbacao` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_carga` decimal(10,2) NOT NULL,
  `quantidade_carga` decimal(10,4) NOT NULL,
  `info_complementar` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `info_adicional_fisco` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `condutor_nome` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `condutor_cpf` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lac_rodo` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tp_emit` int NOT NULL,
  `tp_transp` int NOT NULL,
  `produto_pred_nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `produto_pred_ncm` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `produto_pred_cod_barras` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep_carrega` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep_descarrega` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tp_carga` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude_carregamento` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `longitude_carregamento` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude_descarregamento` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `longitude_descarregamento` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mdves_empresa_id_foreign` (`empresa_id`),
  KEY `mdves_veiculo_tracao_id_foreign` (`veiculo_tracao_id`),
  KEY `mdves_veiculo_reboque_id_foreign` (`veiculo_reboque_id`),
  KEY `mdves_veiculo_reboque2_id_foreign` (`veiculo_reboque2_id`),
  KEY `mdves_veiculo_reboque3_id_foreign` (`veiculo_reboque3_id`),
  KEY `mdves_filial_id_foreign` (`filial_id`),
  CONSTRAINT `mdves_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `mdves_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `mdves_veiculo_reboque2_id_foreign` FOREIGN KEY (`veiculo_reboque2_id`) REFERENCES `veiculos` (`id`),
  CONSTRAINT `mdves_veiculo_reboque3_id_foreign` FOREIGN KEY (`veiculo_reboque3_id`) REFERENCES `veiculos` (`id`),
  CONSTRAINT `mdves_veiculo_reboque_id_foreign` FOREIGN KEY (`veiculo_reboque_id`) REFERENCES `veiculos` (`id`),
  CONSTRAINT `mdves_veiculo_tracao_id_foreign` FOREIGN KEY (`veiculo_tracao_id`) REFERENCES `veiculos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mdves`
--

LOCK TABLES `mdves` WRITE;
/*!40000 ALTER TABLE `mdves` DISABLE KEYS */;
/*!40000 ALTER TABLE `mdves` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medida_ctes`
--

DROP TABLE IF EXISTS `medida_ctes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medida_ctes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cod_unidade` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_medida` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantidade_carga` decimal(10,4) NOT NULL,
  `cte_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `medida_ctes_cte_id_foreign` (`cte_id`),
  CONSTRAINT `medida_ctes_cte_id_foreign` FOREIGN KEY (`cte_id`) REFERENCES `ctes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medida_ctes`
--

LOCK TABLES `medida_ctes` WRITE;
/*!40000 ALTER TABLE `medida_ctes` DISABLE KEYS */;
/*!40000 ALTER TABLE `medida_ctes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mercado_configs`
--

DROP TABLE IF EXISTS `mercado_configs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mercado_configs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `funcionamento` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_de_produtos` int NOT NULL,
  `total_de_clientes` int NOT NULL,
  `total_de_funcionarios` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mercado_configs_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `mercado_configs_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mercado_configs`
--

LOCK TABLES `mercado_configs` WRITE;
/*!40000 ALTER TABLE `mercado_configs` DISABLE KEYS */;
/*!40000 ALTER TABLE `mercado_configs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mesas`
--

DROP TABLE IF EXISTS `mesas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mesas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mesas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `mesas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mesas`
--

LOCK TABLES `mesas` WRITE;
/*!40000 ALTER TABLE `mesas` DISABLE KEYS */;
/*!40000 ALTER TABLE `mesas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2224 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1974,'2013_11_16_155516_create_empresas_table',1),(1975,'2013_11_16_155517_create_filials_table',1),(1976,'2014_10_12_000000_create_users_table',1),(1977,'2014_10_12_000000_create_usuario_table',1),(1978,'2019_01_14_173256_create_categoria_contas_table',1),(1979,'2019_01_14_173257_create_marcas_table',1),(1980,'2019_02_05_224101_create_cidades_table',1),(1981,'2019_02_10_132730_create_categorias_table',1),(1982,'2019_02_10_132731_create_sub_categorias_table',1),(1983,'2019_02_10_170842_create_produtos_table',1),(1984,'2019_02_10_182200_create_clientes_table',1),(1985,'2019_02_11_003750_create_fornecedores_table',1),(1986,'2019_02_12_124328_create_transportadoras_table',1),(1987,'2019_02_13_025957_create_ordem_servico_table',1),(1988,'2019_02_13_043706_create_compras_table',1),(1989,'2019_02_13_043951_create_item_compra_table',1),(1990,'2019_02_13_212540_create_estoque_table',1),(1991,'2019_07_18_130534_create_cidade_deliveries_table',1),(1992,'2019_09_06_132659_create_natureza_operacaos_table',1),(1993,'2019_09_06_233629_create_fretes_table',1),(1994,'2019_09_07_000028_create_funcionarios_table',1),(1995,'2019_09_07_000243_create_contato_funcionarios_table',1),(1996,'2019_09_07_000401_create_vendas_table',1),(1997,'2019_09_07_000402_create_orcamentos_table',1),(1998,'2019_09_07_000602_create_item_vendas_table',1),(1999,'2019_09_07_000603_create_item_orcamentos_table',1),(2000,'2019_09_07_001421_create_categoria_servicos_table',1),(2001,'2019_09_07_001450_create_servicos_table',1),(2002,'2019_09_07_001649_create_servico_os_table',1),(2003,'2019_09_09_060514_create_relatorio_os_table',1),(2004,'2019_09_10_120640_create_funcionario_os_table',1),(2005,'2019_09_13_124343_create_conta_pagars_table',1),(2006,'2019_09_16_133536_create_receitas_table',1),(2007,'2019_09_16_134008_create_item_receitas_table',1),(2008,'2019_09_17_104549_create_apontamentos_table',1),(2009,'2019_09_18_120307_create_config_notas_table',1),(2010,'2019_09_19_190012_create_credito_vendas_table',1),(2011,'2019_09_19_201804_create_venda_caixas_table',1),(2012,'2019_09_20_072219_create_conta_recebers_table',1),(2013,'2019_09_25_221701_create_escritorio_contabils_table',1),(2014,'2019_09_27_201839_create_sangria_caixas_table',1),(2015,'2019_09_27_202513_create_abertura_caixas_table',1),(2016,'2019_10_08_020219_create_cotacaos_table',1),(2017,'2019_10_08_020521_create_item_cotacaos_table',1),(2018,'2019_11_18_142053_create_cliente_deliveries_table',1),(2019,'2019_11_18_173451_create_categoria_produto_deliveries_table',1),(2020,'2019_11_18_173545_create_endereco_deliveries_table',1),(2021,'2019_11_18_174144_create_delivery_configs_table',1),(2022,'2019_11_18_174210_create_tamanho_pizzas_table',1),(2023,'2019_11_18_174216_create_produto_deliveries_table',1),(2024,'2019_11_18_174216_create_produto_pizzas_table',1),(2025,'2019_11_18_174238_create_codigo_descontos_table',1),(2026,'2019_11_18_174240_create_pedido_deliveries_table',1),(2027,'2019_11_18_174253_create_item_pedido_deliveries_table',1),(2028,'2019_11_18_174254_create_item_pizza_pedidos_table',1),(2029,'2019_11_18_182024_create_imagens_produto_deliveries_table',1),(2030,'2019_11_18_182201_create_funcionamento_deliveries_table',1),(2031,'2019_11_25_114233_create_complemento_deliveries_table',1),(2032,'2019_11_25_115042_create_lista_complemento_deliveries_table',1),(2033,'2019_11_25_115947_create_item_pedido_complemento_deliveries_table',1),(2034,'2019_12_12_113546_create_veiculos_table',1),(2035,'2019_12_12_113547_create_ctes_table',1),(2036,'2019_12_12_113840_create_medida_ctes_table',1),(2037,'2019_12_14_232910_create_componente_ctes_table',1),(2038,'2019_12_19_184011_create_produto_favorito_deliveries_table',1),(2039,'2019_12_24_105307_create_tributacaos_table',1),(2040,'2019_12_27_081743_create_token_cliente_deliveries_table',1),(2041,'2020_01_03_003420_create_mesas_table',1),(2042,'2020_01_03_121157_create_certificados_table',1),(2043,'2020_01_04_003419_create_bairro_deliveries_table',1),(2044,'2020_01_04_003419_create_pushes_table',1),(2045,'2020_01_04_003420_create_pedidos_table',1),(2046,'2020_01_04_003421_create_item_pedidos_table',1),(2047,'2020_01_04_003422_create_item_venda_caixas_table',1),(2048,'2020_01_18_084439_create_item_pizza_pedido_locals_table',1),(2049,'2020_01_19_003305_create_item_pedido_complemento_locals_table',1),(2050,'2020_01_19_201036_create_categoria_despesa_ctes_table',1),(2051,'2020_01_19_201358_create_despesa_ctes_table',1),(2052,'2020_01_20_004105_create_receita_ctes_table',1),(2053,'2020_02_26_100343_create_token_webs_table',1),(2054,'2020_02_27_182503_create_devolucaos_table',1),(2055,'2020_02_27_182519_create_item_devolucaos_table',1),(2056,'2020_03_01_085359_create_mdves_table',1),(2057,'2020_03_02_205916_create_municipio_carregamentos_table',1),(2058,'2020_03_02_205937_create_percursos_table',1),(2059,'2020_03_03_080744_create_ciots_table',1),(2060,'2020_03_03_080847_create_vale_pedagios_table',1),(2061,'2020_03_03_081000_create_info_descargas_table',1),(2062,'2020_03_03_081214_create_n_fe_descargas_table',1),(2063,'2020_03_03_081236_create_c_te_descargas_table',1),(2064,'2020_03_03_081412_create_lacre_unidade_cargas_table',1),(2065,'2020_03_03_081444_create_unidade_cargas_table',1),(2066,'2020_03_03_081503_create_lacre_transportes_table',1),(2067,'2020_05_16_002118_create_manifesta_dves_table',1),(2068,'2020_05_29_164157_create_pedido_pag_seguros_table',1),(2069,'2020_06_18_133755_create_pedido_deletes_table',1),(2070,'2020_06_23_095357_create_pack_produto_deliveries_table',1),(2071,'2020_06_23_095512_create_item_pack_produto_deliveries_table',1),(2072,'2020_06_24_093940_create_mercado_configs_table',1),(2073,'2020_06_24_095935_create_banner_mais_vendidos_table',1),(2074,'2020_06_24_095959_create_banner_topos_table',1),(2075,'2020_07_06_155337_create_fatura_orcamentos_table',1),(2076,'2020_08_05_073712_create_lista_precos_table',1),(2077,'2020_08_05_074304_create_produto_lista_precos_table',1),(2078,'2020_08_19_094151_create_alteracao_estoques_table',1),(2079,'2020_09_09_084728_create_pedido_qr_code_clientes_table',1),(2080,'2020_09_09_103043_create_item_dves_table',1),(2081,'2020_11_18_090220_create_manifesto_dias_table',1),(2082,'2020_11_19_165948_create_planos_table',1),(2083,'2020_11_19_170422_create_plano_empresas_table',1),(2084,'2020_11_22_171953_create_motoboys_table',1),(2085,'2020_11_22_172042_create_pedido_motoboys_table',1),(2086,'2020_11_24_081612_create_comissao_vendas_table',1),(2087,'2020_11_26_081725_create_suprimento_caixas_table',1),(2088,'2021_01_24_132506_create_agendamentos_table',1),(2089,'2021_01_24_133704_create_item_agendamentos_table',1),(2090,'2021_02_11_080228_create_eventos_table',1),(2091,'2021_02_11_080515_create_atividade_eventos_table',1),(2092,'2021_02_11_080603_create_atividade_servicos_table',1),(2093,'2021_02_11_080623_create_evento_funcionarios_table',1),(2094,'2021_02_22_082321_create_i_b_p_ts_table',1),(2095,'2021_02_22_082653_create_item_i_b_t_es_table',1),(2096,'2021_03_19_200350_create_categoria_master_deliveries_table',1),(2097,'2021_03_19_200648_create_categoria_empresas_table',1),(2098,'2021_03_21_082453_create_destaque_delivery_masters_table',1),(2099,'2021_03_21_082748_create_categoria_destaque_master_deliveries_table',1),(2100,'2021_03_21_082819_create_produto_destaque_master_deliveries_table',1),(2101,'2021_03_25_082503_create_contratos_table',1),(2102,'2021_03_25_091702_create_empresa_contratos_table',1),(2103,'2021_03_26_071546_create_pais_table',1),(2104,'2021_04_05_233318_create_dres_table',1),(2105,'2021_04_05_233348_create_dre_categorias_table',1),(2106,'2021_04_05_233404_create_lancamento_categorias_table',1),(2107,'2021_04_16_084824_create_perfil_acessos_table',1),(2108,'2021_04_17_095839_create_payments_table',1),(2109,'2021_04_23_103751_create_conta_bancarias_table',1),(2110,'2021_04_24_103713_create_boletos_table',1),(2111,'2021_04_27_100435_create_remessas_table',1),(2112,'2021_04_27_100452_create_remessa_boletos_table',1),(2113,'2021_05_22_144019_create_divisao_grades_table',1),(2114,'2021_05_25_081708_create_config_ecommerces_table',1),(2115,'2021_05_25_101521_create_categoria_produto_ecommerces_table',1),(2116,'2021_05_25_120757_create_produto_ecommerces_table',1),(2117,'2021_05_25_145624_create_imagem_produto_ecommerces_table',1),(2118,'2021_05_27_080321_create_carrossel_ecommerces_table',1),(2119,'2021_05_29_132316_create_autor_post_blog_ecommerces_table',1),(2120,'2021_05_30_132128_create_categoria_post_blog_ecommerces_table',1),(2121,'2021_05_30_132159_create_post_blog_ecommerces_table',1),(2122,'2021_05_31_093149_create_contato_ecommerces_table',1),(2123,'2021_05_31_130340_create_informativo_ecommerces_table',1),(2124,'2021_05_31_163515_create_cliente_ecommerces_table',1),(2125,'2021_05_31_163527_create_endereco_ecommerces_table',1),(2126,'2021_05_31_163540_create_pedido_ecommerces_table',1),(2127,'2021_05_31_163542_create_item_pedido_ecommerces_table',1),(2128,'2021_06_01_144411_create_grupo_clientes_table',1),(2129,'2021_06_13_102109_create_usuario_acessos_table',1),(2130,'2021_06_19_132023_create_curtida_produto_ecommerces_table',1),(2131,'2021_07_12_191004_create_acessors_table',1),(2132,'2021_07_28_000256_create_config_caixas_table',1),(2133,'2021_08_10_175450_create_representantes_table',1),(2134,'2021_08_10_175506_create_representante_empresas_table',1),(2135,'2021_08_10_175521_create_financeiro_representantes_table',1),(2136,'2021_09_08_153601_create_locacaos_table',1),(2137,'2021_09_08_153614_create_item_locacaos_table',1),(2138,'2021_09_21_151459_create_tela_pedidos_table',1),(2139,'2021_10_28_133507_create_n_fe_referecias_table',1),(2140,'2021_10_28_164744_create_tributacao_ufs_table',1),(2141,'2021_11_30_123253_create_sub_categoria_ecommerces_table',1),(2142,'2021_12_01_155835_create_manifesta_ctes_table',1),(2143,'2021_12_03_135527_create_compra_referencias_table',1),(2144,'2021_12_03_142706_create_inventarios_table',1),(2145,'2021_12_03_142722_create_item_inventarios_table',1),(2146,'2021_12_12_094702_create_fatura_frente_caixas_table',1),(2147,'2021_12_27_105057_create_etiquetas_table',1),(2148,'2022_01_01_124019_create_forma_pagamentos_table',1),(2149,'2022_03_08_124221_create_tickets_table',1),(2150,'2022_03_08_124507_create_ticket_mensagems_table',1),(2151,'2022_05_25_103117_create_nuvem_shop_configs_table',1),(2152,'2022_05_27_173417_create_nuvem_shop_pedidos_table',1),(2153,'2022_05_27_173911_create_nuvem_shop_item_pedidos_table',1),(2154,'2022_06_16_131558_create_categoria_loja_segmentos_table',1),(2155,'2022_06_20_195013_create_contadors_table',1),(2156,'2022_07_03_153624_create_produto_ibpts_table',1),(2157,'2022_08_06_141753_create_email_configs_table',1),(2158,'2022_08_11_214153_create_plano_empresa_representantes_table',1),(2159,'2022_08_13_095905_create_troca_vendas_table',1),(2160,'2022_08_13_100211_create_troca_venda_items_table',1),(2161,'2022_08_19_210109_create_pesquisas_table',1),(2162,'2022_08_19_210240_create_pesquisa_respostas_table',1),(2163,'2022_08_26_122608_create_avisos_table',1),(2164,'2022_08_26_122827_create_aviso_acessos_table',1),(2165,'2022_09_13_163703_create_venda_caixa_pre_vendas_table',1),(2166,'2022_09_13_163736_create_item_venda_caixa_pre_vendas_table',1),(2167,'2022_09_13_165308_create_troca_venda_caixas_table',1),(2168,'2022_09_26_094122_create_cte_os_table',1),(2169,'2022_10_03_151725_create_record_logs_table',1),(2170,'2022_10_06_105837_create_delivery_config_galerias_table',1),(2171,'2022_11_07_135010_create_categoria_conta_financeiras_table',1),(2172,'2022_11_07_135108_create_sub_categoria_conta_financeiras_table',1),(2173,'2022_11_07_135216_create_conta_financeiras_table',1),(2174,'2022_11_07_135327_create_movimentacao_financeiras_table',1),(2175,'2022_11_08_124410_create_cliente_oticas_table',1),(2176,'2022_11_11_162715_create_comissao_assessors_table',1),(2177,'2022_11_17_124643_create_bairro_delivery_lojas_table',1),(2178,'2022_11_26_090839_create_apk_comandas_table',1),(2179,'2022_12_01_081655_create_impressoras_table',1),(2180,'2022_12_01_082643_create_impressao_pedidos_table',1),(2181,'2023_01_04_105635_create_destaque_deliveries_table',1),(2182,'2023_01_09_113900_create_avaliacao_deliveries_table',1),(2183,'2023_01_15_172601_create_erro_logs_table',1),(2184,'2023_01_28_145718_create_evento_salarios_table',1),(2185,'2023_01_28_145950_create_funcionario_eventos_table',1),(2186,'2023_01_30_011315_create_apuracao_salarios_table',1),(2187,'2023_01_30_011339_create_apuracao_salario_eventos_table',1),(2188,'2023_01_30_235519_create_curtida_lojas_table',1),(2189,'2023_02_04_215501_create_ifood_configs_table',1),(2190,'2023_02_05_174255_create_categoria_ifoods_table',1),(2191,'2023_02_05_184307_create_produto_ifoods_table',1),(2192,'2023_02_17_115210_create_preco_produto_ifoods_table',1),(2193,'2023_02_19_153804_create_pedido_ifoods_table',1),(2194,'2023_02_19_153826_create_item_pedido_ifoods_table',1),(2195,'2023_02_21_193749_create_pagamento_pedido_ifoods_table',1),(2196,'2023_02_22_072743_create_adicional_item_pedido_ifoods_table',1),(2197,'2023_02_28_084136_create_redirects_table',1),(2198,'2023_03_02_020516_create_system_updates_table',1),(2199,'2023_03_05_172250_create_fatura_ctes_table',1),(2200,'2023_03_05_172339_create_fatura_doc_ctes_table',1),(2201,'2023_04_13_154357_create_transferencias_table',1),(2202,'2023_04_25_153328_create_nfses_table',1),(2203,'2023_04_25_153437_create_nfse_servicos_table',1),(2204,'2023_04_30_104740_create_xml_enviados_table',1),(2205,'2023_05_05_153603_create_remessa_nves_table',1),(2206,'2023_05_05_153744_create_item_remessa_nves_table',1),(2207,'2023_05_05_155341_create_remessa_referencia_nves_table',1),(2208,'2023_05_05_155731_create_remessa_nfe_faturas_table',1),(2209,'2023_05_05_193009_create_produto_os_table',1),(2210,'2023_05_14_173142_create_cupom_desconto_ecommerces_table',1),(2211,'2023_05_14_190337_create_cupom_ecommerce_utilizados_table',1),(2212,'2023_06_01_150930_create_config_systems_table',1),(2213,'2023_06_12_154832_create_carrossel_deliveries_table',1),(2214,'2023_06_19_182527_create_item_locacao_disponibilidades_table',1),(2215,'2023_06_22_102412_create_pedido_mesas_table',1),(2216,'2023_06_22_102444_create_item_pedido_mesas_table',1),(2217,'2023_06_22_102512_create_item_pedido_mesa_complementos_table',1),(2218,'2023_06_22_102532_create_item_pedido_mesa_pizzas_table',1),(2219,'2023_06_26_111939_create_empresa_logadas_table',1),(2220,'2023_07_05_142605_create_financeiro_indeterminados_table',1),(2221,'2023_07_19_170639_create_video_ajudas_table',1),(2222,'2023_08_03_112707_create_contigencias_table',1),(2223,'2023_08_15_195141_create_busca_documento_logs_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `motoboys`
--

DROP TABLE IF EXISTS `motoboys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `motoboys` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `celular` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_entrega_padrao` decimal(7,2) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `motoboys_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `motoboys_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `motoboys`
--

LOCK TABLES `motoboys` WRITE;
/*!40000 ALTER TABLE `motoboys` DISABLE KEYS */;
/*!40000 ALTER TABLE `motoboys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimentacao_financeiras`
--

DROP TABLE IF EXISTS `movimentacao_financeiras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimentacao_financeiras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `conta_id` int unsigned NOT NULL,
  `tabela` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `valor` decimal(20,7) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `movimentacao_financeiras_empresa_id_foreign` (`empresa_id`),
  KEY `movimentacao_financeiras_conta_id_foreign` (`conta_id`),
  CONSTRAINT `movimentacao_financeiras_conta_id_foreign` FOREIGN KEY (`conta_id`) REFERENCES `conta_financeiras` (`id`) ON DELETE CASCADE,
  CONSTRAINT `movimentacao_financeiras_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimentacao_financeiras`
--

LOCK TABLES `movimentacao_financeiras` WRITE;
/*!40000 ALTER TABLE `movimentacao_financeiras` DISABLE KEYS */;
/*!40000 ALTER TABLE `movimentacao_financeiras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `municipio_carregamentos`
--

DROP TABLE IF EXISTS `municipio_carregamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `municipio_carregamentos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mdfe_id` int unsigned NOT NULL,
  `cidade_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `municipio_carregamentos_mdfe_id_foreign` (`mdfe_id`),
  KEY `municipio_carregamentos_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `municipio_carregamentos_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidades` (`id`) ON DELETE CASCADE,
  CONSTRAINT `municipio_carregamentos_mdfe_id_foreign` FOREIGN KEY (`mdfe_id`) REFERENCES `mdves` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `municipio_carregamentos`
--

LOCK TABLES `municipio_carregamentos` WRITE;
/*!40000 ALTER TABLE `municipio_carregamentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `municipio_carregamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `n_fe_descargas`
--

DROP TABLE IF EXISTS `n_fe_descargas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `n_fe_descargas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `info_id` int unsigned NOT NULL,
  `chave` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `seg_cod_barras` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `n_fe_descargas_info_id_foreign` (`info_id`),
  CONSTRAINT `n_fe_descargas_info_id_foreign` FOREIGN KEY (`info_id`) REFERENCES `info_descargas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `n_fe_descargas`
--

LOCK TABLES `n_fe_descargas` WRITE;
/*!40000 ALTER TABLE `n_fe_descargas` DISABLE KEYS */;
/*!40000 ALTER TABLE `n_fe_descargas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `n_fe_referecias`
--

DROP TABLE IF EXISTS `n_fe_referecias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `n_fe_referecias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `venda_id` int unsigned NOT NULL,
  `chave` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `n_fe_referecias_venda_id_foreign` (`venda_id`),
  CONSTRAINT `n_fe_referecias_venda_id_foreign` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `n_fe_referecias`
--

LOCK TABLES `n_fe_referecias` WRITE;
/*!40000 ALTER TABLE `n_fe_referecias` DISABLE KEYS */;
/*!40000 ALTER TABLE `n_fe_referecias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `natureza_operacaos`
--

DROP TABLE IF EXISTS `natureza_operacaos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `natureza_operacaos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `natureza` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CFOP_entrada_estadual` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CFOP_entrada_inter_estadual` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CFOP_saida_estadual` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CFOP_saida_inter_estadual` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sobrescreve_cfop` tinyint(1) NOT NULL DEFAULT '0',
  `finNFe` int NOT NULL DEFAULT '1',
  `nao_movimenta_estoque` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `natureza_operacaos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `natureza_operacaos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `natureza_operacaos`
--

LOCK TABLES `natureza_operacaos` WRITE;
/*!40000 ALTER TABLE `natureza_operacaos` DISABLE KEYS */;
/*!40000 ALTER TABLE `natureza_operacaos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nfse_servicos`
--

DROP TABLE IF EXISTS `nfse_servicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nfse_servicos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nfse_id` int unsigned NOT NULL,
  `discriminacao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_servico` decimal(16,7) NOT NULL,
  `servico_id` int unsigned NOT NULL,
  `codigo_cnae` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_servico` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_tributacao_municipio` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `exigibilidade_iss` int NOT NULL,
  `iss_retido` int NOT NULL,
  `data_competencia` date DEFAULT NULL,
  `estado_local_prestacao_servico` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cidade_local_prestacao_servico` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valor_deducoes` decimal(16,7) DEFAULT NULL,
  `desconto_incondicional` decimal(16,7) DEFAULT NULL,
  `desconto_condicional` decimal(16,7) DEFAULT NULL,
  `outras_retencoes` decimal(16,7) DEFAULT NULL,
  `aliquota_iss` decimal(7,2) DEFAULT NULL,
  `aliquota_pis` decimal(7,2) DEFAULT NULL,
  `aliquota_cofins` decimal(7,2) DEFAULT NULL,
  `aliquota_inss` decimal(7,2) DEFAULT NULL,
  `aliquota_ir` decimal(7,2) DEFAULT NULL,
  `aliquota_csll` decimal(7,2) DEFAULT NULL,
  `intermediador` enum('n','f','j') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `documento_intermediador` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nome_intermediador` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `im_intermediador` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `responsavel_retencao_iss` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `nfse_servicos_nfse_id_foreign` (`nfse_id`),
  KEY `nfse_servicos_servico_id_foreign` (`servico_id`),
  CONSTRAINT `nfse_servicos_nfse_id_foreign` FOREIGN KEY (`nfse_id`) REFERENCES `nfses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `nfse_servicos_servico_id_foreign` FOREIGN KEY (`servico_id`) REFERENCES `servicos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nfse_servicos`
--

LOCK TABLES `nfse_servicos` WRITE;
/*!40000 ALTER TABLE `nfse_servicos` DISABLE KEYS */;
/*!40000 ALTER TABLE `nfse_servicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nfses`
--

DROP TABLE IF EXISTS `nfses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nfses` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `valor_total` decimal(16,7) NOT NULL,
  `estado` enum('novo','rejeitado','aprovado','cancelado','processando') COLLATE utf8mb4_unicode_ci NOT NULL,
  `serie` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_verificacao` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_nfse` int NOT NULL,
  `url_xml` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url_pdf_nfse` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url_pdf_rps` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `documento` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `razao_social` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `im` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ie` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cep` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `complemento` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cidade_id` int unsigned NOT NULL,
  `email` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `natureza_operacao` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uuid` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `nfses_empresa_id_foreign` (`empresa_id`),
  KEY `nfses_filial_id_foreign` (`filial_id`),
  KEY `nfses_cliente_id_foreign` (`cliente_id`),
  KEY `nfses_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `nfses_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidades` (`id`) ON DELETE CASCADE,
  CONSTRAINT `nfses_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `nfses_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `nfses_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nfses`
--

LOCK TABLES `nfses` WRITE;
/*!40000 ALTER TABLE `nfses` DISABLE KEYS */;
/*!40000 ALTER TABLE `nfses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nuvem_shop_configs`
--

DROP TABLE IF EXISTS `nuvem_shop_configs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nuvem_shop_configs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `client_id` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `client_secret` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `email` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `nuvem_shop_configs_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `nuvem_shop_configs_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nuvem_shop_configs`
--

LOCK TABLES `nuvem_shop_configs` WRITE;
/*!40000 ALTER TABLE `nuvem_shop_configs` DISABLE KEYS */;
/*!40000 ALTER TABLE `nuvem_shop_configs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nuvem_shop_item_pedidos`
--

DROP TABLE IF EXISTS `nuvem_shop_item_pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nuvem_shop_item_pedidos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `quantidade` decimal(8,2) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `nuvem_shop_item_pedidos_pedido_id_foreign` (`pedido_id`),
  KEY `nuvem_shop_item_pedidos_produto_id_foreign` (`produto_id`),
  CONSTRAINT `nuvem_shop_item_pedidos_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `nuvem_shop_pedidos` (`id`),
  CONSTRAINT `nuvem_shop_item_pedidos_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nuvem_shop_item_pedidos`
--

LOCK TABLES `nuvem_shop_item_pedidos` WRITE;
/*!40000 ALTER TABLE `nuvem_shop_item_pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `nuvem_shop_item_pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nuvem_shop_pedidos`
--

DROP TABLE IF EXISTS `nuvem_shop_pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nuvem_shop_pedidos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned DEFAULT NULL,
  `pedido_id` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `observacao` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cliente_id` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_nfe` int NOT NULL DEFAULT '0',
  `status_envio` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gateway` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_pagamento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `venda_id` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `nuvem_shop_pedidos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `nuvem_shop_pedidos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nuvem_shop_pedidos`
--

LOCK TABLES `nuvem_shop_pedidos` WRITE;
/*!40000 ALTER TABLE `nuvem_shop_pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `nuvem_shop_pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orcamentos`
--

DROP TABLE IF EXISTS `orcamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orcamentos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `natureza_id` int unsigned DEFAULT NULL,
  `frete_id` int unsigned DEFAULT NULL,
  `transportadora_id` int unsigned DEFAULT NULL,
  `valor_total` decimal(16,7) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `acrescimo` decimal(10,2) NOT NULL,
  `forma_pagamento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_pagamento` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_enviado` tinyint(1) NOT NULL,
  `validade` date NOT NULL,
  `data_entrega` date DEFAULT NULL,
  `venda_id` int NOT NULL,
  `data_retroativa` date DEFAULT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `vendedor_id` int DEFAULT NULL,
  `ecommerce` tinyint(1) DEFAULT NULL,
  `numero_sequencial` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orcamentos_empresa_id_foreign` (`empresa_id`),
  KEY `orcamentos_cliente_id_foreign` (`cliente_id`),
  KEY `orcamentos_usuario_id_foreign` (`usuario_id`),
  KEY `orcamentos_natureza_id_foreign` (`natureza_id`),
  KEY `orcamentos_frete_id_foreign` (`frete_id`),
  KEY `orcamentos_transportadora_id_foreign` (`transportadora_id`),
  KEY `orcamentos_filial_id_foreign` (`filial_id`),
  CONSTRAINT `orcamentos_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `orcamentos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orcamentos_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orcamentos_frete_id_foreign` FOREIGN KEY (`frete_id`) REFERENCES `fretes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orcamentos_natureza_id_foreign` FOREIGN KEY (`natureza_id`) REFERENCES `natureza_operacaos` (`id`),
  CONSTRAINT `orcamentos_transportadora_id_foreign` FOREIGN KEY (`transportadora_id`) REFERENCES `transportadoras` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orcamentos_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orcamentos`
--

LOCK TABLES `orcamentos` WRITE;
/*!40000 ALTER TABLE `orcamentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `orcamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ordem_servicos`
--

DROP TABLE IF EXISTS `ordem_servicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ordem_servicos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `numero_sequencial` int NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `estado` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pd',
  `descricao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `forma_pagamento` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL DEFAULT '0.00',
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `data_prevista_finalizacao` date NOT NULL DEFAULT '1981-01-01',
  `NfNumero` int NOT NULL DEFAULT '0',
  `desconto` decimal(10,2) DEFAULT NULL,
  `acrescimo` decimal(10,2) DEFAULT NULL,
  `observacao` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `venda_id` int NOT NULL DEFAULT '0',
  `nfse_id` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ordem_servicos_empresa_id_foreign` (`empresa_id`),
  KEY `ordem_servicos_cliente_id_foreign` (`cliente_id`),
  KEY `ordem_servicos_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `ordem_servicos_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ordem_servicos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ordem_servicos_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ordem_servicos`
--

LOCK TABLES `ordem_servicos` WRITE;
/*!40000 ALTER TABLE `ordem_servicos` DISABLE KEYS */;
/*!40000 ALTER TABLE `ordem_servicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pack_produto_deliveries`
--

DROP TABLE IF EXISTS `pack_produto_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pack_produto_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pack_produto_deliveries`
--

LOCK TABLES `pack_produto_deliveries` WRITE;
/*!40000 ALTER TABLE `pack_produto_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `pack_produto_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pagamento_pedido_ifoods`
--

DROP TABLE IF EXISTS `pagamento_pedido_ifoods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagamento_pedido_ifoods` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` int unsigned NOT NULL,
  `forma_pagamento` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_pagamento` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bandeira_cartao` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pagamento_pedido_ifoods_pedido_id_foreign` (`pedido_id`),
  CONSTRAINT `pagamento_pedido_ifoods_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedido_ifoods` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagamento_pedido_ifoods`
--

LOCK TABLES `pagamento_pedido_ifoods` WRITE;
/*!40000 ALTER TABLE `pagamento_pedido_ifoods` DISABLE KEYS */;
/*!40000 ALTER TABLE `pagamento_pedido_ifoods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pais`
--

DROP TABLE IF EXISTS `pais`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pais` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `codigo` int NOT NULL,
  `nome` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=246 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pais`
--

LOCK TABLES `pais` WRITE;
/*!40000 ALTER TABLE `pais` DISABLE KEYS */;
INSERT INTO `pais` VALUES (1,132,'Afeganistão','2023-08-23 12:55:49','2023-08-23 12:55:49'),(2,7560,'África do Sul','2023-08-23 12:55:49','2023-08-23 12:55:49'),(3,175,'Albânia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(4,230,'Alemanha','2023-08-23 12:55:49','2023-08-23 12:55:49'),(5,370,'Andorra Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(6,400,'Angola','2023-08-23 12:55:49','2023-08-23 12:55:49'),(7,418,'Anguilla Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(8,434,'Antigua e Barbuda Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(9,477,'Antilhas Holandesas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(10,531,'Arábia Saudita','2023-08-23 12:55:49','2023-08-23 12:55:49'),(11,590,'Argélia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(12,639,'Argentina','2023-08-23 12:55:49','2023-08-23 12:55:49'),(13,647,'Armênia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(14,655,'Aruba','2023-08-23 12:55:49','2023-08-23 12:55:49'),(15,698,'Austrália','2023-08-23 12:55:49','2023-08-23 12:55:49'),(16,728,'Áustria','2023-08-23 12:55:49','2023-08-23 12:55:49'),(17,736,'Azerbaijão, República do','2023-08-23 12:55:49','2023-08-23 12:55:49'),(18,779,'Bahamas, Ilhas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(19,809,'Bahrein, Ilhas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(20,817,'Bangladesh','2023-08-23 12:55:49','2023-08-23 12:55:49'),(21,833,'Barbados Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(22,850,'Belarus','2023-08-23 12:55:49','2023-08-23 12:55:49'),(23,876,'Bélgica','2023-08-23 12:55:49','2023-08-23 12:55:49'),(24,884,'Belize Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(25,2291,'Benin','2023-08-23 12:55:49','2023-08-23 12:55:49'),(26,906,'    Bermudas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(27,973,'Bolívia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(28,981,'Bósnia-Herzegovina','2023-08-23 12:55:49','2023-08-23 12:55:49'),(29,1015,'Botsuana','2023-08-23 12:55:49','2023-08-23 12:55:49'),(30,1058,'Brasil','2023-08-23 12:55:49','2023-08-23 12:55:49'),(31,1082,'Brunei','2023-08-23 12:55:49','2023-08-23 12:55:49'),(32,1112,'Bulgária, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(33,310,'Burkina Faso','2023-08-23 12:55:49','2023-08-23 12:55:49'),(34,1155,'Burundi','2023-08-23 12:55:49','2023-08-23 12:55:49'),(35,1198,'Butão','2023-08-23 12:55:49','2023-08-23 12:55:49'),(36,1279,'Cabo Verde, República de','2023-08-23 12:55:49','2023-08-23 12:55:49'),(37,1457,'Camarões','2023-08-23 12:55:49','2023-08-23 12:55:49'),(38,1414,'Camboja','2023-08-23 12:55:49','2023-08-23 12:55:49'),(39,1490,'Canadá','2023-08-23 12:55:49','2023-08-23 12:55:49'),(40,1504,'Canal, Ilhas do (Jersey e Guernsey) Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(41,1511,'Canárias, Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(42,1546,'Catar','2023-08-23 12:55:49','2023-08-23 12:55:49'),(43,1376,'Cayman, Ilhas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(44,1538,'Cazaquistão, República do','2023-08-23 12:55:49','2023-08-23 12:55:49'),(45,7889,'Chade','2023-08-23 12:55:49','2023-08-23 12:55:49'),(46,1589,'Chile','2023-08-23 12:55:49','2023-08-23 12:55:49'),(47,1600,'China, República Popular da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(48,1635,'Chipre Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(49,5118,'Christmas, Ilha (Navidad)','2023-08-23 12:55:49','2023-08-23 12:55:49'),(50,7412,'Cingapura','2023-08-23 12:55:49','2023-08-23 12:55:49'),(51,1651,'Cocos (Keeling), Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(52,1694,'Colômbia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(53,1732,'Comores, Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(54,8885,'Congo, República Democrática do','2023-08-23 12:55:49','2023-08-23 12:55:49'),(55,1775,'Congo, República do','2023-08-23 12:55:49','2023-08-23 12:55:49'),(56,1830,'Cook, Ilhas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(57,1872,'Coréia, Rep. Pop. Democrática da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(58,1902,'Coréia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(59,1937,'Costa do Marfim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(60,1961,'Costa Rica  Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(61,1988,'Coveite','2023-08-23 12:55:49','2023-08-23 12:55:49'),(62,1953,'Croácia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(63,1996,'Cuba','2023-08-23 12:55:49','2023-08-23 12:55:49'),(64,2321,'Dinamarca','2023-08-23 12:55:49','2023-08-23 12:55:49'),(65,7838,'Djibuti Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(66,2356,'Dominica, Ilha Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(67,2402,'Egito','2023-08-23 12:55:49','2023-08-23 12:55:49'),(68,6874,'El Salvador','2023-08-23 12:55:49','2023-08-23 12:55:49'),(69,2445,'Emirados Árabes Unidos','2023-08-23 12:55:49','2023-08-23 12:55:49'),(70,2399,'Equador','2023-08-23 12:55:49','2023-08-23 12:55:49'),(71,2437,'Eritréia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(72,6289,'Escócia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(73,2470,'Eslovaca, República','2023-08-23 12:55:49','2023-08-23 12:55:49'),(74,2461,'Eslovênia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(75,2453,'Espanha','2023-08-23 12:55:49','2023-08-23 12:55:49'),(76,2496,'Estados Unidos','2023-08-23 12:55:49','2023-08-23 12:55:49'),(77,2518,'Estônia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(78,2534,'Etiópia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(79,2550,'Falkland (Ilhas Malvinas)','2023-08-23 12:55:49','2023-08-23 12:55:49'),(80,2593,'Feroe, Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(81,8702,'Fiji','2023-08-23 12:55:49','2023-08-23 12:55:49'),(82,2674,'Filipinas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(83,2712,'Finlândia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(84,1619,'Formosa (Taiwan)','2023-08-23 12:55:49','2023-08-23 12:55:49'),(85,2755,'França','2023-08-23 12:55:49','2023-08-23 12:55:49'),(86,2810,'Gabão','2023-08-23 12:55:49','2023-08-23 12:55:49'),(87,6289,'Gales, País de','2023-08-23 12:55:49','2023-08-23 12:55:49'),(88,2852,'Gâmbia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(89,2895,'Gana','2023-08-23 12:55:49','2023-08-23 12:55:49'),(90,2917,'Geórgia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(91,2933,'Gibraltar Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(92,6289,'Grã-Bretanha','2023-08-23 12:55:49','2023-08-23 12:55:49'),(93,2976,'Granada Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(94,3018,'Grécia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(95,3050,'Groenlândia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(96,3093,'Guadalupe','2023-08-23 12:55:49','2023-08-23 12:55:49'),(97,3131,'Guam','2023-08-23 12:55:49','2023-08-23 12:55:49'),(98,3174,'Guatemala','2023-08-23 12:55:49','2023-08-23 12:55:49'),(99,3379,'Guiana','2023-08-23 12:55:49','2023-08-23 12:55:49'),(100,3255,'Guiana Francesa','2023-08-23 12:55:49','2023-08-23 12:55:49'),(101,3298,'Guiné','2023-08-23 12:55:49','2023-08-23 12:55:49'),(102,3344,'Guiné-Bissau','2023-08-23 12:55:49','2023-08-23 12:55:49'),(103,3310,'Guiné-Equatorial','2023-08-23 12:55:49','2023-08-23 12:55:49'),(104,3417,'Haiti','2023-08-23 12:55:49','2023-08-23 12:55:49'),(105,5738,'Holanda (Países Baixos)','2023-08-23 12:55:49','2023-08-23 12:55:49'),(106,3450,'Honduras','2023-08-23 12:55:49','2023-08-23 12:55:49'),(107,3514,'Hong Kong, Região Adm. Especial','2023-08-23 12:55:49','2023-08-23 12:55:49'),(108,3557,'Hungria, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(109,3573,'Iêmen','2023-08-23 12:55:49','2023-08-23 12:55:49'),(110,3611,'Índia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(111,3654,'Indonésia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(112,6289,'Inglaterra','2023-08-23 12:55:49','2023-08-23 12:55:49'),(113,3727,'Irã, República Islâmica do','2023-08-23 12:55:49','2023-08-23 12:55:49'),(114,3697,'Iraque','2023-08-23 12:55:49','2023-08-23 12:55:49'),(115,3751,'Irlanda','2023-08-23 12:55:49','2023-08-23 12:55:49'),(116,6289,'Irlanda do Norte','2023-08-23 12:55:49','2023-08-23 12:55:49'),(117,3794,'Islândia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(118,3832,'Israel','2023-08-23 12:55:49','2023-08-23 12:55:49'),(119,3867,'Itália','2023-08-23 12:55:49','2023-08-23 12:55:49'),(120,3883,'Iugoslávia, República Fed. da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(121,3913,'Jamaica','2023-08-23 12:55:49','2023-08-23 12:55:49'),(122,3999,'Japão','2023-08-23 12:55:49','2023-08-23 12:55:49'),(123,3964,'Johnston, Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(124,4030,'Jordânia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(125,4111,'Kiribati','2023-08-23 12:55:49','2023-08-23 12:55:49'),(126,4200,'Laos, Rep. Pop. Democrática do','2023-08-23 12:55:49','2023-08-23 12:55:49'),(127,4235,'Lebuan Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(128,4260,'Lesoto','2023-08-23 12:55:49','2023-08-23 12:55:49'),(129,4278,'Letônia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(130,4316,'Líbano','2023-08-23 12:55:49','2023-08-23 12:55:49'),(131,4340,'Libéria Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(132,4383,'Líbia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(133,4405,'Liechtenstein Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(134,4421,'Lituânia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(135,4456,'Luxemburgo','2023-08-23 12:55:49','2023-08-23 12:55:49'),(136,4472,'Macau','2023-08-23 12:55:49','2023-08-23 12:55:49'),(137,4499,'Macedônia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(138,4502,'Madagascar','2023-08-23 12:55:49','2023-08-23 12:55:49'),(139,4525,'Madeira, Ilha da Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(140,4553,'Malásia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(141,4588,'Malavi','2023-08-23 12:55:49','2023-08-23 12:55:49'),(142,4618,'Maldivas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(143,4642,'Máli','2023-08-23 12:55:49','2023-08-23 12:55:49'),(144,4677,'Malta Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(145,3595,'Man, Ilhas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(146,4723,'Marianas do Norte','2023-08-23 12:55:49','2023-08-23 12:55:49'),(147,4740,'Marrocos','2023-08-23 12:55:49','2023-08-23 12:55:49'),(148,4766,'Marshall, Ilhas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(149,4774,'Martinica','2023-08-23 12:55:49','2023-08-23 12:55:49'),(150,4855,'Maurício Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(151,4880,'Mauritânia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(152,4936,'México','2023-08-23 12:55:49','2023-08-23 12:55:49'),(153,930,'Mianmar (Birmânia)','2023-08-23 12:55:49','2023-08-23 12:55:49'),(154,4995,'Micronésia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(155,4901,'Midway, Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(156,5053,'Moçambique','2023-08-23 12:55:49','2023-08-23 12:55:49'),(157,4944,'Moldávia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(158,4952,'Mônaco Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(159,4979,'Mongólia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(160,5010,'Montserrat, Ilhas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(161,5070,'Namíbia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(162,5088,'Nauru Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(163,5177,'Nepal','2023-08-23 12:55:49','2023-08-23 12:55:49'),(164,5215,'Nicarágua','2023-08-23 12:55:49','2023-08-23 12:55:49'),(165,5258,'Niger','2023-08-23 12:55:49','2023-08-23 12:55:49'),(166,5282,'Nigéria','2023-08-23 12:55:49','2023-08-23 12:55:49'),(167,5312,'Niue, Ilha Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(168,5355,'Norfolk, Ilha','2023-08-23 12:55:49','2023-08-23 12:55:49'),(169,5380,'Noruega','2023-08-23 12:55:49','2023-08-23 12:55:49'),(170,5428,'Nova Caledônia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(171,5487,'Nova Zelândia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(172,5568,'Omã','2023-08-23 12:55:49','2023-08-23 12:55:49'),(173,5738,'Países Baixos (Holanda)','2023-08-23 12:55:49','2023-08-23 12:55:49'),(174,5754,'Palau','2023-08-23 12:55:49','2023-08-23 12:55:49'),(175,5800,'Panamá Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(176,5452,'Papua Nova Guiné','2023-08-23 12:55:49','2023-08-23 12:55:49'),(177,5762,'Paquistão','2023-08-23 12:55:49','2023-08-23 12:55:49'),(178,5860,'Paraguai','2023-08-23 12:55:49','2023-08-23 12:55:49'),(179,5894,'Peru','2023-08-23 12:55:49','2023-08-23 12:55:49'),(180,5932,'Pitcairn, Ilha','2023-08-23 12:55:49','2023-08-23 12:55:49'),(181,5991,'Polinésia Francesa','2023-08-23 12:55:49','2023-08-23 12:55:49'),(182,6033,'Polônia, República da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(183,6114,'Porto Rico','2023-08-23 12:55:49','2023-08-23 12:55:49'),(184,6076,'Portugal','2023-08-23 12:55:49','2023-08-23 12:55:49'),(185,6238,'Quênia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(186,6254,'Quirguiz, República','2023-08-23 12:55:49','2023-08-23 12:55:49'),(187,6289,'Reino Unido','2023-08-23 12:55:49','2023-08-23 12:55:49'),(188,6408,'República Centro-Africana','2023-08-23 12:55:49','2023-08-23 12:55:49'),(189,6475,'República Dominicana','2023-08-23 12:55:49','2023-08-23 12:55:49'),(190,6602,'Reunião, Ilha','2023-08-23 12:55:49','2023-08-23 12:55:49'),(191,6700,'Romênia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(192,6750,'Ruanda','2023-08-23 12:55:49','2023-08-23 12:55:49'),(193,6769,'Rússia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(194,6858,'Saara Ocidental','2023-08-23 12:55:49','2023-08-23 12:55:49'),(195,6777,'Salomão, Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(196,6904,'Samoa Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(197,6912,'Samoa Americana','2023-08-23 12:55:49','2023-08-23 12:55:49'),(198,6971,'San Marino Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(199,7102,'Santa Helena','2023-08-23 12:55:49','2023-08-23 12:55:49'),(200,7153,'Santa Lúcia Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(201,6955,'São Cristóvão e Neves Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(202,7005,'São Pedro e Miquelon','2023-08-23 12:55:49','2023-08-23 12:55:49'),(203,7200,'São Tomé e Príncipe, Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(204,7056,'São Vicente e Granadinas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(205,7285,'Senegal','2023-08-23 12:55:49','2023-08-23 12:55:49'),(206,7358,'Serra Leoa','2023-08-23 12:55:49','2023-08-23 12:55:49'),(207,7315,'Seychelles Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(208,7447,'Síria, República Árabe da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(209,7480,'Somália','2023-08-23 12:55:49','2023-08-23 12:55:49'),(210,7501,'Sri Lanka','2023-08-23 12:55:49','2023-08-23 12:55:49'),(211,7544,'Suazilândia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(212,7595,'Sudão','2023-08-23 12:55:49','2023-08-23 12:55:49'),(213,7641,'Suécia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(214,7676,'Suíça','2023-08-23 12:55:49','2023-08-23 12:55:49'),(215,7706,'Suriname','2023-08-23 12:55:49','2023-08-23 12:55:49'),(216,7722,'Tadjiquistão','2023-08-23 12:55:49','2023-08-23 12:55:49'),(217,7765,'Tailândia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(218,7803,'Tanzânia, República Unida da','2023-08-23 12:55:49','2023-08-23 12:55:49'),(219,7919,'Tcheca, República','2023-08-23 12:55:49','2023-08-23 12:55:49'),(220,7820,'Território Britânico Oc. Índico ','2023-08-23 12:55:49','2023-08-23 12:55:49'),(221,7951,'Timor Leste','2023-08-23 12:55:49','2023-08-23 12:55:49'),(222,8001,'Togo','2023-08-23 12:55:49','2023-08-23 12:55:49'),(223,8109,'Tonga Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(224,8052,'Toquelau, Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(225,8150,'Trinidad e Tobago','2023-08-23 12:55:49','2023-08-23 12:55:49'),(226,8206,'Tunísia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(227,8230,'Turcas e Caicos, Ilhas Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(228,8249,'Turcomenistão, República do','2023-08-23 12:55:49','2023-08-23 12:55:49'),(229,8273,'Turquia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(230,8281,'Tuvalu','2023-08-23 12:55:49','2023-08-23 12:55:49'),(231,8311,'Ucrânia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(232,8338,'Uganda','2023-08-23 12:55:49','2023-08-23 12:55:49'),(233,8451,'Uruguai','2023-08-23 12:55:49','2023-08-23 12:55:49'),(234,8478,'Uzbequistão, República do','2023-08-23 12:55:49','2023-08-23 12:55:49'),(235,5517,'Vanuatu Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(236,8486,'Vaticano, Estado da Cidade do','2023-08-23 12:55:49','2023-08-23 12:55:49'),(237,8508,'Venezuela','2023-08-23 12:55:49','2023-08-23 12:55:49'),(238,8583,'Vietnã','2023-08-23 12:55:49','2023-08-23 12:55:49'),(239,8630,'Virgens, Ilhas (Britânicas) Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(240,8664,'Virgens, Ilhas (E.U.A.) Sim','2023-08-23 12:55:49','2023-08-23 12:55:49'),(241,8737,'Wake, Ilha','2023-08-23 12:55:49','2023-08-23 12:55:49'),(242,8753,'Wallis e Futuna, Ilhas','2023-08-23 12:55:49','2023-08-23 12:55:49'),(243,8907,'Zâmbia','2023-08-23 12:55:49','2023-08-23 12:55:49'),(244,6653,'Zimbábue','2023-08-23 12:55:50','2023-08-23 12:55:50'),(245,8958,'Zona do Canal do Panamá','2023-08-23 12:55:50','2023-08-23 12:55:50');
/*!40000 ALTER TABLE `pais` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `plano_id` int unsigned NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `transacao_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `forma_pagamento` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_detalhe` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_boleto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `qr_code_base64` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `qr_code` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payments_empresa_id_foreign` (`empresa_id`),
  KEY `payments_plano_id_foreign` (`plano_id`),
  CONSTRAINT `payments_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payments_plano_id_foreign` FOREIGN KEY (`plano_id`) REFERENCES `plano_empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_deletes`
--

DROP TABLE IF EXISTS `pedido_deletes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_deletes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `produto` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pedido_id` int NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_insercao` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantidade` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_deletes_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `pedido_deletes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_deletes`
--

LOCK TABLES `pedido_deletes` WRITE;
/*!40000 ALTER TABLE `pedido_deletes` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_deletes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_deliveries`
--

DROP TABLE IF EXISTS `pedido_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valor_total` decimal(10,2) NOT NULL,
  `troco_para` decimal(10,2) NOT NULL,
  `forma_pagamento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('novo','aprovado','cancelado','finalizado') COLLATE utf8mb4_unicode_ci NOT NULL,
  `motivoEstado` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `endereco_id` int unsigned DEFAULT NULL,
  `cupom_id` int unsigned DEFAULT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `valor_entrega` decimal(10,2) NOT NULL,
  `app` tinyint(1) NOT NULL,
  `qr_code_base64` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `qr_code` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `transacao_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `status_pagamento` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `pedido_lido` tinyint(1) NOT NULL DEFAULT '0',
  `horario_cricao` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `horario_leitura` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `horario_entrega` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_deliveries_empresa_id_foreign` (`empresa_id`),
  KEY `pedido_deliveries_cliente_id_foreign` (`cliente_id`),
  KEY `pedido_deliveries_endereco_id_foreign` (`endereco_id`),
  KEY `pedido_deliveries_cupom_id_foreign` (`cupom_id`),
  CONSTRAINT `pedido_deliveries_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedido_deliveries_cupom_id_foreign` FOREIGN KEY (`cupom_id`) REFERENCES `codigo_descontos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedido_deliveries_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedido_deliveries_endereco_id_foreign` FOREIGN KEY (`endereco_id`) REFERENCES `endereco_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_deliveries`
--

LOCK TABLES `pedido_deliveries` WRITE;
/*!40000 ALTER TABLE `pedido_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_ecommerces`
--

DROP TABLE IF EXISTS `pedido_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `endereco_id` int unsigned DEFAULT NULL,
  `status` int NOT NULL,
  `status_preparacao` int NOT NULL,
  `codigo_rastreio` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor_total` decimal(10,2) NOT NULL,
  `valor_frete` decimal(10,2) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `tipo_frete` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `venda_id` int NOT NULL DEFAULT '0',
  `numero_nfe` int NOT NULL DEFAULT '0',
  `observacao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rand_pedido` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `link_boleto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `qr_code_base64` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `qr_code` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `transacao_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `forma_pagamento` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `status_pagamento` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `status_detalhe` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `hash` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `cupom_desconto` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modelo_orcamento` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_ecommerces_empresa_id_foreign` (`empresa_id`),
  KEY `pedido_ecommerces_cliente_id_foreign` (`cliente_id`),
  KEY `pedido_ecommerces_endereco_id_foreign` (`endereco_id`),
  CONSTRAINT `pedido_ecommerces_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_ecommerces` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedido_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedido_ecommerces_endereco_id_foreign` FOREIGN KEY (`endereco_id`) REFERENCES `endereco_ecommerces` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_ecommerces`
--

LOCK TABLES `pedido_ecommerces` WRITE;
/*!40000 ALTER TABLE `pedido_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_ifoods`
--

DROP TABLE IF EXISTS `pedido_ifoods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_ifoods` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pedido_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_pedido` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `tipo_pedido` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `endereco` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bairro` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cep` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nome_cliente` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_cliente` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefone_cliente` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valor_produtos` decimal(10,2) DEFAULT NULL,
  `valor_entrega` decimal(10,2) DEFAULT NULL,
  `valor_total` decimal(10,2) DEFAULT NULL,
  `taxas_adicionais` decimal(10,2) DEFAULT NULL,
  `cpf_na_nota` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_leitura` tinyint(1) NOT NULL DEFAULT '0',
  `status_driver` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_ifoods_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `pedido_ifoods_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_ifoods`
--

LOCK TABLES `pedido_ifoods` WRITE;
/*!40000 ALTER TABLE `pedido_ifoods` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_ifoods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_mesas`
--

DROP TABLE IF EXISTS `pedido_mesas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_mesas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `valor_total` decimal(10,2) DEFAULT NULL,
  `forma_pagamento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacao` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('fechado','aberto','concluido','recusado') COLLATE utf8mb4_unicode_ci NOT NULL,
  `uid` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_cliente` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone_cliente` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mesa_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_mesas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `pedido_mesas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_mesas`
--

LOCK TABLES `pedido_mesas` WRITE;
/*!40000 ALTER TABLE `pedido_mesas` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_mesas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_motoboys`
--

DROP TABLE IF EXISTS `pedido_motoboys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_motoboys` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `motoboy_id` int unsigned DEFAULT NULL,
  `pedido_id` int unsigned DEFAULT NULL,
  `valor` decimal(7,2) NOT NULL,
  `status_pagamento` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_motoboys_motoboy_id_foreign` (`motoboy_id`),
  KEY `pedido_motoboys_pedido_id_foreign` (`pedido_id`),
  CONSTRAINT `pedido_motoboys_motoboy_id_foreign` FOREIGN KEY (`motoboy_id`) REFERENCES `motoboys` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedido_motoboys_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedido_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_motoboys`
--

LOCK TABLES `pedido_motoboys` WRITE;
/*!40000 ALTER TABLE `pedido_motoboys` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_motoboys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_pag_seguros`
--

DROP TABLE IF EXISTS `pedido_pag_seguros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_pag_seguros` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `pedido_delivery_id` int unsigned NOT NULL,
  `numero_cartao` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_impresso` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_transacao` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bandeira` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parcelas` int NOT NULL,
  `status` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_pag_seguros_pedido_delivery_id_foreign` (`pedido_delivery_id`),
  CONSTRAINT `pedido_pag_seguros_pedido_delivery_id_foreign` FOREIGN KEY (`pedido_delivery_id`) REFERENCES `pedido_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_pag_seguros`
--

LOCK TABLES `pedido_pag_seguros` WRITE;
/*!40000 ALTER TABLE `pedido_pag_seguros` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_pag_seguros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_qr_code_clientes`
--

DROP TABLE IF EXISTS `pedido_qr_code_clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_qr_code_clientes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `pedido_id` int unsigned DEFAULT NULL,
  `hash` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_qr_code_clientes_empresa_id_foreign` (`empresa_id`),
  KEY `pedido_qr_code_clientes_pedido_id_foreign` (`pedido_id`),
  CONSTRAINT `pedido_qr_code_clientes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedido_qr_code_clientes_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_qr_code_clientes`
--

LOCK TABLES `pedido_qr_code_clientes` WRITE;
/*!40000 ALTER TABLE `pedido_qr_code_clientes` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_qr_code_clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `comanda` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `mesa_id` int unsigned DEFAULT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `bairro_id` int unsigned DEFAULT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `desativado` tinyint(1) NOT NULL,
  `referencia_cliete` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `mesa_ativa` tinyint(1) NOT NULL DEFAULT '1',
  `fechar_mesa` tinyint(1) NOT NULL DEFAULT '1',
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedidos_empresa_id_foreign` (`empresa_id`),
  KEY `pedidos_mesa_id_foreign` (`mesa_id`),
  KEY `pedidos_cliente_id_foreign` (`cliente_id`),
  KEY `pedidos_bairro_id_foreign` (`bairro_id`),
  CONSTRAINT `pedidos_bairro_id_foreign` FOREIGN KEY (`bairro_id`) REFERENCES `bairro_deliveries` (`id`),
  CONSTRAINT `pedidos_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `pedidos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedidos_mesa_id_foreign` FOREIGN KEY (`mesa_id`) REFERENCES `mesas` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `percursos`
--

DROP TABLE IF EXISTS `percursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `percursos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mdfe_id` int unsigned NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `percursos_mdfe_id_foreign` (`mdfe_id`),
  CONSTRAINT `percursos_mdfe_id_foreign` FOREIGN KEY (`mdfe_id`) REFERENCES `mdves` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `percursos`
--

LOCK TABLES `percursos` WRITE;
/*!40000 ALTER TABLE `percursos` DISABLE KEYS */;
/*!40000 ALTER TABLE `percursos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `perfil_acessos`
--

DROP TABLE IF EXISTS `perfil_acessos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `perfil_acessos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permissao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `perfil_acessos`
--

LOCK TABLES `perfil_acessos` WRITE;
/*!40000 ALTER TABLE `perfil_acessos` DISABLE KEYS */;
/*!40000 ALTER TABLE `perfil_acessos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesquisa_respostas`
--

DROP TABLE IF EXISTS `pesquisa_respostas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pesquisa_respostas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned DEFAULT NULL,
  `pesquisa_id` int unsigned DEFAULT NULL,
  `resposta` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `nota` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pesquisa_respostas_empresa_id_foreign` (`empresa_id`),
  KEY `pesquisa_respostas_pesquisa_id_foreign` (`pesquisa_id`),
  CONSTRAINT `pesquisa_respostas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pesquisa_respostas_pesquisa_id_foreign` FOREIGN KEY (`pesquisa_id`) REFERENCES `pesquisas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesquisa_respostas`
--

LOCK TABLES `pesquisa_respostas` WRITE;
/*!40000 ALTER TABLE `pesquisa_respostas` DISABLE KEYS */;
/*!40000 ALTER TABLE `pesquisa_respostas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesquisas`
--

DROP TABLE IF EXISTS `pesquisas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pesquisas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `titulo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `maximo_acessos` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesquisas`
--

LOCK TABLES `pesquisas` WRITE;
/*!40000 ALTER TABLE `pesquisas` DISABLE KEYS */;
/*!40000 ALTER TABLE `pesquisas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plano_empresa_representantes`
--

DROP TABLE IF EXISTS `plano_empresa_representantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `plano_empresa_representantes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `plano_id` int unsigned NOT NULL,
  `representante_id` int unsigned NOT NULL,
  `expiracao` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `plano_empresa_representantes_empresa_id_foreign` (`empresa_id`),
  KEY `plano_empresa_representantes_plano_id_foreign` (`plano_id`),
  KEY `plano_empresa_representantes_representante_id_foreign` (`representante_id`),
  CONSTRAINT `plano_empresa_representantes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `plano_empresa_representantes_plano_id_foreign` FOREIGN KEY (`plano_id`) REFERENCES `planos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `plano_empresa_representantes_representante_id_foreign` FOREIGN KEY (`representante_id`) REFERENCES `representantes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plano_empresa_representantes`
--

LOCK TABLES `plano_empresa_representantes` WRITE;
/*!40000 ALTER TABLE `plano_empresa_representantes` DISABLE KEYS */;
/*!40000 ALTER TABLE `plano_empresa_representantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plano_empresas`
--

DROP TABLE IF EXISTS `plano_empresas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `plano_empresas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `plano_id` int unsigned NOT NULL,
  `expiracao` date NOT NULL,
  `mensagem_alerta` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `plano_empresas_empresa_id_foreign` (`empresa_id`),
  KEY `plano_empresas_plano_id_foreign` (`plano_id`),
  CONSTRAINT `plano_empresas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `plano_empresas_plano_id_foreign` FOREIGN KEY (`plano_id`) REFERENCES `planos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plano_empresas`
--

LOCK TABLES `plano_empresas` WRITE;
/*!40000 ALTER TABLE `plano_empresas` DISABLE KEYS */;
/*!40000 ALTER TABLE `plano_empresas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `planos`
--

DROP TABLE IF EXISTS `planos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(6,2) NOT NULL,
  `maximo_clientes` int NOT NULL,
  `maximo_produtos` int NOT NULL,
  `maximo_fornecedores` int NOT NULL,
  `maximo_nfes` int NOT NULL,
  `maximo_nfces` int NOT NULL,
  `maximo_cte` int NOT NULL,
  `maximo_mdfe` int NOT NULL,
  `maximo_evento` int NOT NULL,
  `maximo_usuario` int NOT NULL,
  `armazenamento` int NOT NULL,
  `maximo_usuario_simultaneo` int NOT NULL,
  `delivery` tinyint(1) NOT NULL,
  `perfil_id` int NOT NULL,
  `intervalo_dias` int NOT NULL,
  `descricao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `img` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `visivel` tinyint(1) NOT NULL DEFAULT '1',
  `api_sieg` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `planos`
--

LOCK TABLES `planos` WRITE;
/*!40000 ALTER TABLE `planos` DISABLE KEYS */;
/*!40000 ALTER TABLE `planos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_blog_ecommerces`
--

DROP TABLE IF EXISTS `post_blog_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_blog_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `titulo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tags` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria_id` int unsigned NOT NULL,
  `autor_id` int unsigned NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `post_blog_ecommerces_categoria_id_foreign` (`categoria_id`),
  KEY `post_blog_ecommerces_autor_id_foreign` (`autor_id`),
  KEY `post_blog_ecommerces_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `post_blog_ecommerces_autor_id_foreign` FOREIGN KEY (`autor_id`) REFERENCES `autor_post_blog_ecommerces` (`id`) ON DELETE CASCADE,
  CONSTRAINT `post_blog_ecommerces_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_post_blog_ecommerces` (`id`) ON DELETE CASCADE,
  CONSTRAINT `post_blog_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_blog_ecommerces`
--

LOCK TABLES `post_blog_ecommerces` WRITE;
/*!40000 ALTER TABLE `post_blog_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `post_blog_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `preco_produto_ifoods`
--

DROP TABLE IF EXISTS `preco_produto_ifoods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `preco_produto_ifoods` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_ifood` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `produto_ifood_id` int unsigned NOT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `preco_produto_ifoods_produto_ifood_id_foreign` (`produto_ifood_id`),
  CONSTRAINT `preco_produto_ifoods_produto_ifood_id_foreign` FOREIGN KEY (`produto_ifood_id`) REFERENCES `produto_ifoods` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `preco_produto_ifoods`
--

LOCK TABLES `preco_produto_ifoods` WRITE;
/*!40000 ALTER TABLE `preco_produto_ifoods` DISABLE KEYS */;
/*!40000 ALTER TABLE `preco_produto_ifoods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto_deliveries`
--

DROP TABLE IF EXISTS `produto_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `categoria_id` int unsigned NOT NULL,
  `descricao_curta` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ingredientes` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `valor_anterior` decimal(10,2) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `destaque` int NOT NULL,
  `limite_diario` int NOT NULL,
  `tem_adicionais` tinyint(1) NOT NULL DEFAULT '0',
  `tipo` enum('simples','variavel') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_deliveries_empresa_id_foreign` (`empresa_id`),
  KEY `produto_deliveries_produto_id_foreign` (`produto_id`),
  KEY `produto_deliveries_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `produto_deliveries_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_produto_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produto_deliveries_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produto_deliveries_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto_deliveries`
--

LOCK TABLES `produto_deliveries` WRITE;
/*!40000 ALTER TABLE `produto_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto_destaque_master_deliveries`
--

DROP TABLE IF EXISTS `produto_destaque_master_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_destaque_master_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `categoria_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_destaque_master_deliveries_produto_id_foreign` (`produto_id`),
  KEY `produto_destaque_master_deliveries_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `produto_destaque_master_deliveries_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_destaque_master_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produto_destaque_master_deliveries_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto_destaque_master_deliveries`
--

LOCK TABLES `produto_destaque_master_deliveries` WRITE;
/*!40000 ALTER TABLE `produto_destaque_master_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto_destaque_master_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto_ecommerces`
--

DROP TABLE IF EXISTS `produto_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `categoria_id` int unsigned NOT NULL,
  `sub_categoria_id` int NOT NULL DEFAULT '0',
  `descricao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `controlar_estoque` tinyint(1) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `destaque` tinyint(1) NOT NULL,
  `cep` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor` decimal(10,2) NOT NULL,
  `percentual_desconto_view` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_ecommerces_empresa_id_foreign` (`empresa_id`),
  KEY `produto_ecommerces_produto_id_foreign` (`produto_id`),
  KEY `produto_ecommerces_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `produto_ecommerces_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_produto_ecommerces` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produto_ecommerces_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produto_ecommerces_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto_ecommerces`
--

LOCK TABLES `produto_ecommerces` WRITE;
/*!40000 ALTER TABLE `produto_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto_favorito_deliveries`
--

DROP TABLE IF EXISTS `produto_favorito_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_favorito_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_favorito_deliveries_produto_id_foreign` (`produto_id`),
  KEY `produto_favorito_deliveries_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `produto_favorito_deliveries_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produto_favorito_deliveries_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto_favorito_deliveries`
--

LOCK TABLES `produto_favorito_deliveries` WRITE;
/*!40000 ALTER TABLE `produto_favorito_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto_favorito_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto_ibpts`
--

DROP TABLE IF EXISTS `produto_ibpts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_ibpts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `codigo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nacional` decimal(5,2) NOT NULL,
  `estadual` decimal(5,2) NOT NULL,
  `importado` decimal(5,2) NOT NULL,
  `municipal` decimal(5,2) NOT NULL,
  `vigencia_inicio` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vigencia_fim` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `chave` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `versao` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fonte` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_ibpts_produto_id_foreign` (`produto_id`),
  CONSTRAINT `produto_ibpts_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto_ibpts`
--

LOCK TABLES `produto_ibpts` WRITE;
/*!40000 ALTER TABLE `produto_ibpts` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto_ibpts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto_ifoods`
--

DROP TABLE IF EXISTS `produto_ifoods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_ifoods` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `categoria_id` int unsigned NOT NULL,
  `id_ifood` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_ifood_aux` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `imagem` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `serving` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ean` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estoque` decimal(10,2) DEFAULT NULL,
  `sellingOption_minimum` int DEFAULT NULL,
  `sellingOption_incremental` int DEFAULT NULL,
  `sellingOption_averageUnit` int DEFAULT NULL,
  `sellingOption_availableUnits` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_ifoods_empresa_id_foreign` (`empresa_id`),
  KEY `produto_ifoods_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `produto_ifoods_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produto_ifoods_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto_ifoods`
--

LOCK TABLES `produto_ifoods` WRITE;
/*!40000 ALTER TABLE `produto_ifoods` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto_ifoods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto_lista_precos`
--

DROP TABLE IF EXISTS `produto_lista_precos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_lista_precos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `lista_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `percentual_lucro` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_lista_precos_lista_id_foreign` (`lista_id`),
  KEY `produto_lista_precos_produto_id_foreign` (`produto_id`),
  CONSTRAINT `produto_lista_precos_lista_id_foreign` FOREIGN KEY (`lista_id`) REFERENCES `lista_precos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produto_lista_precos_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto_lista_precos`
--

LOCK TABLES `produto_lista_precos` WRITE;
/*!40000 ALTER TABLE `produto_lista_precos` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto_lista_precos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto_os`
--

DROP TABLE IF EXISTS `produto_os`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_os` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `ordem_servico_id` int unsigned NOT NULL,
  `quantidade` int NOT NULL,
  `valor_unitario` decimal(16,7) NOT NULL,
  `sub_total` decimal(16,7) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_os_produto_id_foreign` (`produto_id`),
  KEY `produto_os_ordem_servico_id_foreign` (`ordem_servico_id`),
  CONSTRAINT `produto_os_ordem_servico_id_foreign` FOREIGN KEY (`ordem_servico_id`) REFERENCES `ordem_servicos` (`id`),
  CONSTRAINT `produto_os_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto_os`
--

LOCK TABLES `produto_os` WRITE;
/*!40000 ALTER TABLE `produto_os` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto_os` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto_pizzas`
--

DROP TABLE IF EXISTS `produto_pizzas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_pizzas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned DEFAULT NULL,
  `tamanho_id` int unsigned DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_pizzas_produto_id_foreign` (`produto_id`),
  KEY `produto_pizzas_tamanho_id_foreign` (`tamanho_id`),
  CONSTRAINT `produto_pizzas_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produto_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produto_pizzas_tamanho_id_foreign` FOREIGN KEY (`tamanho_id`) REFERENCES `tamanho_pizzas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto_pizzas`
--

LOCK TABLES `produto_pizzas` WRITE;
/*!40000 ALTER TABLE `produto_pizzas` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto_pizzas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produtos`
--

DROP TABLE IF EXISTS `produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produtos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `categoria_id` int unsigned NOT NULL,
  `sub_categoria_id` int unsigned DEFAULT NULL,
  `marca_id` int unsigned DEFAULT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cor` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia_balanca` int NOT NULL DEFAULT '0',
  `valor_venda` decimal(16,7) NOT NULL DEFAULT '0.0000000',
  `valor_compra` decimal(16,7) NOT NULL DEFAULT '0.0000000',
  `reajuste_automatico` tinyint(1) NOT NULL DEFAULT '0',
  `percentual_lucro` decimal(10,2) NOT NULL DEFAULT '0.00',
  `NCM` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `codBarras` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CEST` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CST_CSOSN` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CST_PIS` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CST_COFINS` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CST_IPI` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CST_CSOSN_EXP` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `unidade_compra` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conversao_unitaria` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `unidade_venda` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `composto` tinyint(1) NOT NULL DEFAULT '0',
  `valor_livre` tinyint(1) NOT NULL,
  `perc_icms` decimal(10,2) NOT NULL DEFAULT '0.00',
  `perc_pis` decimal(10,2) NOT NULL DEFAULT '0.00',
  `perc_cofins` decimal(10,2) NOT NULL DEFAULT '0.00',
  `perc_ipi` decimal(10,2) NOT NULL DEFAULT '0.00',
  `perc_iss` decimal(10,2) NOT NULL DEFAULT '0.00',
  `cListServ` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CFOP_saida_estadual` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CFOP_saida_inter_estadual` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_anp` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao_anp` varchar(95) COLLATE utf8mb4_unicode_ci NOT NULL,
  `perc_glp` decimal(5,2) NOT NULL DEFAULT '0.00',
  `perc_gnn` decimal(5,2) NOT NULL DEFAULT '0.00',
  `perc_gni` decimal(5,2) NOT NULL DEFAULT '0.00',
  `valor_partida` decimal(10,2) NOT NULL DEFAULT '0.00',
  `unidade_tributavel` varchar(4) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `quantidade_tributavel` decimal(10,2) NOT NULL DEFAULT '0.00',
  `imagem` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alerta_vencimento` int NOT NULL,
  `gerenciar_estoque` tinyint(1) NOT NULL,
  `estoque_minimo` int NOT NULL DEFAULT '0',
  `referencia` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `pRedBC` decimal(5,2) NOT NULL DEFAULT '0.00',
  `cBenef` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `largura` decimal(6,2) NOT NULL DEFAULT '0.00',
  `comprimento` decimal(6,2) NOT NULL DEFAULT '0.00',
  `altura` decimal(6,2) NOT NULL DEFAULT '0.00',
  `peso_liquido` decimal(8,3) NOT NULL DEFAULT '0.000',
  `peso_bruto` decimal(8,3) NOT NULL DEFAULT '0.000',
  `limite_maximo_desconto` decimal(5,2) NOT NULL DEFAULT '0.00',
  `referencia_grade` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `grade` tinyint(1) NOT NULL DEFAULT '0',
  `str_grade` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `perc_icms_interestadual` decimal(10,2) NOT NULL DEFAULT '0.00',
  `perc_icms_interno` decimal(10,2) NOT NULL DEFAULT '0.00',
  `perc_fcp_interestadual` decimal(10,2) NOT NULL DEFAULT '0.00',
  `inativo` tinyint(1) NOT NULL DEFAULT '0',
  `renavam` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `placa` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `chassi` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `combustivel` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ano_modelo` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `cor_veiculo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor_locacao` decimal(10,4) NOT NULL DEFAULT '0.0000',
  `lote` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `vencimento` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `origem` int NOT NULL DEFAULT '0',
  `tipo_dimensao` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `perc_comissao` decimal(5,2) NOT NULL DEFAULT '0.00',
  `acrescimo_perca` decimal(5,2) NOT NULL DEFAULT '0.00',
  `nuvemshop_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ifood_id` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `info_tecnica_composto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `CST_CSOSN_entrada` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CST_PIS_entrada` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CST_COFINS_entrada` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CST_IPI_entrada` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `CFOP_entrada_estadual` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CFOP_entrada_inter_estadual` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `custo_assessor` decimal(10,2) NOT NULL DEFAULT '0.00',
  `envia_controle_pedidos` tinyint(1) NOT NULL DEFAULT '0',
  `cenq_ipi` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '999',
  `tela_pedido_id` int NOT NULL DEFAULT '0',
  `modBCST` int NOT NULL DEFAULT '0',
  `modBC` int NOT NULL DEFAULT '0',
  `pICMSST` decimal(5,2) NOT NULL DEFAULT '0.00',
  `locais` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `perc_frete` decimal(6,2) NOT NULL DEFAULT '0.00',
  `perc_outros` decimal(6,2) NOT NULL DEFAULT '0.00',
  `perc_mlv` decimal(6,2) NOT NULL DEFAULT '0.00',
  `perc_mva` decimal(6,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produtos_empresa_id_foreign` (`empresa_id`),
  KEY `produtos_categoria_id_foreign` (`categoria_id`),
  KEY `produtos_sub_categoria_id_foreign` (`sub_categoria_id`),
  KEY `produtos_marca_id_foreign` (`marca_id`),
  CONSTRAINT `produtos_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produtos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produtos_marca_id_foreign` FOREIGN KEY (`marca_id`) REFERENCES `marcas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produtos_sub_categoria_id_foreign` FOREIGN KEY (`sub_categoria_id`) REFERENCES `sub_categorias` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produtos`
--

LOCK TABLES `produtos` WRITE;
/*!40000 ALTER TABLE `produtos` DISABLE KEYS */;
/*!40000 ALTER TABLE `produtos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pushes`
--

DROP TABLE IF EXISTS `pushes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pushes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `titulo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path_img` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia_produto` int NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pushes_empresa_id_foreign` (`empresa_id`),
  KEY `pushes_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `pushes_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_deliveries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pushes_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pushes`
--

LOCK TABLES `pushes` WRITE;
/*!40000 ALTER TABLE `pushes` DISABLE KEYS */;
/*!40000 ALTER TABLE `pushes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receita_ctes`
--

DROP TABLE IF EXISTS `receita_ctes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receita_ctes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cte_id` int unsigned NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `descricao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `receita_ctes_cte_id_foreign` (`cte_id`),
  CONSTRAINT `receita_ctes_cte_id_foreign` FOREIGN KEY (`cte_id`) REFERENCES `ctes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receita_ctes`
--

LOCK TABLES `receita_ctes` WRITE;
/*!40000 ALTER TABLE `receita_ctes` DISABLE KEYS */;
/*!40000 ALTER TABLE `receita_ctes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receitas`
--

DROP TABLE IF EXISTS `receitas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receitas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned DEFAULT NULL,
  `descricao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rendimento` double(8,2) NOT NULL,
  `valor_custo` decimal(10,2) NOT NULL,
  `tempo_preparo` int NOT NULL,
  `pizza` tinyint(1) NOT NULL,
  `pedacos` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `receitas_produto_id_foreign` (`produto_id`),
  CONSTRAINT `receitas_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receitas`
--

LOCK TABLES `receitas` WRITE;
/*!40000 ALTER TABLE `receitas` DISABLE KEYS */;
/*!40000 ALTER TABLE `receitas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `record_logs`
--

DROP TABLE IF EXISTS `record_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `record_logs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tipo` enum('criar','atualizar','deletar','emissao','cancelamento') COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_log_id` int unsigned NOT NULL,
  `tabela` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `registro_id` int NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `record_logs_usuario_log_id_foreign` (`usuario_log_id`),
  KEY `record_logs_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `record_logs_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `record_logs_usuario_log_id_foreign` FOREIGN KEY (`usuario_log_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `record_logs`
--

LOCK TABLES `record_logs` WRITE;
/*!40000 ALTER TABLE `record_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `record_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `redirects`
--

DROP TABLE IF EXISTS `redirects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `redirects` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `rota` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `local` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `redirects_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `redirects_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `redirects`
--

LOCK TABLES `redirects` WRITE;
/*!40000 ALTER TABLE `redirects` DISABLE KEYS */;
/*!40000 ALTER TABLE `redirects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `relatorio_os`
--

DROP TABLE IF EXISTS `relatorio_os`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `relatorio_os` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int unsigned NOT NULL,
  `ordem_servico_id` int unsigned NOT NULL,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `relatorio_os_usuario_id_foreign` (`usuario_id`),
  KEY `relatorio_os_ordem_servico_id_foreign` (`ordem_servico_id`),
  CONSTRAINT `relatorio_os_ordem_servico_id_foreign` FOREIGN KEY (`ordem_servico_id`) REFERENCES `ordem_servicos` (`id`),
  CONSTRAINT `relatorio_os_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `relatorio_os`
--

LOCK TABLES `relatorio_os` WRITE;
/*!40000 ALTER TABLE `relatorio_os` DISABLE KEYS */;
/*!40000 ALTER TABLE `relatorio_os` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `remessa_boletos`
--

DROP TABLE IF EXISTS `remessa_boletos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `remessa_boletos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `remessa_id` int unsigned NOT NULL,
  `boleto_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `remessa_boletos_remessa_id_foreign` (`remessa_id`),
  KEY `remessa_boletos_boleto_id_foreign` (`boleto_id`),
  CONSTRAINT `remessa_boletos_boleto_id_foreign` FOREIGN KEY (`boleto_id`) REFERENCES `boletos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `remessa_boletos_remessa_id_foreign` FOREIGN KEY (`remessa_id`) REFERENCES `remessas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remessa_boletos`
--

LOCK TABLES `remessa_boletos` WRITE;
/*!40000 ALTER TABLE `remessa_boletos` DISABLE KEYS */;
/*!40000 ALTER TABLE `remessa_boletos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `remessa_nfe_faturas`
--

DROP TABLE IF EXISTS `remessa_nfe_faturas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `remessa_nfe_faturas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `remessa_id` int unsigned NOT NULL,
  `tipo_pagamento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(16,7) NOT NULL,
  `data_vencimento` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `remessa_nfe_faturas_remessa_id_foreign` (`remessa_id`),
  CONSTRAINT `remessa_nfe_faturas_remessa_id_foreign` FOREIGN KEY (`remessa_id`) REFERENCES `remessa_nves` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remessa_nfe_faturas`
--

LOCK TABLES `remessa_nfe_faturas` WRITE;
/*!40000 ALTER TABLE `remessa_nfe_faturas` DISABLE KEYS */;
/*!40000 ALTER TABLE `remessa_nfe_faturas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `remessa_nves`
--

DROP TABLE IF EXISTS `remessa_nves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `remessa_nves` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `cliente_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `natureza_id` int unsigned NOT NULL,
  `transportadora_id` int unsigned DEFAULT NULL,
  `numero_sequencial` int NOT NULL,
  `data_entrega` date DEFAULT NULL,
  `valor_total` decimal(16,7) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `acrescimo` decimal(10,2) NOT NULL,
  `forma_pagamento` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('novo','rejeitado','cancelado','aprovado') COLLATE utf8mb4_unicode_ci NOT NULL,
  `sequencia_cce` int NOT NULL,
  `nSerie` int NOT NULL DEFAULT '0',
  `numero_nfe` int NOT NULL DEFAULT '0',
  `chave` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao_pag_outros` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data_emissao` timestamp NULL DEFAULT NULL,
  `baixa_estoque` tinyint(1) NOT NULL,
  `gerar_conta_receber` tinyint(1) NOT NULL,
  `tipo_nfe` enum('normal','remessa','estorno') COLLATE utf8mb4_unicode_ci NOT NULL,
  `placa` varchar(9) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valor_frete` decimal(10,2) DEFAULT NULL,
  `tipo_frete` int DEFAULT NULL,
  `qtd_volumes` int DEFAULT NULL,
  `numeracao_volumes` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `especie` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `peso_liquido` decimal(8,3) DEFAULT NULL,
  `peso_bruto` decimal(8,3) DEFAULT NULL,
  `data_retroativa` date DEFAULT NULL,
  `venda_caixa_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `remessa_nves_empresa_id_foreign` (`empresa_id`),
  KEY `remessa_nves_filial_id_foreign` (`filial_id`),
  KEY `remessa_nves_cliente_id_foreign` (`cliente_id`),
  KEY `remessa_nves_usuario_id_foreign` (`usuario_id`),
  KEY `remessa_nves_natureza_id_foreign` (`natureza_id`),
  KEY `remessa_nves_transportadora_id_foreign` (`transportadora_id`),
  CONSTRAINT `remessa_nves_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `remessa_nves_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `remessa_nves_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `remessa_nves_natureza_id_foreign` FOREIGN KEY (`natureza_id`) REFERENCES `natureza_operacaos` (`id`),
  CONSTRAINT `remessa_nves_transportadora_id_foreign` FOREIGN KEY (`transportadora_id`) REFERENCES `transportadoras` (`id`) ON DELETE CASCADE,
  CONSTRAINT `remessa_nves_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remessa_nves`
--

LOCK TABLES `remessa_nves` WRITE;
/*!40000 ALTER TABLE `remessa_nves` DISABLE KEYS */;
/*!40000 ALTER TABLE `remessa_nves` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `remessa_referencia_nves`
--

DROP TABLE IF EXISTS `remessa_referencia_nves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `remessa_referencia_nves` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `remessa_id` int unsigned NOT NULL,
  `chave` varchar(44) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `remessa_referencia_nves_remessa_id_foreign` (`remessa_id`),
  CONSTRAINT `remessa_referencia_nves_remessa_id_foreign` FOREIGN KEY (`remessa_id`) REFERENCES `remessa_nves` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remessa_referencia_nves`
--

LOCK TABLES `remessa_referencia_nves` WRITE;
/*!40000 ALTER TABLE `remessa_referencia_nves` DISABLE KEYS */;
/*!40000 ALTER TABLE `remessa_referencia_nves` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `remessas`
--

DROP TABLE IF EXISTS `remessas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `remessas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome_arquivo` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `remessas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `remessas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remessas`
--

LOCK TABLES `remessas` WRITE;
/*!40000 ALTER TABLE `remessas` DISABLE KEYS */;
/*!40000 ALTER TABLE `remessas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `representante_empresas`
--

DROP TABLE IF EXISTS `representante_empresas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `representante_empresas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `representante_id` int unsigned NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `representante_empresas_representante_id_foreign` (`representante_id`),
  KEY `representante_empresas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `representante_empresas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `representante_empresas_representante_id_foreign` FOREIGN KEY (`representante_id`) REFERENCES `representantes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `representante_empresas`
--

LOCK TABLES `representante_empresas` WRITE;
/*!40000 ALTER TABLE `representante_empresas` DISABLE KEYS */;
/*!40000 ALTER TABLE `representante_empresas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `representantes`
--

DROP TABLE IF EXISTS `representantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `representantes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rua` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf_cnpj` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `comissao` decimal(5,2) NOT NULL DEFAULT '0.00',
  `usuario_id` int unsigned NOT NULL,
  `acesso_xml` tinyint(1) NOT NULL DEFAULT '0',
  `bloquear_empresa` tinyint(1) NOT NULL DEFAULT '0',
  `limite_cadastros` int NOT NULL DEFAULT '1',
  `senha_master` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `representantes_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `representantes_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `representantes`
--

LOCK TABLES `representantes` WRITE;
/*!40000 ALTER TABLE `representantes` DISABLE KEYS */;
/*!40000 ALTER TABLE `representantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sangria_caixas`
--

DROP TABLE IF EXISTS `sangria_caixas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sangria_caixas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valor` decimal(10,2) NOT NULL,
  `observacao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sangria_caixas_empresa_id_foreign` (`empresa_id`),
  KEY `sangria_caixas_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `sangria_caixas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `sangria_caixas_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sangria_caixas`
--

LOCK TABLES `sangria_caixas` WRITE;
/*!40000 ALTER TABLE `sangria_caixas` DISABLE KEYS */;
/*!40000 ALTER TABLE `sangria_caixas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servico_os`
--

DROP TABLE IF EXISTS `servico_os`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servico_os` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `servico_id` int unsigned NOT NULL,
  `ordem_servico_id` int unsigned NOT NULL,
  `quantidade` int NOT NULL,
  `valor_unitario` decimal(16,7) NOT NULL,
  `sub_total` decimal(16,7) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `servico_os_servico_id_foreign` (`servico_id`),
  KEY `servico_os_ordem_servico_id_foreign` (`ordem_servico_id`),
  CONSTRAINT `servico_os_ordem_servico_id_foreign` FOREIGN KEY (`ordem_servico_id`) REFERENCES `ordem_servicos` (`id`),
  CONSTRAINT `servico_os_servico_id_foreign` FOREIGN KEY (`servico_id`) REFERENCES `servicos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servico_os`
--

LOCK TABLES `servico_os` WRITE;
/*!40000 ALTER TABLE `servico_os` DISABLE KEYS */;
/*!40000 ALTER TABLE `servico_os` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicos`
--

DROP TABLE IF EXISTS `servicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `unidade_cobranca` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tempo_servico` int NOT NULL,
  `tempo_adicional` int NOT NULL DEFAULT '0',
  `tempo_tolerancia` int NOT NULL DEFAULT '0',
  `valor_adicional` decimal(10,2) NOT NULL DEFAULT '0.00',
  `comissao` decimal(6,2) NOT NULL DEFAULT '0.00',
  `categoria_id` int unsigned NOT NULL,
  `codigo_servico` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `aliquota_iss` decimal(6,2) NOT NULL DEFAULT '0.00',
  `aliquota_pis` decimal(6,2) NOT NULL DEFAULT '0.00',
  `aliquota_cofins` decimal(6,2) NOT NULL DEFAULT '0.00',
  `aliquota_inss` decimal(6,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `servicos_empresa_id_foreign` (`empresa_id`),
  KEY `servicos_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `servicos_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_servicos` (`id`),
  CONSTRAINT `servicos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicos`
--

LOCK TABLES `servicos` WRITE;
/*!40000 ALTER TABLE `servicos` DISABLE KEYS */;
/*!40000 ALTER TABLE `servicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sub_categoria_conta_financeiras`
--

DROP TABLE IF EXISTS `sub_categoria_conta_financeiras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sub_categoria_conta_financeiras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` int unsigned NOT NULL,
  `nome` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sub_categoria_conta_financeiras_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `sub_categoria_conta_financeiras_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_conta_financeiras` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub_categoria_conta_financeiras`
--

LOCK TABLES `sub_categoria_conta_financeiras` WRITE;
/*!40000 ALTER TABLE `sub_categoria_conta_financeiras` DISABLE KEYS */;
/*!40000 ALTER TABLE `sub_categoria_conta_financeiras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sub_categoria_ecommerces`
--

DROP TABLE IF EXISTS `sub_categoria_ecommerces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sub_categoria_ecommerces` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` int unsigned NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sub_categoria_ecommerces_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `sub_categoria_ecommerces_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categoria_produto_ecommerces` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub_categoria_ecommerces`
--

LOCK TABLES `sub_categoria_ecommerces` WRITE;
/*!40000 ALTER TABLE `sub_categoria_ecommerces` DISABLE KEYS */;
/*!40000 ALTER TABLE `sub_categoria_ecommerces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sub_categorias`
--

DROP TABLE IF EXISTS `sub_categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sub_categorias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` int unsigned NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sub_categorias_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `sub_categorias_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub_categorias`
--

LOCK TABLES `sub_categorias` WRITE;
/*!40000 ALTER TABLE `sub_categorias` DISABLE KEYS */;
/*!40000 ALTER TABLE `sub_categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suprimento_caixas`
--

DROP TABLE IF EXISTS `suprimento_caixas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suprimento_caixas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `empresa_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `observacao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `suprimento_caixas_empresa_id_foreign` (`empresa_id`),
  KEY `suprimento_caixas_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `suprimento_caixas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `suprimento_caixas_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suprimento_caixas`
--

LOCK TABLES `suprimento_caixas` WRITE;
/*!40000 ALTER TABLE `suprimento_caixas` DISABLE KEYS */;
/*!40000 ALTER TABLE `suprimento_caixas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_updates`
--

DROP TABLE IF EXISTS `system_updates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_updates` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_updates`
--

LOCK TABLES `system_updates` WRITE;
/*!40000 ALTER TABLE `system_updates` DISABLE KEYS */;
/*!40000 ALTER TABLE `system_updates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tamanho_pizzas`
--

DROP TABLE IF EXISTS `tamanho_pizzas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tamanho_pizzas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `nome` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pedacos` int NOT NULL,
  `maximo_sabores` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tamanho_pizzas_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `tamanho_pizzas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tamanho_pizzas`
--

LOCK TABLES `tamanho_pizzas` WRITE;
/*!40000 ALTER TABLE `tamanho_pizzas` DISABLE KEYS */;
/*!40000 ALTER TABLE `tamanho_pizzas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tela_pedidos`
--

DROP TABLE IF EXISTS `tela_pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tela_pedidos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alerta_amarelo` int NOT NULL DEFAULT '0',
  `alerta_vermelho` int NOT NULL DEFAULT '0',
  `empresa_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tela_pedidos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `tela_pedidos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tela_pedidos`
--

LOCK TABLES `tela_pedidos` WRITE;
/*!40000 ALTER TABLE `tela_pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `tela_pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_mensagems`
--

DROP TABLE IF EXISTS `ticket_mensagems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_mensagems` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `imagem` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mensagem` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `ticket_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_mensagems_ticket_id_foreign` (`ticket_id`),
  KEY `ticket_mensagems_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `ticket_mensagems_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ticket_mensagems_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_mensagems`
--

LOCK TABLES `ticket_mensagems` WRITE;
/*!40000 ALTER TABLE `ticket_mensagems` DISABLE KEYS */;
/*!40000 ALTER TABLE `ticket_mensagems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `estado` enum('aberto','respondida','finalizado') COLLATE utf8mb4_unicode_ci NOT NULL,
  `departamento` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `assunto` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mensagem_finalizar` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tickets_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `tickets_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token_cliente_deliveries`
--

DROP TABLE IF EXISTS `token_cliente_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `token_cliente_deliveries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `token` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `token_cliente_deliveries_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `token_cliente_deliveries_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token_cliente_deliveries`
--

LOCK TABLES `token_cliente_deliveries` WRITE;
/*!40000 ALTER TABLE `token_cliente_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `token_cliente_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token_webs`
--

DROP TABLE IF EXISTS `token_webs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `token_webs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `token` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `token_webs_cliente_id_foreign` (`cliente_id`),
  CONSTRAINT `token_webs_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `cliente_deliveries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token_webs`
--

LOCK TABLES `token_webs` WRITE;
/*!40000 ALTER TABLE `token_webs` DISABLE KEYS */;
/*!40000 ALTER TABLE `token_webs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transferencias`
--

DROP TABLE IF EXISTS `transferencias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transferencias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `filial_saida_id` int unsigned DEFAULT NULL,
  `filial_entrada_id` int unsigned DEFAULT NULL,
  `produto_id` int unsigned NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transferencias_empresa_id_foreign` (`empresa_id`),
  KEY `transferencias_filial_saida_id_foreign` (`filial_saida_id`),
  KEY `transferencias_filial_entrada_id_foreign` (`filial_entrada_id`),
  KEY `transferencias_produto_id_foreign` (`produto_id`),
  KEY `transferencias_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `transferencias_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transferencias_filial_entrada_id_foreign` FOREIGN KEY (`filial_entrada_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transferencias_filial_saida_id_foreign` FOREIGN KEY (`filial_saida_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transferencias_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transferencias_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transferencias`
--

LOCK TABLES `transferencias` WRITE;
/*!40000 ALTER TABLE `transferencias` DISABLE KEYS */;
/*!40000 ALTER TABLE `transferencias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transportadoras`
--

DROP TABLE IF EXISTS `transportadoras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transportadoras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `razao_social` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj_cpf` varchar(19) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '000.000.000-00',
  `logradouro` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade_id` int unsigned NOT NULL,
  `email` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transportadoras_empresa_id_foreign` (`empresa_id`),
  KEY `transportadoras_cidade_id_foreign` (`cidade_id`),
  CONSTRAINT `transportadoras_cidade_id_foreign` FOREIGN KEY (`cidade_id`) REFERENCES `cidades` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transportadoras_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transportadoras`
--

LOCK TABLES `transportadoras` WRITE;
/*!40000 ALTER TABLE `transportadoras` DISABLE KEYS */;
/*!40000 ALTER TABLE `transportadoras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tributacao_ufs`
--

DROP TABLE IF EXISTS `tributacao_ufs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tributacao_ufs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `produto_id` int unsigned NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `percentual_icms` decimal(5,2) NOT NULL,
  `percentual_red_bc` decimal(5,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tributacao_ufs_produto_id_foreign` (`produto_id`),
  CONSTRAINT `tributacao_ufs_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tributacao_ufs`
--

LOCK TABLES `tributacao_ufs` WRITE;
/*!40000 ALTER TABLE `tributacao_ufs` DISABLE KEYS */;
/*!40000 ALTER TABLE `tributacao_ufs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tributacaos`
--

DROP TABLE IF EXISTS `tributacaos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tributacaos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `icms` decimal(4,2) NOT NULL,
  `pis` decimal(4,2) NOT NULL,
  `cofins` decimal(4,2) NOT NULL,
  `ipi` decimal(4,2) NOT NULL,
  `perc_ap_cred` decimal(5,2) NOT NULL,
  `ncm_padrao` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0000.00.00',
  `link_nfse` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `regime` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tributacaos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `tributacaos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tributacaos`
--

LOCK TABLES `tributacaos` WRITE;
/*!40000 ALTER TABLE `tributacaos` DISABLE KEYS */;
/*!40000 ALTER TABLE `tributacaos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `troca_venda_caixas`
--

DROP TABLE IF EXISTS `troca_venda_caixas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `troca_venda_caixas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `antiga_venda_caixas_id` int unsigned NOT NULL,
  `nova_venda_caixas_id` int unsigned NOT NULL,
  `prod_removidos` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `prod_adicionados` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `troca_venda_caixas_empresa_id_foreign` (`empresa_id`),
  KEY `troca_venda_caixas_antiga_venda_caixas_id_foreign` (`antiga_venda_caixas_id`),
  KEY `troca_venda_caixas_nova_venda_caixas_id_foreign` (`nova_venda_caixas_id`),
  CONSTRAINT `troca_venda_caixas_antiga_venda_caixas_id_foreign` FOREIGN KEY (`antiga_venda_caixas_id`) REFERENCES `venda_caixas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `troca_venda_caixas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `troca_venda_caixas_nova_venda_caixas_id_foreign` FOREIGN KEY (`nova_venda_caixas_id`) REFERENCES `venda_caixas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `troca_venda_caixas`
--

LOCK TABLES `troca_venda_caixas` WRITE;
/*!40000 ALTER TABLE `troca_venda_caixas` DISABLE KEYS */;
/*!40000 ALTER TABLE `troca_venda_caixas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `troca_venda_items`
--

DROP TABLE IF EXISTS `troca_venda_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `troca_venda_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `troca_id` int unsigned NOT NULL,
  `produto_id` int unsigned NOT NULL,
  `valor` decimal(16,7) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `troca_venda_items_troca_id_foreign` (`troca_id`),
  KEY `troca_venda_items_produto_id_foreign` (`produto_id`),
  CONSTRAINT `troca_venda_items_produto_id_foreign` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  CONSTRAINT `troca_venda_items_troca_id_foreign` FOREIGN KEY (`troca_id`) REFERENCES `troca_vendas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `troca_venda_items`
--

LOCK TABLES `troca_venda_items` WRITE;
/*!40000 ALTER TABLE `troca_venda_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `troca_venda_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `troca_vendas`
--

DROP TABLE IF EXISTS `troca_vendas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `troca_vendas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `venda_id` int NOT NULL,
  `tipo` enum('pedido','pdv') COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_total` decimal(16,7) NOT NULL,
  `valor_credito` decimal(16,7) NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `usuario_id` int unsigned NOT NULL,
  `data_venda` date NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `troca_vendas_empresa_id_foreign` (`empresa_id`),
  KEY `troca_vendas_cliente_id_foreign` (`cliente_id`),
  KEY `troca_vendas_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `troca_vendas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `troca_vendas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `troca_vendas_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `troca_vendas`
--

LOCK TABLES `troca_vendas` WRITE;
/*!40000 ALTER TABLE `troca_vendas` DISABLE KEYS */;
/*!40000 ALTER TABLE `troca_vendas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unidade_cargas`
--

DROP TABLE IF EXISTS `unidade_cargas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unidade_cargas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `info_id` int unsigned NOT NULL,
  `id_unidade_carga` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantidade_rateio` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `unidade_cargas_info_id_foreign` (`info_id`),
  CONSTRAINT `unidade_cargas_info_id_foreign` FOREIGN KEY (`info_id`) REFERENCES `info_descargas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unidade_cargas`
--

LOCK TABLES `unidade_cargas` WRITE;
/*!40000 ALTER TABLE `unidade_cargas` DISABLE KEYS */;
/*!40000 ALTER TABLE `unidade_cargas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_acessos`
--

DROP TABLE IF EXISTS `usuario_acessos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_acessos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `usuario_id` int unsigned NOT NULL,
  `hash` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `usuario_acessos_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `usuario_acessos_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_acessos`
--

LOCK TABLES `usuario_acessos` WRITE;
/*!40000 ALTER TABLE `usuario_acessos` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario_acessos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `login` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `adm` tinyint(1) NOT NULL,
  `senha` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ativo` tinyint(1) NOT NULL,
  `somente_fiscal` tinyint(1) NOT NULL,
  `caixa_livre` tinyint(1) NOT NULL,
  `permite_desconto` tinyint(1) NOT NULL DEFAULT '1',
  `menu_representante` tinyint(1) NOT NULL,
  `permissao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `empresa_id` int unsigned NOT NULL,
  `tema` int NOT NULL DEFAULT '1',
  `tema_menu` int NOT NULL DEFAULT '1',
  `tipo_menu` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'lateral',
  `rota_acesso` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `locais` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `local_padrao` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `usuarios_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `usuarios_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Usuário','usuario',1,'202cb962ac59075b964b07152d234b70','','',1,0,0,1,0,'[\"\\/categorias\",\"\\/marcas\",\"\\/produtos\",\"\\/clientes\",\"\\/gruposCliente\",\"\\/acessores\",\"\\/fornecedores\",\"\\/transportadoras\",\"\\/categoriasServico\",\"\\/servicos\",\"\\/listaDePrecos\",\"\\/categoriasConta\",\"\\/veiculos\",\"\\/contaBancaria\",\"\\/formasPagamento\",\"\\/usuarios\",\"\\/compraFiscal\",\"\\/compraManual\",\"\\/compras\",\"\\/cotacao\",\"\\/dfe\",\"\\/funcionarios\",\"\\/eventosFuncionario\",\"\\/funcionarioEventos\",\"\\/apuracaoMensal\",\"\\/estoque\",\"\\/estoque\\/apontamentoProducao\",\"\\/inventario\",\"\\/transferencia\",\"\\/caixa\",\"\\/vendas\",\"\\/frenteCaixa\\/list\",\"\\/vendas\\/nova\",\"\\/frenteCaixa\",\"\\/frenteCaixa\\/prevenda\",\"\\/orcamentoVenda\",\"\\/ordemServico\",\"\\/nfse\",\"\\/vendasEmCredito\",\"\\/devolucao\",\"\\/agendamentos\",\"\\/vendas\\/importacao\",\"\\/trocas\",\"\\/nferemessa\",\"\\/contasPagar\",\"\\/contasReceber\",\"\\/fluxoCaixa\",\"\\/graficos\",\"http:\\/\\/www8.receita.fazenda.gov.br\\/SimplesNacional\\/Aplicacoes\\/ATSPO\\/pgmei.app\\/Identificacao\",\"http:\\/\\/www8.receita.fazenda.gov.br\\/SimplesNacional\\/Aplicacoes\\/ATSPO\\/dasnsimei.app\\/Default.aspx\",\"\\/cte\",\"\\/cte\\/nova\",\"\\/categoriaDespesa\",\"\\/cte\\/manifesta\",\"\\/cteos\",\"\\/cteos\\/nova\",\"\\/mdfe\",\"\\/mdfe\\/nova\",\"\\/relatorios\",\"\\/dre\",\"\\/eventos\\/novo\",\"\\/eventos\",\"\\/eventos\\/movimentacao\",\"\\/locacao\\/novo\",\"\\/locacao\",\"\\/configDelivery\",\"\\/pedidosDelivery\",\"\\/bairrosDeliveryLoja\",\"\\/deliveryCategoria\",\"\\/deliveryProduto\",\"\\/deliveryComplemento\",\"\\/carrosselDelivery\",\"\\/pedidosDelivery\\/frente\",\"\\/funcionamentoDelivery\",\"\\/tamanhosPizza\",\"\\/clientesDelivery\",\"\\/codigoDesconto\",\"\\/motoboys\",\"\\/pedidosMesa\",\"\\/mesas\",\"\\/pedidosMesa\\/controle\",\"\\/pedidos\",\"\\/deliveryComplemento\",\"\\/telasPedido\",\"\\/controleCozinha\\/selecionar\",\"\\/mesas\",\"\\/pedidos\\/controleComandas\",\"\\/pedidos\\/upload\",\"\\/impressoras\",\"\\/configEcommerce\",\"\\/categoriaEcommerce\",\"\\/produtoEcommerce\",\"\\/pedidosEcommerce\",\"\\/carrosselEcommerce\",\"\\/autorPost\",\"\\/categoriaPosts\",\"\\/postBlog\",\"\\/contatoEcommerce\",\"\\/informativoEcommerce\",\"\\/clienteEcommerce\",\"\\/cuponsEcommerce\",\"\\/configEcommerce\\/verSite\",\"\\/nuvemshop\\/config\",\"\\/nuvemshop\\/categorias\",\"\\/nuvemshop\\/produtos\",\"\\/nuvemshop\\/pedidos\",\"\\/nuvemshop\\/clientes\",\"\\/ifood\\/config\",\"\\/ifood\\/loja\",\"\\/ifood\\/catalogos\",\"\\/ifood\\/products\",\"\\/ifood\\/pedidos\",\"\\/configNF\",\"\\/filial\",\"\\/configEmail\",\"\\/escritorio\",\"\\/naturezaOperacao\",\"\\/tributos\",\"\\/enviarXml\",\"\\/tickets\"]',1,1,1,'lateral','','',NULL,'2023-08-23 12:55:32','2023-08-23 12:55:32');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vale_pedagios`
--

DROP TABLE IF EXISTS `vale_pedagios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vale_pedagios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mdfe_id` int unsigned NOT NULL,
  `cnpj_fornecedor` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj_fornecedor_pagador` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_compra` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `vale_pedagios_mdfe_id_foreign` (`mdfe_id`),
  CONSTRAINT `vale_pedagios_mdfe_id_foreign` FOREIGN KEY (`mdfe_id`) REFERENCES `mdves` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vale_pedagios`
--

LOCK TABLES `vale_pedagios` WRITE;
/*!40000 ALTER TABLE `vale_pedagios` DISABLE KEYS */;
/*!40000 ALTER TABLE `vale_pedagios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `veiculos`
--

DROP TABLE IF EXISTS `veiculos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `veiculos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `placa` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cor` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `marca` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `modelo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rntrc` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `taf` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `renavam` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_registro_estadual` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_carroceira` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_rodado` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tara` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `capacidade` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proprietario_documento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proprietario_nome` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proprietario_ie` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proprietario_uf` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proprietario_tp` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `veiculos_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `veiculos_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `veiculos`
--

LOCK TABLES `veiculos` WRITE;
/*!40000 ALTER TABLE `veiculos` DISABLE KEYS */;
/*!40000 ALTER TABLE `veiculos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venda_caixa_pre_vendas`
--

DROP TABLE IF EXISTS `venda_caixa_pre_vendas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venda_caixa_pre_vendas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `usuario_id` int unsigned NOT NULL,
  `natureza_id` int unsigned NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valor_total` decimal(16,7) NOT NULL,
  `dinheiro_recebido` decimal(10,2) NOT NULL,
  `troco` decimal(10,2) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `acrescimo` decimal(10,2) NOT NULL,
  `forma_pagamento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_pagamento` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `NFcNumero` int NOT NULL DEFAULT '0',
  `chave` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path_xml` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pedido_delivery_id` int NOT NULL,
  `tipo_pagamento_1` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor_pagamento_1` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tipo_pagamento_2` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor_pagamento_2` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tipo_pagamento_3` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor_pagamento_3` decimal(10,2) NOT NULL DEFAULT '0.00',
  `qr_code_base64` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `bandeira_cartao` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '99',
  `cnpj_cartao` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `cAut_cartao` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `descricao_pag_outros` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `rascunho` tinyint(1) NOT NULL DEFAULT '0',
  `prevenda_nivel` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `venda_caixa_pre_vendas_empresa_id_foreign` (`empresa_id`),
  KEY `venda_caixa_pre_vendas_cliente_id_foreign` (`cliente_id`),
  KEY `venda_caixa_pre_vendas_usuario_id_foreign` (`usuario_id`),
  KEY `venda_caixa_pre_vendas_natureza_id_foreign` (`natureza_id`),
  CONSTRAINT `venda_caixa_pre_vendas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `venda_caixa_pre_vendas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `venda_caixa_pre_vendas_natureza_id_foreign` FOREIGN KEY (`natureza_id`) REFERENCES `natureza_operacaos` (`id`),
  CONSTRAINT `venda_caixa_pre_vendas_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venda_caixa_pre_vendas`
--

LOCK TABLES `venda_caixa_pre_vendas` WRITE;
/*!40000 ALTER TABLE `venda_caixa_pre_vendas` DISABLE KEYS */;
/*!40000 ALTER TABLE `venda_caixa_pre_vendas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venda_caixas`
--

DROP TABLE IF EXISTS `venda_caixas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venda_caixas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `cliente_id` int unsigned DEFAULT NULL,
  `usuario_id` int unsigned NOT NULL,
  `natureza_id` int unsigned NOT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valor_total` decimal(16,7) NOT NULL,
  `dinheiro_recebido` decimal(10,2) NOT NULL,
  `troco` decimal(10,2) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `acrescimo` decimal(10,2) NOT NULL,
  `forma_pagamento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_pagamento` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `NFcNumero` int NOT NULL DEFAULT '0',
  `chave` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path_xml` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pedido_delivery_id` int NOT NULL,
  `pedido_ifood_id` int DEFAULT NULL,
  `tipo_pagamento_1` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor_pagamento_1` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tipo_pagamento_2` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor_pagamento_2` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tipo_pagamento_3` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `valor_pagamento_3` decimal(10,2) NOT NULL DEFAULT '0.00',
  `qr_code_base64` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `bandeira_cartao` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '99',
  `cnpj_cartao` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `cAut_cartao` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `descricao_pag_outros` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `rascunho` tinyint(1) NOT NULL DEFAULT '0',
  `consignado` tinyint(1) NOT NULL DEFAULT '0',
  `pdv_java` tinyint(1) NOT NULL DEFAULT '0',
  `retorno_estoque` tinyint(1) NOT NULL DEFAULT '0',
  `troca` tinyint(1) NOT NULL DEFAULT '0',
  `prevenda_nivel` int NOT NULL DEFAULT '0',
  `credito_troca` decimal(10,2) NOT NULL DEFAULT '0.00',
  `filial_id` int unsigned DEFAULT NULL,
  `numero_sequencial` int NOT NULL,
  `contigencia` tinyint(1) NOT NULL DEFAULT '0',
  `reenvio_contigencia` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `venda_caixas_empresa_id_foreign` (`empresa_id`),
  KEY `venda_caixas_cliente_id_foreign` (`cliente_id`),
  KEY `venda_caixas_usuario_id_foreign` (`usuario_id`),
  KEY `venda_caixas_natureza_id_foreign` (`natureza_id`),
  KEY `venda_caixas_filial_id_foreign` (`filial_id`),
  CONSTRAINT `venda_caixas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `venda_caixas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `venda_caixas_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `venda_caixas_natureza_id_foreign` FOREIGN KEY (`natureza_id`) REFERENCES `natureza_operacaos` (`id`),
  CONSTRAINT `venda_caixas_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venda_caixas`
--

LOCK TABLES `venda_caixas` WRITE;
/*!40000 ALTER TABLE `venda_caixas` DISABLE KEYS */;
/*!40000 ALTER TABLE `venda_caixas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendas`
--

DROP TABLE IF EXISTS `vendas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned NOT NULL,
  `numero_sequencial` int NOT NULL,
  `cliente_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `natureza_id` int unsigned NOT NULL,
  `frete_id` int unsigned DEFAULT NULL,
  `transportadora_id` int unsigned DEFAULT NULL,
  `data_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `data_entrega` date DEFAULT NULL,
  `valor_total` decimal(16,7) NOT NULL,
  `desconto` decimal(10,2) NOT NULL,
  `acrescimo` decimal(10,2) NOT NULL,
  `forma_pagamento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_pagamento` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sequencia_cce` int NOT NULL,
  `NfNumero` int NOT NULL DEFAULT '0',
  `nSerie` int NOT NULL DEFAULT '0',
  `chave` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path_xml` varchar(51) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pedido_ecommerce_id` int NOT NULL DEFAULT '0',
  `pedido_nuvemshop_id` int NOT NULL DEFAULT '0',
  `bandeira_cartao` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '99',
  `cnpj_cartao` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `cAut_cartao` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `descricao_pag_outros` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `data_emissao` timestamp NULL DEFAULT NULL,
  `troca` tinyint(1) NOT NULL DEFAULT '0',
  `credito_troca` decimal(10,2) NOT NULL DEFAULT '0.00',
  `data_retroativa` date DEFAULT NULL,
  `vendedor_id` int DEFAULT NULL,
  `filial_id` int unsigned DEFAULT NULL,
  `contigencia` tinyint(1) NOT NULL DEFAULT '0',
  `reenvio_contigencia` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `vendas_empresa_id_foreign` (`empresa_id`),
  KEY `vendas_cliente_id_foreign` (`cliente_id`),
  KEY `vendas_usuario_id_foreign` (`usuario_id`),
  KEY `vendas_natureza_id_foreign` (`natureza_id`),
  KEY `vendas_frete_id_foreign` (`frete_id`),
  KEY `vendas_transportadora_id_foreign` (`transportadora_id`),
  KEY `vendas_filial_id_foreign` (`filial_id`),
  CONSTRAINT `vendas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `vendas_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `vendas_filial_id_foreign` FOREIGN KEY (`filial_id`) REFERENCES `filials` (`id`) ON DELETE CASCADE,
  CONSTRAINT `vendas_frete_id_foreign` FOREIGN KEY (`frete_id`) REFERENCES `fretes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `vendas_natureza_id_foreign` FOREIGN KEY (`natureza_id`) REFERENCES `natureza_operacaos` (`id`),
  CONSTRAINT `vendas_transportadora_id_foreign` FOREIGN KEY (`transportadora_id`) REFERENCES `transportadoras` (`id`) ON DELETE CASCADE,
  CONSTRAINT `vendas_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendas`
--

LOCK TABLES `vendas` WRITE;
/*!40000 ALTER TABLE `vendas` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `video_ajudas`
--

DROP TABLE IF EXISTS `video_ajudas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `video_ajudas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `url_sistema` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url_video` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `video_ajudas`
--

LOCK TABLES `video_ajudas` WRITE;
/*!40000 ALTER TABLE `video_ajudas` DISABLE KEYS */;
/*!40000 ALTER TABLE `video_ajudas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xml_enviados`
--

DROP TABLE IF EXISTS `xml_enviados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `xml_enviados` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `empresa_id` int unsigned DEFAULT NULL,
  `documento` enum('nfe','nfce','cte','mdfe','devolucao') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `xml_enviados_empresa_id_foreign` (`empresa_id`),
  CONSTRAINT `xml_enviados_empresa_id_foreign` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xml_enviados`
--

LOCK TABLES `xml_enviados` WRITE;
/*!40000 ALTER TABLE `xml_enviados` DISABLE KEYS */;
/*!40000 ALTER TABLE `xml_enviados` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-08-23  9:57:46
