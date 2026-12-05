-- MariaDB dump 10.19  Distrib 10.11.19-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: tiketin_db2
-- ------------------------------------------------------
-- Server version	10.11.19-MariaDB-ubu2204

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `tiketin_db2`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tiketin_db2` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `tiketin_db2`;

--
-- Table structure for table `applications`
--

DROP TABLE IF EXISTS `applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `applications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `contact` varchar(100) NOT NULL,
  `organization` varchar(100) NOT NULL,
  `event_name` varchar(150) NOT NULL,
  `event_date` date NOT NULL,
  `event_time` varchar(30) NOT NULL DEFAULT '19:00 WIB',
  `event_location` varchar(150) NOT NULL DEFAULT 'Jakarta',
  `event_price` int(11) NOT NULL DEFAULT 0,
  `event_slots` int(11) NOT NULL DEFAULT 1,
  `event_category` varchar(50) NOT NULL DEFAULT 'Konser',
  `event_description` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `reason` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `image_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_applications_user` (`user_id`),
  CONSTRAINT `fk_applications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_app_slots` CHECK (`event_slots` >= 1),
  CONSTRAINT `chk_app_price` CHECK (`event_price` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `applications`
--

LOCK TABLES `applications` WRITE;
/*!40000 ALTER TABLE `applications` DISABLE KEYS */;
INSERT INTO `applications` VALUES
(1,2,'Senja Suara Management','081234567801','Senja Suara Creative','Senja Suara Indie Fest 2026','2026-11-15','16:00 WIB','Pantai Indah Kapuk, Jakarta Utara',175000,150,'Konser','Pengajuan organizer untuk konser indie tepi pantai.','approved','Dokumen legalitas dan portofolio penyelenggaraan terverifikasi sah.','2026-10-28 05:35:12','event_01_senja_suara_indie.jpg'),
(2,3,'Jelajah Nusantara Tour','081234567802','PT Jelajah Pesona Nusantara','Ekspedisi Bahari Kepulauan Seribu','2026-11-28','07:30 WIB','Dermaga Marina Ancol, Jakarta Utara',250000,40,'Wisata','Pengajuan promosi wisata bahari ramah lingkungan.','approved','Izin operasional biro perjalanan wisata lengkap dan aktif.','2026-10-28 05:35:12','event_03_kepulauan_seribu.jpg'),
(3,4,'Ruang Kreatif Hub','081234567803','Yayasan Ruang Suara Kreatif','Tech Creator Summit 2026','2026-12-12','09:00 WIB','Menara Kuningan Auditorium, Jakarta Selatan',120000,200,'Seminar','Pengajuan seminar teknologi dan ekosistem kreator digital.','approved','Proposal acara sangat matang dan profil pembicara valid.','2026-10-28 05:35:12','event_05_tech_creator_summit.jpg'),
(4,5,'Ilyas Gaming','081298761234','Komunitas Musik Kampus','Rock Kampus Euphoria','2026-12-30','19:00 WIB','Stadion Indoor Kampus, Jakarta',35000,80,'Konser','Konser amal musik rock antar mahasiswa se-Jabodetabek.','rejected','Surat izin peminjaman gedung stadion kampus belum dilampirkan.','2026-10-28 05:35:12',NULL),
(5,6,'Rez Komalima','081345678912','Lingkar Seni Tradisi','Pentas Tari Selendang Sutra','2027-01-10','15:00 WIB','Gedung Kesenian Riau, Pekanbaru',45000,90,'Konser','Pentas tari daerah kolosal dengan iringan musik Melayu.','pending',NULL,'2026-10-28 05:35:12','app_05_tari_riau.jpg'),
(6,7,'Ayam hartxyy','081567890123','Inovasi Digital Riau','Riau Startup Pitching Day','2027-01-20','09:00 WIB','Co-working Space Sukajadi, Pekanbaru',75000,60,'Seminar','Ajang temu pendiri startup lokal dengan pemodal ventura.','rejected','adas','2026-10-28 05:35:12',NULL),
(7,8,'Alam Aja','081789012345','Alam Creative Planner','Pameran Vendor Pernikahan Tradisional','2027-02-05','10:00 WIB','SKA Co-Ex Ballroom, Pekanbaru',25000,300,'Seminar','Eksibisi gaun pengantin, katering, dan dekorasi pelaminan.','approved','Portofolio event wedding organizer berskala besar telah terverifikasi.','2026-10-28 05:35:12','event_15_pernikahan_tradisional.jpg'),
(8,9,'Farel Gilang','081901234567','Sumatra Gaming League','Sumatra Esports Championship 2027','2027-02-14','13:00 WIB','Mall Ciputra Seraya Atrium, Pekanbaru',50000,160,'Konser','Turnamen game antar tim terbaik se-Sumatera.','approved',NULL,'2026-10-28 05:35:12','event_22_sumatra_esports.jpg'),
(9,10,'Fakhry Ramdhani','081212349876','Kolektif Fotografi Indonesia','Street Photography Masterclass & Photowalk','2027-02-21','07:00 WIB','Kawasan Kota Lama, Semarang',110000,25,'Seminar','Pelatihan komposisi fotografi jalanan bersama fotografer profesional.','rejected','event jelek','2026-10-28 05:35:12',NULL),
(10,5,'Ilyas Gaming','081298761234','Ilyas Sound Production','Lokakarya Audio Mixing & Mastering','2027-03-01','14:00 WIB','Studio Musik Senopati, Jakarta Selatan',180000,20,'Seminar','Belajar mixing audio rekaman menggunakan Digital Audio Workstation.','rejected','Rincian instruktur dan silabus workshop belum memenuhi standar teknis platform.','2026-10-28 05:35:12','app_16_audio_mixing.jpg'),
(13,8,'Alam Aja','081789012345','Alam Creative Planner','Pameran Vendor Pernikahan Tradisional','2027-02-05','10:00 WIB','SKA Co-Ex Ballroom, Pekanbaru',25000,300,'Seminar','Eksibisi gaun pengantin, katering, dan dekorasi pelaminan.','approved',NULL,'2026-11-06 02:49:16','event_15_pernikahan_tradisional.jpg'),
(14,5,'Ilyas Gaming','081298761234','Ilyas Sound Production','Lokakarya Audio Mixing & Mastering','2027-03-01','14:00 WIB','Studio Musik Senopati, Jakarta Selatan',170000,70,'Seminar','soun horeg','rejected','gak cocok','2026-11-09 04:32:16','app_16_audio_mixing.jpg'),
(16,5,'Ilyas Gaming','081298761234','Ilyas Sound Production','Lokakarya Audio Mixing & Mastering','2027-03-01','14:00 WIB','Studio Musik Senopati, Jakarta Selatan',170000,70,'Seminar','soun horeg','rejected','mmm','2026-11-11 10:06:22','app_16_audio_mixing.jpg'),
(25,56,'salsa','1234','innoelecrtical','inno','2026-02-12','08:00','gedung c',75000,50,'Seminar','','pending',NULL,'2026-11-23 11:57:23','app_20261123_185723_35db41.png'),
(26,57,'WarssAja','wars','Wars Community','The First Snow','2026-12-31','21:00','ICE BSD JAKARTA',75000,50,'Konser','The Diamond Like Snowball','pending',NULL,'2026-11-24 01:52:34','app_20261124_085234_d6bb8c.jpg'),
(27,58,'gopal','1234','gvrgtrg','egeh','2026-12-22','09:00','rfreg',50000,50,'Konser','wfergegr','approved',NULL,'2026-11-24 02:17:35','app_20261124_091735_fa8a6c.png'),
(28,5,'Ilyas Gaming','081298761234','Ilyas Sound Production','Lokakarya Audio Mixing & Mastering','2027-03-01','14:00 WIB','Studio Musik Senopati, Jakarta Selatan',170000,70,'Seminar','sound horeg','approved',NULL,'2026-11-24 05:18:02','app_16_audio_mixing.jpg');
/*!40000 ALTER TABLE `applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `date` date NOT NULL,
  `time` varchar(30) NOT NULL DEFAULT '19:00 WIB',
  `location` varchar(150) NOT NULL DEFAULT 'Jakarta',
  `price` int(11) NOT NULL DEFAULT 0,
  `slots` int(11) NOT NULL DEFAULT 0,
  `category` varchar(50) NOT NULL DEFAULT 'Konser',
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `image_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_events_owner` (`owner_id`),
  CONSTRAINT `fk_events_owner` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_events_price` CHECK (`price` >= 0),
  CONSTRAINT `chk_events_slots` CHECK (`slots` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES
(1,2,'Senja Suara Indie Fest 2026','2026-11-15','16:00 WIB','Pantai Indah Kapuk, Jakarta Utara',175000,115,'Konser','Festival musik indie senja di tepi pantai bersama deretan musisi nasional terkemuka.','2026-10-28 05:35:12','event_01_senja_suara_indie.jpg'),
(2,2,'Ruang Bunyi Acoustic Night','2026-11-20','19:30 WIB','M Bloc Space, Jakarta Selatan',95000,80,'Konser','Pertunjukan musik akustik intim dan hangat di pusat skena kreatif anak muda Jakarta.','2026-10-28 05:35:12','event_02_ruang_bunyi_acoustic.jpg'),
(3,3,'Ekspedisi Bahari Kepulauan Seribu','2026-11-28','07:30 WIB','Dermaga Marina Ancol, Jakarta Utara',250000,35,'Wisata','Jelajah pulau eksotis, snorkeling terumbu karang alami, dan jamuan kuliner lokal pesisir.','2026-10-28 05:35:12','event_03_kepulauan_seribu.jpg'),
(4,3,'Heritage Walk Kota Tua Batavia','2026-12-05','08:30 WIB','Taman Fatahillah, Jakarta Barat',65000,48,'Wisata','Tur sejarah interaktif menyusuri lorong peninggalan kolonial dipandu sejarawan ahli.','2026-10-28 05:35:12','event_04_kota_tua_batavia.jpg'),
(5,4,'Tech Creator Summit 2026','2026-12-12','09:00 WIB','Menara Kuningan Auditorium, Jakarta Selatan',120000,200,'Seminar','Konferensi akbar tahunan praktisi kecerdasan buatan, web engineering, dan startup digital.','2026-10-28 05:35:12','event_05_tech_creator_summit.jpg'),
(6,4,'Workshop UI/UX Design System Modern','2026-12-18','13:00 WIB','Creative Hub Dago, Bandung',150000,34,'Seminar','Praktik langsung mendesain design token, komponen antarmuka, dan aksesibilitas web.','2026-10-28 05:35:12','event_06_workshop_uiux.jpg'),
(7,2,'Jazz di Balik Bukit Kars','2026-12-24','18:30 WIB','Tebing Breksi, D.I. Yogyakarta',210000,94,'Konser','Alunan saksofon magis di panggung terbuka berlatar pahatan tebing kapur nan eksotis.','2026-10-28 05:35:12','event_07_jazz_tebing_breksi.jpg'),
(8,3,'Pendakian Santai Golden Sunrise Prau','2027-01-08','05:00 WIB','Basecamp Patakbanteng, Wonosobo',320000,30,'Wisata','Menikmati panorama matahari terbit emas terbaik di Jawa Tengah dengan logistik terorganisir.','2026-10-28 05:35:12','event_08_golden_sunrise_prau.jpg'),
(9,4,'Seminar Cyber Security & Ethical Hacking','2027-01-15','10:00 WIB','Grand Ballroom Hotel Aston, Surabaya',85000,120,'Seminar','Bedah strategi pertahanan sistem informasi, mitigasi ransomware, dan live demo pentesting.','2026-10-28 05:35:12','event_09_cyber_security.jpg'),
(10,2,'Simfoni Nada Mahasiswa Nusantara','2027-01-22','19:00 WIB','Gedung Kesenian Jakarta, Jakarta Pusat',50000,250,'Konser','Pentas orkestra mahasiswa membawakan aransemen kontemporer lagu-lagu daerah Indonesia.','2026-10-28 05:35:12','event_10_simfoni_nusantara.jpg'),
(15,8,'Pameran Vendor Pernikahan Tradisional','2027-02-05','10:00 WIB','SKA Co-Ex Ballroom, Pekanbaru',25000,300,'Seminar','Eksibisi gaun pengantin, katering, dan dekorasi pelaminan.','2026-11-06 02:53:16','event_15_pernikahan_tradisional.jpg'),
(21,2,'innoelectrica','2026-11-18','19:00 WIB','gedng c',10000,100,'Seminar','aaaa','2026-11-11 10:05:28','event_21_innoelectrica.jpg'),
(22,9,'Sumatra Esports Championship 2027','2027-02-14','13:00 WIB','Mall Ciputra Seraya Atrium, Pekanbaru',50000,160,'Konser','Turnamen game antar tim terbaik se-Sumatera.','2026-11-11 10:06:42','event_22_sumatra_esports.jpg'),
(40,58,'egeh','2026-12-22','09:00','rfreg',50000,50,'Konser','wfergegr','2026-11-24 04:12:06','app_20261124_091735_fa8a6c.png'),
(41,5,'Lokakarya Audio Mixing & Mastering','2027-03-01','14:00 WIB','Studio Musik Senopati, Jakarta Selatan',170000,70,'Seminar','sound horeg','2026-11-24 05:19:07','app_16_audio_mixing.jpg');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_code` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` int(11) NOT NULL DEFAULT 0,
  `total_price` int(11) NOT NULL DEFAULT 0,
  `payment_method` varchar(50) NOT NULL,
  `payment_proof` varchar(255) DEFAULT NULL,
  `status` enum('menunggu','berhasil','terpakai','dibatalkan') NOT NULL DEFAULT 'menunggu',
  `purchased_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_orders_code` (`order_code`),
  KEY `fk_orders_user` (`user_id`),
  KEY `fk_orders_event` (`event_id`),
  CONSTRAINT `fk_orders_event` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_orders_quantity` CHECK (`quantity` >= 1 and `quantity` <= 10),
  CONSTRAINT `chk_orders_total` CHECK (`total_price` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES
(1,'ORD-202610-001',5,1,2,175000,350000,'Bank BCA','uploads/proof_ord001.jpg','berhasil','2026-10-20 02:15:00'),
(2,'ORD-202610-002',6,1,1,175000,175000,'Bank BRI','uploads/proof_ord002.jpg','berhasil','2026-10-20 04:30:00'),
(3,'ORD-202610-003',7,2,1,95000,95000,'Bank Mandiri','uploads/proof_ord003.jpg','berhasil','2026-10-21 07:05:00'),
(4,'ORD-202610-004',8,3,2,250000,500000,'Bank BCA','uploads/proof_ord004.jpg','berhasil','2026-10-21 09:45:00'),
(5,'ORD-202610-005',9,4,3,65000,195000,'Bank BSI','uploads/proof_ord005.jpg','berhasil','2026-10-22 03:20:00'),
(6,'ORD-202610-006',10,5,1,120000,120000,'QRIS All Payment','uploads/proof_ord006.jpg','berhasil','2026-10-22 06:10:00'),
(7,'ORD-202610-007',5,6,1,150000,150000,'Bank Mandiri','uploads/proof_ord007.jpg','berhasil','2026-10-23 01:50:00'),
(8,'ORD-202610-008',6,7,2,210000,420000,'Bank BCA','uploads/proof_ord008.jpg','menunggu','2026-10-24 12:15:00'),
(9,'ORD-202610-009',7,8,1,320000,320000,'Bank BNI','uploads/proof_ord009.jpg','dibatalkan','2026-10-25 08:40:00'),
(10,'ORD-202610-010',8,10,2,50000,100000,'Bank BCA','uploads/proof_ord010.jpg','berhasil','2026-10-26 04:00:00'),
(13,'TKT-20261030-41B0E9',2,7,6,210000,1260000,'QRIS','proof_20261030_032958_5a35b9ee.jpeg','menunggu','2026-10-30 02:29:58'),
(14,'TKT-20261106-6B021A',8,1,10,175000,1750000,'QRIS','proof_20261106_034523_d1521bb7.jpg','berhasil','2026-11-06 02:45:23'),
(18,'TKT-20261109-31E4E8',5,1,3,175000,525000,'Bank BCA — 8820192831 a.n Senja Suara Creative','proof_20261109_063340_68a780.jpg','menunggu','2026-11-08 23:33:40'),
(19,'TKT-20261109-18A28D',5,1,10,175000,1750000,'QRIS (Scan & Bayar)','proof_20261109_112808_62bb3f.jpg','berhasil','2026-11-09 04:28:08'),
(21,'TKT-20261111-E879A5',14,1,10,175000,1750000,'QRIS','proof_20261111_170226_176dd7.jpg','menunggu','2026-11-11 10:02:26'),
(22,'TKT-20261114-8BD635',1,1,1,175000,175000,'Bank BRI','proof_20261114_134820_8f46d3.png','menunggu','2026-11-14 06:48:20'),
(31,'TKT-20261114-0728EA',5,1,1,175000,175000,'Bank Mandiri','proof_20261114_155901_4c7a06.png','berhasil','2026-11-14 08:59:01'),
(44,'TKT-20261123-59C9A7',56,6,1,150000,150000,'QRIS','proof_20261123_185537_2125f9e7.png','menunggu','2026-11-23 11:55:37'),
(45,'TKT-20261123-BBF163',5,3,1,250000,250000,'QRIS','proof_20261123_205927_17f3eda5.jpg','menunggu','2026-11-23 13:59:27'),
(46,'TKT-20261124-6D5244',57,3,1,250000,250000,'QRIS','proof_20261124_084850_e6403ac4.jpg','menunggu','2026-11-24 01:48:50'),
(47,'TKT-20261124-D6EAF8',58,4,2,65000,130000,'Bank BCA','proof_20261124_091627_d47090d5.png','menunggu','2026-11-24 02:16:27'),
(48,'TKT-20261124-462578',5,3,3,250000,750000,'QRIS','proof_20261124_121444_050c1299.png','menunggu','2026-11-24 05:14:44');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `bank_name` varchar(50) NOT NULL,
  `account_number` varchar(50) NOT NULL,
  `account_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_payment_user` (`user_id`),
  CONSTRAINT `fk_payment_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES
(2,2,'Bank BRI','001201928371501','Senja Suara Creative',1,'2026-10-28 05:35:12'),
(3,2,'Bank Mandiri','1370019283120','Senja Suara Creative',1,'2026-10-28 05:35:12'),
(4,2,'QRIS All Payment','NMID-938201928311','Senja Suara Official',1,'2026-10-28 05:35:12'),
(5,3,'Bank BCA','7310928311','PT Jelajah Pesona Nusantara',1,'2026-10-28 05:35:12'),
(6,3,'Bank BNI','0892019382','PT Jelajah Pesona Nusantara',1,'2026-10-28 05:35:12'),
(7,3,'Bank BSI','7129384019','PT Jelajah Pesona Nusantara',1,'2026-10-28 05:35:12'),
(8,4,'Bank BCA','5420918239','Yayasan Ruang Suara Kreatif',1,'2026-10-28 05:35:12'),
(9,4,'Bank Mandiri','1560029381023','Yayasan Ruang Suara Kreatif',1,'2026-10-28 05:35:12'),
(10,4,'Bank Permata','9281029381','Yayasan Ruang Suara Kreatif',1,'2026-10-28 05:35:12');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `ticket_code` varchar(50) NOT NULL,
  `purchase_price` int(11) NOT NULL DEFAULT 0,
  `status` enum('pending','valid','used','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_tickets_code` (`ticket_code`),
  KEY `fk_tickets_order` (`order_id`),
  KEY `fk_tickets_event` (`event_id`),
  CONSTRAINT `fk_tickets_event` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_tickets_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_tickets_price` CHECK (`purchase_price` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES
(1,1,1,'TKT-202610-001A',175000,'valid','2026-10-20 02:16:00'),
(2,1,1,'TKT-202610-001B',175000,'valid','2026-10-20 02:16:00'),
(3,2,1,'TKT-202610-002A',175000,'used','2026-10-20 04:31:00'),
(4,3,2,'TKT-202610-003A',95000,'valid','2026-10-21 07:06:00'),
(5,4,3,'TKT-202610-004A',250000,'valid','2026-10-21 09:46:00'),
(6,4,3,'TKT-202610-004B',250000,'valid','2026-10-21 09:46:00'),
(7,5,4,'TKT-202610-005A',65000,'valid','2026-10-22 03:21:00'),
(8,5,4,'TKT-202610-005B',65000,'valid','2026-10-22 03:21:00'),
(9,5,4,'TKT-202610-005C',65000,'used','2026-10-22 03:21:00'),
(10,6,5,'TKT-202610-006A',120000,'valid','2026-10-22 06:11:00'),
(11,7,6,'TKT-202610-007A',150000,'valid','2026-10-23 01:51:00'),
(12,10,10,'TKT-202610-010A',50000,'valid','2026-10-26 04:01:00'),
(13,10,10,'TKT-202610-010B',50000,'valid','2026-10-26 04:01:00'),
(20,13,7,'TKT-20261030-41B0E9-01',210000,'pending','2026-10-30 02:29:58'),
(21,13,7,'TKT-20261030-41B0E9-02',210000,'pending','2026-10-30 02:29:58'),
(22,13,7,'TKT-20261030-41B0E9-03',210000,'pending','2026-10-30 02:29:58'),
(23,13,7,'TKT-20261030-41B0E9-04',210000,'pending','2026-10-30 02:29:58'),
(24,13,7,'TKT-20261030-41B0E9-05',210000,'pending','2026-10-30 02:29:58'),
(25,13,7,'TKT-20261030-41B0E9-06',210000,'pending','2026-10-30 02:29:58'),
(26,14,1,'TKT-20261106-6B021A-01',175000,'valid','2026-11-06 02:45:23'),
(27,14,1,'TKT-20261106-6B021A-02',175000,'valid','2026-11-06 02:45:23'),
(28,14,1,'TKT-20261106-6B021A-03',175000,'valid','2026-11-06 02:45:23'),
(29,14,1,'TKT-20261106-6B021A-04',175000,'valid','2026-11-06 02:45:23'),
(30,14,1,'TKT-20261106-6B021A-05',175000,'valid','2026-11-06 02:45:23'),
(31,14,1,'TKT-20261106-6B021A-06',175000,'valid','2026-11-06 02:45:23'),
(32,14,1,'TKT-20261106-6B021A-07',175000,'valid','2026-11-06 02:45:23'),
(33,14,1,'TKT-20261106-6B021A-08',175000,'valid','2026-11-06 02:45:23'),
(34,14,1,'TKT-20261106-6B021A-09',175000,'valid','2026-11-06 02:45:23'),
(35,14,1,'TKT-20261106-6B021A-10',175000,'valid','2026-11-06 02:45:23'),
(42,18,1,'TKT-20261109-31E4E8-01',175000,'pending','2026-11-08 23:33:40'),
(43,18,1,'TKT-20261109-31E4E8-02',175000,'pending','2026-11-08 23:33:40'),
(44,18,1,'TKT-20261109-31E4E8-03',175000,'pending','2026-11-08 23:33:40'),
(45,19,1,'TKT-20261109-18A28D-01',175000,'valid','2026-11-09 04:28:08'),
(46,19,1,'TKT-20261109-18A28D-02',175000,'valid','2026-11-09 04:28:08'),
(47,19,1,'TKT-20261109-18A28D-03',175000,'valid','2026-11-09 04:28:08'),
(48,19,1,'TKT-20261109-18A28D-04',175000,'valid','2026-11-09 04:28:08'),
(49,19,1,'TKT-20261109-18A28D-05',175000,'valid','2026-11-09 04:28:08'),
(50,19,1,'TKT-20261109-18A28D-06',175000,'valid','2026-11-09 04:28:08'),
(51,19,1,'TKT-20261109-18A28D-07',175000,'valid','2026-11-09 04:28:08'),
(52,19,1,'TKT-20261109-18A28D-08',175000,'valid','2026-11-09 04:28:08'),
(53,19,1,'TKT-20261109-18A28D-09',175000,'valid','2026-11-09 04:28:08'),
(54,19,1,'TKT-20261109-18A28D-10',175000,'valid','2026-11-09 04:28:08'),
(58,21,1,'TKT-20261111-E879A5-01',175000,'pending','2026-11-11 10:02:26'),
(59,21,1,'TKT-20261111-E879A5-02',175000,'pending','2026-11-11 10:02:26'),
(60,21,1,'TKT-20261111-E879A5-03',175000,'pending','2026-11-11 10:02:26'),
(61,21,1,'TKT-20261111-E879A5-04',175000,'pending','2026-11-11 10:02:26'),
(62,21,1,'TKT-20261111-E879A5-05',175000,'pending','2026-11-11 10:02:26'),
(63,21,1,'TKT-20261111-E879A5-06',175000,'pending','2026-11-11 10:02:26'),
(64,21,1,'TKT-20261111-E879A5-07',175000,'pending','2026-11-11 10:02:26'),
(65,21,1,'TKT-20261111-E879A5-08',175000,'pending','2026-11-11 10:02:26'),
(66,21,1,'TKT-20261111-E879A5-09',175000,'pending','2026-11-11 10:02:26'),
(67,21,1,'TKT-20261111-E879A5-10',175000,'pending','2026-11-11 10:02:26'),
(68,22,1,'TKT-20261114-8BD635-01',175000,'pending','2026-11-14 06:48:20'),
(78,31,1,'TKT-20261114-0728EA-01',175000,'valid','2026-11-14 08:59:01'),
(93,44,6,'TKT-20261123-59C9A7-01',150000,'pending','2026-11-23 11:55:37'),
(94,45,3,'TKT-20261123-BBF163-01',250000,'pending','2026-11-23 13:59:27'),
(95,46,3,'TKT-20261124-6D5244-01',250000,'pending','2026-11-24 01:48:50'),
(96,47,4,'TKT-20261124-D6EAF8-01',65000,'pending','2026-11-24 02:16:27'),
(97,47,4,'TKT-20261124-D6EAF8-02',65000,'pending','2026-11-24 02:16:27'),
(98,48,3,'TKT-20261124-462578-01',250000,'pending','2026-11-24 05:14:44'),
(99,48,3,'TKT-20261124-462578-02',250000,'pending','2026-11-24 05:14:44'),
(100,48,3,'TKT-20261124-462578-03',250000,'pending','2026-11-24 05:14:44');
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','organizer','user') NOT NULL DEFAULT 'user',
  `full_name` varchar(100) NOT NULL,
  `organization` varchar(100) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `avatar_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'admin','$2y$10$Ap.rAObrG4ZKlnibFL1SVO//VduWTZGZ/tHw8UaNKp6xc43jrT2Aa','admin','Administrator Tiketin',NULL,NULL,NULL,'2026-10-28 05:35:12'),
