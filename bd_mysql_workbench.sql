-- =============================================================================
--  Finova - Base de datos para MySQL 8.0 / MySQL Workbench
--  Proyecto: https://github.com/JLWhiter/proyecto_lenguaje
--
--  ORIGEN:  Django 5.2 + SQLite (backend/config/settings.py -> db.sqlite3).
--  DESTINO: MySQL 8.0 en localhost:3306, esquema `finova`.
--
--  Equivalencias de tipos aplicadas (Django/SQLite -> MySQL 8.0):
--    BigAutoField / AutoField -> BIGINT / INT AUTO_INCREMENT
--    BooleanField             -> TINYINT(1)
--    DateTimeField            -> DATETIME(6)
--    DateField                -> DATE
--    DecimalField(12,2)       -> DECIMAL(12,2)
--    CharField                -> VARCHAR(n) utf8mb4
--    TextField                -> LONGTEXT
--    FloatField               -> DOUBLE
--    JSONField                -> JSON
--
--  CONTENIDO: 17 tablas, llaves primarias, 19 llaves foraneas, indices UNIQUE
--  y datos iniciales (usuario demo, 3 cuentas, 178 movimientos, 6 presupuestos,
--  2 metas con 10 aportes y alertas).
--
--  CUENTA DE PRUEBA:  demo@finova.local  /  Demo#2026
--
--  MySQL Workbench: File > Open SQL Script > bd_mysql_workbench.sql
--  y ejecutar todo el script (icono del rayo).
-- =============================================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
SET time_zone = '+00:00';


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

CREATE DATABASE IF NOT EXISTS `finova`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE `finova`;
DROP TABLE IF EXISTS `accounts_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `session_version` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `accounts_user_chk_1` CHECK ((`session_version` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `accounts_user` DISABLE KEYS */;
INSERT INTO `accounts_user` (`id`, `password`, `last_login`, `is_superuser`, `first_name`, `last_name`, `is_staff`, `is_active`, `date_joined`, `email`, `full_name`, `currency`, `email_verified`, `created_at`, `updated_at`, `session_version`) VALUES (1,'pbkdf2_sha256$1000000$z7LuPbtJ8yl3AIPshrUXTp$pHoRzy7u7m0b0QdJ4kiHDyfFX0w+lWHC5UbCsHvL4hE=',NULL,0,'','',0,1,'2026-12-04 21:34:26.303000','demo@finova.local','Usuario Demo','PEN',1,'2026-12-04 21:34:26.750000','2026-12-04 21:34:26.750000',0);
/*!40000 ALTER TABLE `accounts_user` ENABLE KEYS */;
DROP TABLE IF EXISTS `accounts_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `accounts_user_groups_user_id_group_id_59c0b32f_uniq` (`user_id`,`group_id`),
  KEY `accounts_user_groups_group_id_bd11a704_fk_auth_group_id` (`group_id`),
  CONSTRAINT `accounts_user_groups_group_id_bd11a704_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `accounts_user_groups_user_id_52b62117_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `accounts_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_user_groups` ENABLE KEYS */;
DROP TABLE IF EXISTS `accounts_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `accounts_user_user_permi_user_id_permission_id_2ab516c2_uniq` (`user_id`,`permission_id`),
  KEY `accounts_user_user_p_permission_id_113bb443_fk_auth_perm` (`permission_id`),
  CONSTRAINT `accounts_user_user_p_permission_id_113bb443_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `accounts_user_user_p_user_id_e4f0a161_fk_accounts_` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `accounts_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_user_user_permissions` ENABLE KEYS */;
DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add content type',4,'add_contenttype'),(14,'Can change content type',4,'change_contenttype'),(15,'Can delete content type',4,'delete_contenttype'),(16,'Can view content type',4,'view_contenttype'),(17,'Can add session',5,'add_session'),(18,'Can change session',5,'change_session'),(19,'Can delete session',5,'delete_session'),(20,'Can view session',5,'view_session'),(21,'Can add finance account',6,'add_financeaccount'),(22,'Can change finance account',6,'change_financeaccount'),(23,'Can delete finance account',6,'delete_financeaccount'),(24,'Can view finance account',6,'view_financeaccount'),(25,'Can add finance alert',7,'add_financealert'),(26,'Can change finance alert',7,'change_financealert'),(27,'Can delete finance alert',7,'delete_financealert'),(28,'Can view finance alert',7,'view_financealert'),(29,'Can add finance budget',8,'add_financebudget'),(30,'Can change finance budget',8,'change_financebudget'),(31,'Can delete finance budget',8,'delete_financebudget'),(32,'Can view finance budget',8,'view_financebudget'),(33,'Can add finance transaction',9,'add_financetransaction'),(34,'Can change finance transaction',9,'change_financetransaction'),(35,'Can delete finance transaction',9,'delete_financetransaction'),(36,'Can view finance transaction',9,'view_financetransaction'),(37,'Can add alert evaluation',10,'add_alertevaluation'),(38,'Can change alert evaluation',10,'change_alertevaluation'),(39,'Can delete alert evaluation',10,'delete_alertevaluation'),(40,'Can view alert evaluation',10,'view_alertevaluation'),(41,'Can add usuario',11,'add_user'),(42,'Can change usuario',11,'change_user'),(43,'Can delete usuario',11,'delete_user'),(44,'Can view usuario',11,'view_user'),(45,'Can add savings goal',12,'add_savingsgoal'),(46,'Can change savings goal',12,'change_savingsgoal'),(47,'Can delete savings goal',12,'delete_savingsgoal'),(48,'Can view savings goal',12,'view_savingsgoal'),(49,'Can add goal contribution',13,'add_goalcontribution'),(50,'Can change goal contribution',13,'change_goalcontribution'),(51,'Can delete goal contribution',13,'delete_goalcontribution'),(52,'Can view goal contribution',13,'view_goalcontribution');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
DROP TABLE IF EXISTS `core_alertevaluation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_alertevaluation` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `period` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `evaluated_at` datetime(6) NOT NULL,
  `owner_id` bigint NOT NULL,
  `currency` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_alert_evaluation_per_period` (`owner_id`,`period`),
  CONSTRAINT `core_alertevaluation_owner_id_b6d8c7af_fk_accounts_user_id` FOREIGN KEY (`owner_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `core_alertevaluation` DISABLE KEYS */;
