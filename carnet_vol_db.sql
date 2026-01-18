-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 18, 2026 at 07:04 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `carnet_vol_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `historique_vols`
--

CREATE TABLE `historique_vols` (
  `id` int(11) NOT NULL,
  `vol_id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `date_archivage` timestamp NOT NULL DEFAULT current_timestamp(),
  `date_vol` date DEFAULT NULL,
  `heure_depart` time DEFAULT NULL,
  `heure_arrivee` time DEFAULT NULL,
  `duree_vol` time DEFAULT NULL,
  `aerodrome_depart` varchar(100) DEFAULT NULL,
  `aerodrome_arrivee` varchar(100) DEFAULT NULL,
  `immatriculation_avion` varchar(20) DEFAULT NULL,
  `type_vol` enum('jour','nuit') DEFAULT NULL,
  `observations` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `adresse` text DEFAULT NULL,
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp(),
  `date_modification` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `actif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id`, `nom`, `prenom`, `email`, `mot_de_passe`, `telephone`, `adresse`, `date_creation`, `date_modification`, `actif`) VALUES
(1, 'Nourhene', 'Bc', 'nourhene.bc3@gmail.com', 'Nourhene', '222', 'CALAIS', '2026-01-07 16:52:00', '2026-01-07 16:52:00', 1),
(2, 'Nourhene', 'BC', 'nourhene.bc2@gmail.com', '$2b$12$FyHtErFES9.Loonpd87zru01wcErvVYBK./dvQf4j163JAVUa4WTC', '2342342', '432424234', '2026-01-07 17:10:55', '2026-01-07 17:26:08', 1),
(3, 'AAAA', 'BBBB', 'n', '$2b$12$6ldrgySCUQbvJUWeM1667u5gAXdI3iqU2J0n5HE2lC/fAk9O1fzzq', '3434434', '35453', '2026-01-12 20:01:39', '2026-01-12 20:01:39', 1);

-- --------------------------------------------------------

--
-- Table structure for table `vols`
--

CREATE TABLE `vols` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `date_vol` date NOT NULL,
  `heure_depart` time NOT NULL,
  `heure_arrivee` time NOT NULL,
  `duree_vol` time GENERATED ALWAYS AS (timediff(`heure_arrivee`,`heure_depart`)) STORED,
  `aerodrome_depart` varchar(100) NOT NULL,
  `aerodrome_arrivee` varchar(100) NOT NULL,
  `immatriculation_avion` varchar(20) NOT NULL,
  `type_avion` varchar(50) DEFAULT NULL,
  `type_vol` enum('jour','nuit') NOT NULL,
  `nature_vol` varchar(100) DEFAULT NULL,
  `latitude_depart` decimal(10,8) DEFAULT NULL,
  `longitude_depart` decimal(11,8) DEFAULT NULL,
  `nom_instructeur` varchar(100) DEFAULT NULL,
  `observations` text DEFAULT NULL,
  `archive` tinyint(1) DEFAULT 0,
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp(),
  `date_modification` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vols`
--

INSERT INTO `vols` (`id`, `utilisateur_id`, `date_vol`, `heure_depart`, `heure_arrivee`, `aerodrome_depart`, `aerodrome_arrivee`, `immatriculation_avion`, `type_avion`, `type_vol`, `nature_vol`, `latitude_depart`, `longitude_depart`, `nom_instructeur`, `observations`, `archive`, `date_creation`, `date_modification`) VALUES
(1, 2, '2026-01-07', '00:00:23', '00:00:23', 'P', 'T', 'TTT', 'TT', 'nuit', 'TT', NULL, NULL, 'TT', 'TT', 1, '2026-01-07 17:12:42', '2026-01-07 17:18:58'),
(2, 2, '2026-01-07', '08:30:00', '03:30:00', 'PARIS', 'NYC', 'AZAZAZA', 'EAEAE', 'nuit', 'ZEZE', NULL, NULL, 'EZEZ', 'ZRZ', 0, '2026-01-07 17:19:50', '2026-01-07 17:19:50'),
(3, 3, '2026-01-12', '00:00:12', '00:00:13', 'PARIS', 'TUNIS', '56464', 'CCGS', 'jour', 'SOLO', NULL, NULL, 'ZDZE', 'ZE', 1, '2026-01-12 20:02:45', '2026-01-12 20:03:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `historique_vols`
--
ALTER TABLE `historique_vols`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_utilisateur_hist` (`utilisateur_id`),
  ADD KEY `idx_date_archivage` (`date_archivage`);

--
-- Indexes for table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`);

--
-- Indexes for table `vols`
--
ALTER TABLE `vols`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_utilisateur` (`utilisateur_id`),
  ADD KEY `idx_date` (`date_vol`),
  ADD KEY `idx_archive` (`archive`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `historique_vols`
--
ALTER TABLE `historique_vols`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `vols`
--
ALTER TABLE `vols`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `historique_vols`
--
ALTER TABLE `historique_vols`
  ADD CONSTRAINT `historique_vols_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vols`
--
ALTER TABLE `vols`
  ADD CONSTRAINT `vols_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