(2,'senjasuara','$2y$10$dINsxYOl7juKgqN.rvye6.Cj8VJmfopnWDPZoFNw/zpMpRprZvNk.','organizer','Senja Suara Management','Senja Suara Creative',NULL,NULL,'2026-10-28 05:35:12'),
(3,'jelajah_nusantara','$2y$10$VCbexSSJw70e4BM9JCavWeO79JR5EH2rRnoKjdKjquqKq2q0vkgKK','organizer','Jelajah Nusantara Tour','PT Jelajah Pesona Nusantara',NULL,NULL,'2026-10-28 05:35:12'),
(4,'ruang_kreatif','$2y$10$S8i5KiaA0T2tKIZbcebLj.R67g1XwxOhhZm.qyIlc5xR7YQF/k7su','organizer','Ruang Kreatif Hub','Yayasan Ruang Suara Kreatif',NULL,NULL,'2026-10-28 05:35:12'),
(5,'ilyas','$2y$10$GG.9rjdlvj0.6J2ARDTiPuYZv4HMQWrWGcAiG4ikzeHeghlpONSje','organizer','Ilyas Gaming','Ilyas Sound Production',NULL,NULL,'2026-10-28 05:35:12'),
(6,'akiel','$2y$10$YQAeDeB43TU4veX5EBiq7e7R8dxHh8VNVWvU68uRrhlZK8r2.JFTC','user','Rez Komalima',NULL,NULL,NULL,'2026-10-28 05:35:12'),
(7,'hartxyy','$2y$10$rjRbEXkLxL8r2z6tOdACUeYEBK4nGte2Uxp9nhokd6tVLXMbXiGBm','user','Ayam hartxyy',NULL,NULL,NULL,'2026-10-28 05:35:12'),
(8,'alam','$2y$10$u6kEceaAsUnZF.QJ4so9peQzo7MjPOnORa2uFetqu70onwAuZJxc.','organizer','Alam Aja','Alam Creative Planner',NULL,NULL,'2026-10-28 05:35:12'),
(9,'perel','$2y$10$QIDORW2xE5KwwpbXRkVjLe961kodEMV2vKCvA0nvEjpKbwoxhX1KS','organizer','Farel Gilang','Sumatra Gaming League',NULL,NULL,'2026-10-28 05:35:12'),
(10,'pakry','$2y$10$2KZevcwlhzLvlZvYaDa0Aen1/hVmUymTOuUXEX2Qi57n70jgT/QE.','user','Fakhry Ramdhani',NULL,NULL,NULL,'2026-10-28 05:35:12'),
(14,'alip','$2y$10$ACRTNZ.lXFqs2q5sEycUTeDJrY0l4gUp5YY3rCKGta8EKbwXAKWY.','user','alip',NULL,NULL,NULL,'2026-11-11 09:59:31'),
(15,'al','$2y$10$J7R/Od7i8fhxYs0ORB2PF.oWBKQNXBq5M8zbhaahgeSKtxMo3CGIS','user','al',NULL,NULL,NULL,'2026-11-14 07:38:57'),
(56,'salsab','$2y$10$ApB6skkTF7zohRN1BAUQD.zrw3sNypYpk.RHn.hRkY2M7Kg/mwyBu','user','salsa',NULL,NULL,NULL,'2026-11-23 11:55:04'),
(57,'Warss','$2y$10$pXSjG7QXMcFM1u.GK1rQw.o39Yep3hLrnmcvhuk9VO1krc/bZASwO','user','WarssAja',NULL,NULL,NULL,'2026-11-24 01:48:01'),
(58,'gopal','$2y$10$BL3rh2mZmGSIhknsTvwgmuONgiHTgqqk9NpGKkWYnFtS6IhCQ2Vci','organizer','gopal','gvrgtrg',NULL,NULL,'2026-11-24 02:15:52');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-05 23:35:20