INSERT INTO `core_alertevaluation` (`id`, `period`, `evaluated_at`, `owner_id`, `currency`) VALUES (1,'2026-11','2026-12-04 21:34:26.940000',1,'PEN'),(2,'2026-12','2026-12-04 21:34:26.947000',1,'PEN'),(3,'metas','2026-12-04 21:34:26.953000',1,'PEN');
/*!40000 ALTER TABLE `core_alertevaluation` ENABLE KEYS */;
DROP TABLE IF EXISTS `core_financeaccount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_financeaccount` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_type` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `badge` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `balance` decimal(12,2) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `owner_id` bigint NOT NULL,
  `is_archived` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `core_financeaccount_owner_id_e996ba2f` (`owner_id`),
  CONSTRAINT `core_financeaccount_owner_id_e996ba2f_fk_accounts_user_id` FOREIGN KEY (`owner_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `core_financeaccount` DISABLE KEYS */;
INSERT INTO `core_financeaccount` (`id`, `name`, `account_type`, `description`, `status`, `badge`, `icon`, `balance`, `created_at`, `updated_at`, `owner_id`, `is_archived`) VALUES (1,'BCP Cuenta Sueldo','Cuenta de ahorros','**** 4812','Activa','Activa','piggy',14276.08,'2026-12-04 21:34:26.763000','2026-12-04 21:34:26.931000',1,0),(2,'Yape','Billetera digital','987 *** 123','Activa','Activa','phone',388.73,'2026-12-04 21:34:26.766000','2026-12-04 21:34:26.933000',1,0),(3,'Efectivo','Efectivo','Billetera física','Activa','Activa','cash',1214.03,'2026-12-04 21:34:26.767000','2026-12-04 21:34:26.930000',1,0);
/*!40000 ALTER TABLE `core_financeaccount` ENABLE KEYS */;
DROP TABLE IF EXISTS `core_financealert`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_financealert` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_label` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `percentage` double DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL,
  `dismissed` tinyint(1) NOT NULL,
  `snoozed_until` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `owner_id` bigint NOT NULL,
  `action` json NOT NULL DEFAULT (_utf8mb4'{}'),
  `budget_id` bigint DEFAULT NULL,
  `dedupe_key` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `period` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rule` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `severity` smallint unsigned NOT NULL,
  `transaction_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_finance_alert_key_per_owner` (`owner_id`,`dedupe_key`),
  KEY `core_financealert_budget_id_5a3101c6_fk_core_financebudget_id` (`budget_id`),
  KEY `core_financealert_transaction_id_3113d74f_fk_core_fina` (`transaction_id`),
  KEY `finance_alert_owner_period_idx` (`owner_id`,`period`),
  CONSTRAINT `core_financealert_budget_id_5a3101c6_fk_core_financebudget_id` FOREIGN KEY (`budget_id`) REFERENCES `core_financebudget` (`id`),
  CONSTRAINT `core_financealert_owner_id_359b0491_fk_accounts_user_id` FOREIGN KEY (`owner_id`) REFERENCES `accounts_user` (`id`),
  CONSTRAINT `core_financealert_transaction_id_3113d74f_fk_core_fina` FOREIGN KEY (`transaction_id`) REFERENCES `core_financetransaction` (`id`),
  CONSTRAINT `core_financealert_chk_1` CHECK ((`severity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `core_financealert` DISABLE KEYS */;
INSERT INTO `core_financealert` (`id`, `title`, `description`, `level`, `action_label`, `percentage`, `is_read`, `dismissed`, `snoozed_until`, `created_at`, `owner_id`, `action`, `budget_id`, `dedupe_key`, `period`, `rule`, `severity`, `transaction_id`) VALUES (1,'Gasto inusual en Alimentación','«Tottus» por S/ 171.27 (22 Nov) es mayor de lo habitual: en los últimos 6 meses tus gastos en Alimentación promediaron S/ 59.20 y casi nunca pasaron de S/ 164.39 (44 movimientos).','info','Revisar gasto',NULL,0,0,NULL,'2026-12-04 21:34:26.940000',1,'{\"id\": 162, \"mes\": \"2026-11\", \"type\": \"transaction\", \"categoria\": \"Alimentación\"}',NULL,'atypical_expense:162','2026-11','atypical_expense',1,162),(2,'Tu meta Viaje a Cusco va atrasada','Llevas S/ 620.00 de S/ 2,000.00 (31%) y a esta altura deberías llevar 63.1%. Ahorra S/ 690.00 al mes para llegar al 28 Feb 2027.','warning','Ver meta',NULL,0,0,NULL,'2026-12-04 21:34:26.953000',1,'{\"id\": 2, \"type\": \"goal\"}',NULL,'goal_behind:2','','goal_behind',2,NULL);
/*!40000 ALTER TABLE `core_financealert` ENABLE KEYS */;
DROP TABLE IF EXISTS `core_financebudget`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_financebudget` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `limit_amount` decimal(12,2) NOT NULL,
  `icon` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `owner_id` bigint NOT NULL,
  `month` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_finance_budget_category_per_month` (`owner_id`,(lower(`category`)),`month`),
  KEY `core_financebudget_owner_id_1d718cda` (`owner_id`),
  CONSTRAINT `core_financebudget_owner_id_1d718cda_fk_accounts_user_id` FOREIGN KEY (`owner_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `core_financebudget` DISABLE KEYS */;
INSERT INTO `core_financebudget` (`id`, `category`, `description`, `limit_amount`, `icon`, `created_at`, `updated_at`, `owner_id`, `month`) VALUES (1,'Alimentación','Supermercado, mercado y delivery',900.00,'shopping','2026-12-04 21:34:26.934000','2026-12-04 21:34:26.934000',1,'2026-12'),(2,'Ropa','Ropa y calzado',200.00,'shopping','2026-12-04 21:34:26.934000','2026-12-04 21:34:26.934000',1,'2026-12'),(3,'Transporte','Taxis por aplicativo y Metropolitano',250.00,'car','2026-12-04 21:34:26.934000','2026-12-04 21:34:26.934000',1,'2026-12'),(4,'Servicios','Luz, agua, internet y celular',300.00,'home','2026-12-04 21:34:26.934000','2026-12-04 21:34:26.934000',1,'2026-12'),(5,'Entretenimiento','Streaming, cine y salidas',120.00,'gamepad','2026-12-04 21:34:26.934000','2026-12-04 21:34:26.934000',1,'2026-12'),(6,'Salud','Farmacia y consultas',150.00,'health','2026-12-04 21:34:26.934000','2026-12-04 21:34:26.934000',1,'2026-12');
/*!40000 ALTER TABLE `core_financebudget` ENABLE KEYS */;
DROP TABLE IF EXISTS `core_financetransaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_financetransaction` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_label` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_type` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `status` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `occurred_at` datetime(6) NOT NULL,
  `account_id` bigint DEFAULT NULL,
  `owner_id` bigint NOT NULL,
  `kind` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transfer_group` char(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `core_financetransact_account_id_f3ec7f87_fk_core_fina` (`account_id`),
  KEY `core_financetransaction_transfer_group_9ae49b66` (`transfer_group`),
  KEY `finance_tx_owner_date_idx` (`owner_id`,`occurred_at` DESC),
  CONSTRAINT `core_financetransact_account_id_f3ec7f87_fk_core_fina` FOREIGN KEY (`account_id`) REFERENCES `core_financeaccount` (`id`),
  CONSTRAINT `core_financetransaction_owner_id_eff2b39d_fk_accounts_user_id` FOREIGN KEY (`owner_id`) REFERENCES `accounts_user` (`id`),
  CONSTRAINT `finance_tx_amount_positive` CHECK ((`amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=179 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `core_financetransaction` DISABLE KEYS */;
INSERT INTO `core_financetransaction` (`id`, `account_label`, `name`, `category`, `transaction_type`, `amount`, `status`, `occurred_at`, `account_id`, `owner_id`, `kind`, `transfer_group`) VALUES (1,'','Saldo inicial','Saldo inicial','INGRESO',2500.00,'Acreditado','2026-07-01 12:00:00.000000',1,1,'OPENING',NULL),(2,'','Saldo inicial','Saldo inicial','INGRESO',150.00,'Acreditado','2026-07-01 12:00:00.000000',2,1,'OPENING',NULL),(3,'','Saldo inicial','Saldo inicial','INGRESO',200.00,'Acreditado','2026-07-01 12:00:00.000000',3,1,'OPENING',NULL),(4,'','Sueldo - Andina Tech SAC','Salario','INGRESO',4200.00,'Acreditado','2026-07-01 14:00:00.000000',1,1,'REGULAR',NULL),(5,'','Recarga de Yape','Transferencia','GASTO',400.00,'Completado','2026-07-02 15:00:00.000000',1,1,'TRANSFER','a79dab6d344247788813287aef9568ae'),(6,'','Recarga de Yape','Transferencia','INGRESO',400.00,'Acreditado','2026-07-02 15:00:00.000000',2,1,'TRANSFER','a79dab6d344247788813287aef9568ae'),(7,'','Retiro en cajero BCP','Transferencia','GASTO',300.00,'Completado','2026-07-02 23:00:00.000000',1,1,'TRANSFER','828dd46a6f8a4c25838bc4c51f6cdc9e'),(8,'','Retiro en cajero BCP','Transferencia','INGRESO',300.00,'Acreditado','2026-07-02 23:00:00.000000',3,1,'TRANSFER','828dd46a6f8a4c25838bc4c51f6cdc9e'),(9,'','Alquiler del departamento','Vivienda','GASTO',1300.00,'Completado','2026-07-03 13:00:00.000000',1,1,'REGULAR',NULL),(10,'','Wong','Alimentación','GASTO',206.60,'Completado','2026-07-04 18:00:00.000000',1,1,'REGULAR',NULL),(11,'','Cabify','Transporte','GASTO',16.37,'Completado','2026-07-05 23:45:00.000000',2,1,'REGULAR',NULL),(12,'','Mercado de Surquillo','Alimentación','GASTO',54.21,'Completado','2026-07-07 19:30:00.000000',2,1,'REGULAR',NULL),(13,'','InDrive','Transporte','GASTO',19.47,'Completado','2026-07-10 00:45:00.000000',2,1,'REGULAR',NULL),(14,'','Menú del día','Alimentación','GASTO',12.25,'Completado','2026-07-10 20:15:00.000000',2,1,'REGULAR',NULL),(15,'','Netflix','Entretenimiento','GASTO',44.90,'Completado','2026-07-11 02:00:00.000000',1,1,'REGULAR',NULL),(16,'','Menú del día','Alimentación','GASTO',16.08,'Completado','2026-07-12 20:45:00.000000',3,1,'REGULAR',NULL),(17,'','Cabify','Transporte','GASTO',9.18,'Completado','2026-07-14 16:30:00.000000',2,1,'REGULAR',NULL),(18,'','Recarga tarjeta Metropolitano','Transporte','GASTO',16.64,'Completado','2026-07-15 02:45:00.000000',3,1,'REGULAR',NULL),(19,'','Sedapal','Servicios','GASTO',58.48,'Completado','2026-07-15 13:00:00.000000',1,1,'REGULAR',NULL),(20,'','Tottus','Alimentación','GASTO',78.14,'Completado','2026-07-15 16:00:00.000000',1,1,'REGULAR',NULL),(21,'','Claro Hogar - internet y celular','Servicios','GASTO',119.90,'Completado','2026-07-16 00:00:00.000000',1,1,'REGULAR',NULL),(22,'','Cabify','Transporte','GASTO',26.40,'Completado','2026-07-16 15:45:00.000000',2,1,'REGULAR',NULL),(23,'','Luz del Sur','Servicios','GASTO',118.69,'Completado','2026-07-16 18:00:00.000000',1,1,'REGULAR',NULL),(24,'','InDrive','Transporte','GASTO',25.48,'Completado','2026-07-18 19:30:00.000000',2,1,'REGULAR',NULL),(25,'','Wong','Alimentación','GASTO',183.04,'Completado','2026-07-20 21:45:00.000000',2,1,'REGULAR',NULL),(26,'','Inkafarma','Salud','GASTO',39.89,'Completado','2026-07-21 01:15:00.000000',2,1,'REGULAR',NULL),(27,'','InDrive','Transporte','GASTO',23.63,'Completado','2026-07-22 00:45:00.000000',2,1,'REGULAR',NULL),(28,'','Menú del día','Alimentación','GASTO',12.91,'Completado','2026-07-24 21:00:00.000000',2,1,'REGULAR',NULL),(29,'','Rappi','Alimentación','GASTO',54.38,'Completado','2026-07-25 15:00:00.000000',2,1,'REGULAR',NULL),(30,'','Cineplanet','Entretenimiento','GASTO',31.33,'Completado','2026-07-25 21:30:00.000000',3,1,'REGULAR',NULL),(31,'','Recarga tarjeta Metropolitano','Transporte','GASTO',14.63,'Completado','2026-07-26 14:45:00.000000',3,1,'REGULAR',NULL),(32,'','Recarga tarjeta Metropolitano','Transporte','GASTO',13.24,'Completado','2026-07-26 19:00:00.000000',3,1,'REGULAR',NULL),(33,'','Mercado de Surquillo','Alimentación','GASTO',65.16,'Completado','2026-07-27 14:45:00.000000',3,1,'REGULAR',NULL),(34,'','Menú del día','Alimentación','GASTO',16.07,'Completado','2026-07-28 14:45:00.000000',2,1,'REGULAR',NULL),(35,'','Rappi','Alimentación','GASTO',48.57,'Completado','2026-07-28 19:45:00.000000',2,1,'REGULAR',NULL),(36,'','Sueldo - Andina Tech SAC','Salario','INGRESO',4200.00,'Acreditado','2026-08-01 14:00:00.000000',1,1,'REGULAR',NULL),(37,'','Recarga tarjeta Metropolitano','Transporte','GASTO',15.75,'Completado','2026-08-01 18:15:00.000000',3,1,'REGULAR',NULL),(38,'','Recarga de Yape','Transferencia','GASTO',400.00,'Completado','2026-08-02 15:00:00.000000',1,1,'TRANSFER','c79778bcfc4f48b19bb87790c5b7290f'),(39,'','Recarga de Yape','Transferencia','INGRESO',400.00,'Acreditado','2026-08-02 15:00:00.000000',2,1,'TRANSFER','c79778bcfc4f48b19bb87790c5b7290f'),(40,'','Retiro en cajero BCP','Transferencia','GASTO',300.00,'Completado','2026-08-02 23:00:00.000000',1,1,'TRANSFER','2c3d7c8cbf4a452aad2ab3e4d5f9ca2b'),(41,'','Retiro en cajero BCP','Transferencia','INGRESO',300.00,'Acreditado','2026-08-02 23:00:00.000000',3,1,'TRANSFER','2c3d7c8cbf4a452aad2ab3e4d5f9ca2b'),(42,'','Alquiler del departamento','Vivienda','GASTO',1300.00,'Completado','2026-08-03 13:00:00.000000',1,1,'REGULAR',NULL),(43,'','Mercado de Surquillo','Alimentación','GASTO',53.42,'Completado','2026-08-04 19:00:00.000000',3,1,'REGULAR',NULL),(44,'','Recarga tarjeta Metropolitano','Transporte','GASTO',15.83,'Completado','2026-08-04 22:30:00.000000',3,1,'REGULAR',NULL),(45,'','Menú del día','Alimentación','GASTO',15.44,'Completado','2026-08-05 22:15:00.000000',2,1,'REGULAR',NULL),(46,'','Cineplanet','Entretenimiento','GASTO',37.88,'Completado','2026-08-09 22:00:00.000000',3,1,'REGULAR',NULL),(47,'','Netflix','Entretenimiento','GASTO',44.90,'Completado','2026-08-11 02:00:00.000000',1,1,'REGULAR',NULL),(48,'','InDrive','Transporte','GASTO',11.45,'Completado','2026-08-11 21:45:00.000000',2,1,'REGULAR',NULL),(49,'','Plaza Vea','Alimentación','GASTO',149.42,'Completado','2026-08-11 23:45:00.000000',1,1,'REGULAR',NULL),(50,'','InDrive','Transporte','GASTO',12.57,'Completado','2026-08-13 17:15:00.000000',2,1,'REGULAR',NULL),(51,'','Cabify','Transporte','GASTO',26.77,'Completado','2026-08-13 17:45:00.000000',2,1,'REGULAR',NULL),(52,'','Mercado de Surquillo','Alimentación','GASTO',55.80,'Completado','2026-08-14 01:15:00.000000',3,1,'REGULAR',NULL),(53,'','Sedapal','Servicios','GASTO',71.09,'Completado','2026-08-14 15:00:00.000000',1,1,'REGULAR',NULL),(54,'','Menú del día','Alimentación','GASTO',16.77,'Completado','2026-08-15 18:00:00.000000',2,1,'REGULAR',NULL),(55,'','Cabify','Transporte','GASTO',18.57,'Completado','2026-08-15 20:45:00.000000',2,1,'REGULAR',NULL),(56,'','Recarga tarjeta Metropolitano','Transporte','GASTO',15.58,'Completado','2026-08-15 23:30:00.000000',3,1,'REGULAR',NULL),(57,'','Claro Hogar - internet y celular','Servicios','GASTO',119.90,'Completado','2026-08-16 00:00:00.000000',1,1,'REGULAR',NULL),(58,'','Tottus','Alimentación','GASTO',73.83,'Completado','2026-08-16 22:15:00.000000',2,1,'REGULAR',NULL),(59,'','Rappi','Alimentación','GASTO',51.44,'Completado','2026-08-17 00:00:00.000000',2,1,'REGULAR',NULL),(60,'','Luz del Sur','Servicios','GASTO',106.60,'Completado','2026-08-19 17:15:00.000000',1,1,'REGULAR',NULL),(61,'','Menú del día','Alimentación','GASTO',12.34,'Completado','2026-08-20 16:00:00.000000',2,1,'REGULAR',NULL),(62,'','Curso de Excel - Crehana','Educación','GASTO',89.90,'Completado','2026-08-20 21:00:00.000000',1,1,'REGULAR',NULL),(63,'','Rappi','Alimentación','GASTO',43.50,'Completado','2026-08-21 15:00:00.000000',2,1,'REGULAR',NULL),(64,'','Tottus','Alimentación','GASTO',143.18,'Completado','2026-08-22 15:15:00.000000',1,1,'REGULAR',NULL),(65,'','Mifarma','Salud','GASTO',71.50,'Completado','2026-08-25 01:15:00.000000',2,1,'REGULAR',NULL),(66,'','Menú del día','Alimentación','GASTO',15.35,'Completado','2026-08-25 13:00:00.000000',2,1,'REGULAR',NULL),(67,'','Cabify','Transporte','GASTO',22.54,'Completado','2026-08-26 21:15:00.000000',2,1,'REGULAR',NULL),(68,'','Cabify','Transporte','GASTO',9.10,'Completado','2026-08-27 14:15:00.000000',2,1,'REGULAR',NULL),(69,'','Sueldo - Andina Tech SAC','Salario','INGRESO',4200.00,'Acreditado','2026-09-01 14:00:00.000000',1,1,'REGULAR',NULL),(70,'','Rappi','Alimentación','GASTO',42.01,'Completado','2026-09-01 19:15:00.000000',1,1,'REGULAR',NULL),(71,'','Recarga de Yape','Transferencia','GASTO',400.00,'Completado','2026-09-02 15:00:00.000000',1,1,'TRANSFER','6090dcafe7454beea1057ccf9d33acc1'),(72,'','Recarga de Yape','Transferencia','INGRESO',400.00,'Acreditado','2026-09-02 15:00:00.000000',2,1,'TRANSFER','6090dcafe7454beea1057ccf9d33acc1'),(73,'','Retiro en cajero BCP','Transferencia','GASTO',300.00,'Completado','2026-09-02 23:00:00.000000',1,1,'TRANSFER','90ccfa516f344d17adc10201ff2df29b'),(74,'','Retiro en cajero BCP','Transferencia','INGRESO',300.00,'Acreditado','2026-09-02 23:00:00.000000',3,1,'TRANSFER','90ccfa516f344d17adc10201ff2df29b'),(75,'','Recarga tarjeta Metropolitano','Transporte','GASTO',14.81,'Completado','2026-09-02 23:00:00.000000',3,1,'REGULAR',NULL),(76,'','Alquiler del departamento','Vivienda','GASTO',1300.00,'Completado','2026-09-03 13:00:00.000000',1,1,'REGULAR',NULL),(77,'','Rappi','Alimentación','GASTO',49.45,'Completado','2026-09-04 13:15:00.000000',1,1,'REGULAR',NULL),(78,'','Mifarma','Salud','GASTO',72.86,'Completado','2026-09-05 20:00:00.000000',1,1,'REGULAR',NULL),(79,'','InDrive','Transporte','GASTO',27.20,'Completado','2026-09-06 21:00:00.000000',2,1,'REGULAR',NULL),(80,'','Menú del día','Alimentación','GASTO',13.66,'Completado','2026-09-07 21:00:00.000000',3,1,'REGULAR',NULL),(81,'','Recarga tarjeta Metropolitano','Transporte','GASTO',17.24,'Completado','2026-09-08 23:15:00.000000',3,1,'REGULAR',NULL),(82,'','Tottus','Alimentación','GASTO',127.44,'Completado','2026-09-09 17:00:00.000000',1,1,'REGULAR',NULL),(83,'','Tottus','Alimentación','GASTO',111.60,'Completado','2026-09-10 14:00:00.000000',2,1,'REGULAR',NULL),(84,'','Menú del día','Alimentación','GASTO',13.25,'Completado','2026-09-11 00:30:00.000000',2,1,'REGULAR',NULL),(85,'','Netflix','Entretenimiento','GASTO',44.90,'Completado','2026-09-11 02:00:00.000000',1,1,'REGULAR',NULL),(86,'','Proyecto freelance - diseño web','Honorarios','INGRESO',850.00,'Acreditado','2026-09-12 16:00:00.000000',1,1,'REGULAR',NULL),(87,'','Luz del Sur','Servicios','GASTO',129.95,'Completado','2026-09-12 18:45:00.000000',1,1,'REGULAR',NULL),(88,'','Cabify','Transporte','GASTO',24.87,'Completado','2026-09-13 16:45:00.000000',2,1,'REGULAR',NULL),(89,'','Menú del día','Alimentación','GASTO',16.47,'Completado','2026-09-13 17:30:00.000000',3,1,'REGULAR',NULL),(90,'','Plaza Vea','Alimentación','GASTO',98.53,'Completado','2026-09-14 13:00:00.000000',1,1,'REGULAR',NULL),(91,'','Claro Hogar - internet y celular','Servicios','GASTO',119.90,'Completado','2026-09-16 00:00:00.000000',1,1,'REGULAR',NULL),(92,'','Cabify','Transporte','GASTO',15.44,'Completado','2026-09-18 20:45:00.000000',2,1,'REGULAR',NULL),(93,'','Mercado de Surquillo','Alimentación','GASTO',55.65,'Completado','2026-09-20 20:45:00.000000',3,1,'REGULAR',NULL),(94,'','Mercado de Surquillo','Alimentación','GASTO',50.89,'Completado','2026-09-20 23:00:00.000000',2,1,'REGULAR',NULL),(95,'','Cabify','Transporte','GASTO',20.32,'Completado','2026-09-21 22:00:00.000000',2,1,'REGULAR',NULL),(96,'','InDrive','Transporte','GASTO',21.96,'Completado','2026-09-22 02:30:00.000000',2,1,'REGULAR',NULL),(97,'','Menú del día','Alimentación','GASTO',17.55,'Completado','2026-09-25 19:30:00.000000',3,1,'REGULAR',NULL),(98,'','Salida con amigos','Entretenimiento','GASTO',37.24,'Completado','2026-09-26 13:15:00.000000',2,1,'REGULAR',NULL),(99,'','InDrive','Transporte','GASTO',9.33,'Completado','2026-09-26 15:15:00.000000',2,1,'REGULAR',NULL),(100,'','Recarga tarjeta Metropolitano','Transporte','GASTO',18.81,'Completado','2026-09-26 16:30:00.000000',3,1,'REGULAR',NULL),(101,'','Sedapal','Servicios','GASTO',46.48,'Completado','2026-09-26 23:30:00.000000',1,1,'REGULAR',NULL),(102,'','Sueldo - Andina Tech SAC','Salario','INGRESO',4200.00,'Acreditado','2026-10-01 14:00:00.000000',1,1,'REGULAR',NULL),(103,'','Recarga de Yape','Transferencia','GASTO',400.00,'Completado','2026-10-02 15:00:00.000000',1,1,'TRANSFER','b716a0d2631e40128705dfa650be3f7b'),(104,'','Recarga de Yape','Transferencia','INGRESO',400.00,'Acreditado','2026-10-02 15:00:00.000000',2,1,'TRANSFER','b716a0d2631e40128705dfa650be3f7b'),(105,'','Retiro en cajero BCP','Transferencia','GASTO',300.00,'Completado','2026-10-02 23:00:00.000000',1,1,'TRANSFER','f2428ffa46b844748925165f1837d5b6'),(106,'','Retiro en cajero BCP','Transferencia','INGRESO',300.00,'Acreditado','2026-10-02 23:00:00.000000',3,1,'TRANSFER','f2428ffa46b844748925165f1837d5b6'),(107,'','Alquiler del departamento','Vivienda','GASTO',1300.00,'Completado','2026-10-03 13:00:00.000000',1,1,'REGULAR',NULL),(108,'','Plaza Vea','Alimentación','GASTO',153.81,'Completado','2026-10-04 13:15:00.000000',2,1,'REGULAR',NULL),(109,'','InDrive','Transporte','GASTO',22.99,'Completado','2026-10-04 21:15:00.000000',2,1,'REGULAR',NULL),(110,'','InDrive','Transporte','GASTO',15.60,'Completado','2026-10-06 18:45:00.000000',2,1,'REGULAR',NULL),(111,'','Recarga tarjeta Metropolitano','Transporte','GASTO',14.41,'Completado','2026-10-07 15:45:00.000000',3,1,'REGULAR',NULL),(112,'','Recarga tarjeta Metropolitano','Transporte','GASTO',14.19,'Completado','2026-10-09 02:30:00.000000',3,1,'REGULAR',NULL),(113,'','Sedapal','Servicios','GASTO',53.58,'Completado','2026-10-09 15:30:00.000000',1,1,'REGULAR',NULL),(114,'','Netflix','Entretenimiento','GASTO',44.90,'Completado','2026-10-11 02:00:00.000000',1,1,'REGULAR',NULL),(115,'','Luz del Sur','Servicios','GASTO',106.82,'Completado','2026-10-12 02:00:00.000000',1,1,'REGULAR',NULL),(116,'','Recarga tarjeta Metropolitano','Transporte','GASTO',18.25,'Completado','2026-10-13 18:15:00.000000',3,1,'REGULAR',NULL),(117,'','Plaza Vea','Alimentación','GASTO',74.01,'Completado','2026-10-13 19:15:00.000000',1,1,'REGULAR',NULL),(118,'','Depósito de ahorro familiar','Depósito','INGRESO',500.00,'Acreditado','2026-10-14 17:00:00.000000',1,1,'DEPOSIT',NULL),(119,'','Claro Hogar - internet y celular','Servicios','GASTO',119.90,'Completado','2026-10-16 00:00:00.000000',1,1,'REGULAR',NULL),(120,'','InDrive','Transporte','GASTO',14.37,'Completado','2026-10-16 14:00:00.000000',2,1,'REGULAR',NULL),(121,'','Menú del día','Alimentación','GASTO',13.19,'Completado','2026-10-18 15:15:00.000000',3,1,'REGULAR',NULL),(122,'','Rappi','Alimentación','GASTO',29.35,'Completado','2026-10-18 15:15:00.000000',2,1,'REGULAR',NULL),(123,'','Menú del día','Alimentación','GASTO',15.97,'Completado','2026-10-18 17:30:00.000000',3,1,'REGULAR',NULL),(124,'','Wong','Alimentación','GASTO',177.09,'Completado','2026-10-19 00:30:00.000000',1,1,'REGULAR',NULL),(125,'','Mifarma','Salud','GASTO',54.04,'Completado','2026-10-19 01:00:00.000000',1,1,'REGULAR',NULL),(126,'','Cabify','Transporte','GASTO',24.95,'Completado','2026-10-19 18:00:00.000000',2,1,'REGULAR',NULL),(127,'','InDrive','Transporte','GASTO',27.62,'Completado','2026-10-21 14:30:00.000000',2,1,'REGULAR',NULL),(128,'','Salida con amigos','Entretenimiento','GASTO',47.51,'Completado','2026-10-21 19:45:00.000000',2,1,'REGULAR',NULL),(129,'','Mercado de Surquillo','Alimentación','GASTO',50.42,'Completado','2026-10-24 19:30:00.000000',2,1,'REGULAR',NULL),(130,'','Mercado de Surquillo','Alimentación','GASTO',48.99,'Completado','2026-10-24 22:15:00.000000',3,1,'REGULAR',NULL),(131,'','Menú del día','Alimentación','GASTO',16.32,'Completado','2026-10-24 23:00:00.000000',2,1,'REGULAR',NULL),(132,'','Cabify','Transporte','GASTO',24.42,'Completado','2026-10-26 20:30:00.000000',2,1,'REGULAR',NULL),(133,'','Menú del día','Alimentación','GASTO',13.83,'Completado','2026-10-27 01:15:00.000000',3,1,'REGULAR',NULL),(134,'','Rappi','Alimentación','GASTO',37.39,'Completado','2026-10-27 18:00:00.000000',1,1,'REGULAR',NULL),(135,'','Sueldo - Andina Tech SAC','Salario','INGRESO',4200.00,'Acreditado','2026-11-01 14:00:00.000000',1,1,'REGULAR',NULL),(136,'','Sedapal','Servicios','GASTO',57.57,'Completado','2026-11-01 20:15:00.000000',1,1,'REGULAR',NULL),(137,'','Menú del día','Alimentación','GASTO',17.27,'Completado','2026-11-02 01:15:00.000000',2,1,'REGULAR',NULL),(138,'','Recarga de Yape','Transferencia','GASTO',400.00,'Completado','2026-11-02 15:00:00.000000',1,1,'TRANSFER','bc258c0dd82043ea83afde228ed6d2e8'),(139,'','Recarga de Yape','Transferencia','INGRESO',400.00,'Acreditado','2026-11-02 15:00:00.000000',2,1,'TRANSFER','bc258c0dd82043ea83afde228ed6d2e8'),(140,'','Retiro en cajero BCP','Transferencia','GASTO',300.00,'Completado','2026-11-02 23:00:00.000000',1,1,'TRANSFER','556e96911f7c4528a7b4bdc58c79f765'),(141,'','Retiro en cajero BCP','Transferencia','INGRESO',300.00,'Acreditado','2026-11-02 23:00:00.000000',3,1,'TRANSFER','556e96911f7c4528a7b4bdc58c79f765'),(142,'','Menú del día','Alimentación','GASTO',14.75,'Completado','2026-11-03 01:15:00.000000',3,1,'REGULAR',NULL),(143,'','Alquiler del departamento','Vivienda','GASTO',1300.00,'Completado','2026-11-03 13:00:00.000000',1,1,'REGULAR',NULL),(144,'','Rappi','Alimentación','GASTO',29.42,'Completado','2026-11-03 22:45:00.000000',2,1,'REGULAR',NULL),(145,'','Cabify','Transporte','GASTO',15.22,'Completado','2026-11-07 18:30:00.000000',2,1,'REGULAR',NULL),(146,'','Rappi','Alimentación','GASTO',53.89,'Completado','2026-11-08 20:15:00.000000',2,1,'REGULAR',NULL),(147,'','Cabify','Transporte','GASTO',20.26,'Completado','2026-11-09 19:00:00.000000',2,1,'REGULAR',NULL),(148,'','Netflix','Entretenimiento','GASTO',44.90,'Completado','2026-11-11 02:00:00.000000',1,1,'REGULAR',NULL),(149,'','Tottus','Alimentación','GASTO',61.72,'Completado','2026-11-11 13:45:00.000000',1,1,'REGULAR',NULL),(150,'','Cineplanet','Entretenimiento','GASTO',31.22,'Completado','2026-11-12 23:45:00.000000',2,1,'REGULAR',NULL),(151,'','Claro Hogar - internet y celular','Servicios','GASTO',119.90,'Completado','2026-11-16 00:00:00.000000',1,1,'REGULAR',NULL),(152,'','Recarga tarjeta Metropolitano','Transporte','GASTO',15.00,'Completado','2026-11-16 22:00:00.000000',3,1,'REGULAR',NULL),(153,'','InDrive','Transporte','GASTO',16.11,'Completado','2026-11-16 23:30:00.000000',2,1,'REGULAR',NULL),(154,'','InDrive','Transporte','GASTO',26.13,'Completado','2026-11-17 01:30:00.000000',2,1,'REGULAR',NULL),(155,'','Mifarma','Salud','GASTO',41.19,'Completado','2026-11-17 16:30:00.000000',1,1,'REGULAR',NULL),(156,'','Mercado de Surquillo','Alimentación','GASTO',52.36,'Completado','2026-11-19 00:30:00.000000',3,1,'REGULAR',NULL),(157,'','Menú del día','Alimentación','GASTO',13.59,'Completado','2026-11-19 01:00:00.000000',3,1,'REGULAR',NULL),(158,'','Recarga tarjeta Metropolitano','Transporte','GASTO',17.43,'Completado','2026-11-19 13:45:00.000000',3,1,'REGULAR',NULL),(159,'','InDrive','Transporte','GASTO',27.08,'Completado','2026-11-20 20:30:00.000000',2,1,'REGULAR',NULL),(160,'','Menú del día','Alimentación','GASTO',17.69,'Completado','2026-11-20 23:30:00.000000',3,1,'REGULAR',NULL),(161,'','Recarga tarjeta Metropolitano','Transporte','GASTO',10.79,'Completado','2026-11-22 18:30:00.000000',3,1,'REGULAR',NULL),(162,'','Tottus','Alimentación','GASTO',171.27,'Completado','2026-11-22 19:30:00.000000',1,1,'REGULAR',NULL),(163,'','Saga Falabella - ropa','Ropa','GASTO',179.90,'Completado','2026-11-22 22:00:00.000000',1,1,'REGULAR',NULL),(164,'','Wong','Alimentación','GASTO',117.69,'Completado','2026-11-23 02:15:00.000000',2,1,'REGULAR',NULL),(165,'','Proyecto freelance - landing page','Honorarios','INGRESO',850.00,'Acreditado','2026-11-25 15:00:00.000000',1,1,'REGULAR',NULL),(166,'','Luz del Sur','Servicios','GASTO',134.91,'Completado','2026-11-25 17:45:00.000000',1,1,'REGULAR',NULL),(167,'','Cabify','Transporte','GASTO',11.72,'Completado','2026-11-27 17:00:00.000000',2,1,'REGULAR',NULL),(168,'','Mercado de Surquillo','Alimentación','GASTO',52.75,'Completado','2026-11-28 01:45:00.000000',2,1,'REGULAR',NULL),(169,'','Sueldo - Andina Tech SAC','Salario','INGRESO',4200.00,'Acreditado','2026-12-01 14:00:00.000000',1,1,'REGULAR',NULL),(170,'','InDrive','Transporte','GASTO',14.88,'Completado','2026-12-01 21:15:00.000000',2,1,'REGULAR',NULL),(171,'','Sedapal','Servicios','GASTO',61.61,'Completado','2026-12-02 14:00:00.000000',1,1,'REGULAR',NULL),(172,'','Recarga de Yape','Transferencia','GASTO',400.00,'Completado','2026-12-02 15:00:00.000000',1,1,'TRANSFER','059b570da05041018ff4dda766b23101'),(173,'','Recarga de Yape','Transferencia','INGRESO',400.00,'Acreditado','2026-12-02 15:00:00.000000',2,1,'TRANSFER','059b570da05041018ff4dda766b23101'),(174,'','Retiro en cajero BCP','Transferencia','GASTO',300.00,'Completado','2026-12-02 23:00:00.000000',1,1,'TRANSFER','8ace62c19fd14f07b38260f041098ff9'),(175,'','Retiro en cajero BCP','Transferencia','INGRESO',300.00,'Acreditado','2026-12-02 23:00:00.000000',3,1,'TRANSFER','8ace62c19fd14f07b38260f041098ff9'),(176,'','Alquiler del departamento','Vivienda','GASTO',1300.00,'Completado','2026-12-03 13:00:00.000000',1,1,'REGULAR',NULL),(177,'','InDrive','Transporte','GASTO',12.87,'Completado','2026-12-04 15:15:00.000000',2,1,'REGULAR',NULL),(178,'','Menú del día','Alimentación','GASTO',12.28,'Completado','2026-12-04 18:30:00.000000',2,1,'REGULAR',NULL);
/*!40000 ALTER TABLE `core_financetransaction` ENABLE KEYS */;
DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_accounts_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES (11,'accounts','user'),(1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'contenttypes','contenttype'),(10,'core','alertevaluation'),(6,'core','financeaccount'),(7,'core','financealert'),(8,'core','financebudget'),(9,'core','financetransaction'),(13,'goals','goalcontribution'),(12,'goals','savingsgoal'),(5,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES (1,'contenttypes','0001_initial','2026-12-04 21:34:46.007634'),(2,'contenttypes','0002_remove_content_type_name','2026-12-04 21:34:46.121873'),(3,'auth','0001_initial','2026-12-04 21:34:46.471599'),(4,'auth','0002_alter_permission_name_max_length','2026-12-04 21:34:46.539933'),(5,'auth','0003_alter_user_email_max_length','2026-12-04 21:34:46.545676'),(6,'auth','0004_alter_user_username_opts','2026-12-04 21:34:46.552469'),(7,'auth','0005_alter_user_last_login_null','2026-12-04 21:34:46.558608'),(8,'auth','0006_require_contenttypes_0002','2026-12-04 21:34:46.561136'),(9,'auth','0007_alter_validators_add_error_messages','2026-12-04 21:34:46.566931'),(10,'auth','0008_alter_user_username_max_length','2026-12-04 21:34:46.572890'),(11,'auth','0009_alter_user_last_name_max_length','2026-12-04 21:34:46.577874'),(12,'auth','0010_alter_group_name_max_length','2026-12-04 21:34:46.591475'),(13,'auth','0011_update_proxy_permissions','2026-12-04 21:34:46.598968'),(14,'auth','0012_alter_user_first_name_max_length','2026-12-04 21:34:46.604580'),(15,'accounts','0001_initial','2026-12-04 21:34:46.962869'),(16,'accounts','0002_user_session_version','2026-12-04 21:34:47.053718'),(17,'admin','0001_initial','2026-12-04 21:34:47.218777'),(18,'admin','0002_logentry_remove_auto_add','2026-12-04 21:34:47.229147'),(19,'admin','0003_logentry_add_action_flag_choices','2026-12-04 21:34:47.235334'),(20,'core','0001_initial','2026-12-04 21:34:47.895291'),(21,'core','0002_remove_financebudget_unique_finance_budget_per_owner_and_more','2026-12-04 21:34:48.051366'),(22,'core','0003_financeprofile','2026-12-04 21:34:48.166278'),(23,'core','0004_movement_kind_and_archived_accounts','2026-12-04 21:34:48.398427'),(24,'core','0005_classify_movements_and_reconcile_balances','2026-12-04 21:34:48.415812'),(25,'core','0006_computed_budgets_and_constraints','2026-12-04 21:34:49.048340'),(26,'core','0007_alert_engine','2026-12-04 21:34:49.933918'),(27,'core','0008_normalize_alert_levels','2026-12-04 21:34:49.946498'),(28,'core','0009_account_names_and_alert_currency','2026-12-04 21:34:50.115603'),(29,'core','0010_goal_alert_rules','2026-12-04 21:34:50.125323'),(30,'goals','0001_initial','2026-12-04 21:34:50.442257'),(31,'sessions','0001_initial','2026-12-04 21:34:50.483886');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
DROP TABLE IF EXISTS `goals_goalcontribution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `goals_goalcontribution` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kind` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `occurred_at` date NOT NULL,
  `note` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `goal_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `goals_goalcontribution_goal_id_a1131542_fk_goals_savingsgoal_id` (`goal_id`),
  CONSTRAINT `goals_goalcontribution_goal_id_a1131542_fk_goals_savingsgoal_id` FOREIGN KEY (`goal_id`) REFERENCES `goals_savingsgoal` (`id`),
  CONSTRAINT `goal_contribution_amount_positive` CHECK ((`amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `goals_goalcontribution` DISABLE KEYS */;
INSERT INTO `goals_goalcontribution` (`id`, `kind`, `amount`, `occurred_at`, `note`, `created_at`, `goal_id`) VALUES (1,'APORTE',600.00,'2026-08-03','Monto inicial','2026-12-04 21:34:26.936000',1),(2,'APORTE',380.00,'2026-09-02','Separado del sueldo','2026-12-04 21:34:26.936000',1),(3,'APORTE',380.00,'2026-10-02','Separado del sueldo','2026-12-04 21:34:26.936000',1),(4,'APORTE',380.00,'2026-11-02','Separado del sueldo','2026-12-04 21:34:26.936000',1),(5,'APORTE',380.00,'2026-12-02','Separado del sueldo','2026-12-04 21:34:26.937000',1),(6,'APORTE',300.00,'2026-07-10','Monto inicial','2026-12-04 21:34:26.937000',2),(7,'APORTE',150.00,'2026-08-05','','2026-12-04 21:34:26.937000',2),(8,'APORTE',150.00,'2026-09-05','','2026-12-04 21:34:26.938000',2),(9,'RETIRO',100.00,'2026-10-18','Imprevisto: reparación del celular','2026-12-04 21:34:26.939000',2),(10,'APORTE',120.00,'2026-11-05','','2026-12-04 21:34:26.939000',2);
/*!40000 ALTER TABLE `goals_goalcontribution` ENABLE KEYS */;
DROP TABLE IF EXISTS `goals_savingsgoal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `goals_savingsgoal` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_amount` decimal(12,2) NOT NULL,
  `target_date` date NOT NULL,
  `archived` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `owner_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `goals_savingsgoal_owner_id_d64083eb_fk_accounts_user_id` (`owner_id`),
  CONSTRAINT `goals_savingsgoal_owner_id_d64083eb_fk_accounts_user_id` FOREIGN KEY (`owner_id`) REFERENCES `accounts_user` (`id`),
  CONSTRAINT `savings_goal_target_positive` CHECK ((`target_amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `goals_savingsgoal` DISABLE KEYS */;
INSERT INTO `goals_savingsgoal` (`id`, `name`, `description`, `icon`, `target_amount`, `target_date`, `archived`, `created_at`, `updated_at`, `owner_id`) VALUES (1,'Laptop nueva','Para trabajar y estudiar desde casa','laptop',3500.00,'2027-04-30',0,'2026-08-03 14:00:00.000000','2026-12-04 21:34:26.935000',1),(2,'Viaje a Cusco','Pasajes y hospedaje para las vacaciones','plane',2000.00,'2027-02-28',0,'2026-07-10 14:00:00.000000','2026-12-04 21:34:26.937000',1);
/*!40000 ALTER TABLE `goals_savingsgoal` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;



-- =============================================================================
--  Fin del script. Verificacion rapida en MySQL Workbench:
--    USE finova;
--    SHOW TABLES;                                   -- 17 tablas
--    SELECT COUNT(*) FROM core_financetransaction;  -- 178
--    SELECT email, full_name FROM accounts_user;    -- demo@finova.local
-- =============================================================================
SET FOREIGN_KEY_CHECKS = 1;
