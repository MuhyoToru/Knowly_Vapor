-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : ven. 11 avr. 2025 à 17:15
-- Version du serveur : 10.4.28-MariaDB
-- Version de PHP : 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `knowly_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `questions`
--

CREATE TABLE `questions` (
  `id` binary(16) NOT NULL,
  `statement` varchar(255) DEFAULT NULL,
  `response` varchar(255) DEFAULT NULL,
  `is_shared` tinyint(1) DEFAULT NULL,
  `creation_date` date DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  `id_user` binary(16) DEFAULT NULL,
  `id_question_difficulty` binary(16) DEFAULT NULL,
  `id_question_theme` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `questions`
--

INSERT INTO `questions` (`id`, `statement`, `response`, `is_shared`, `creation_date`, `is_deleted`, `id_user`, `id_question_difficulty`, `id_question_theme`) VALUES
(0xa9dee7963d7c48d4bded17be8a48d75e, 'Combien font 1+1 ?', '2', 1, '2025-03-21', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x590b4289ae1e41a089b8a150bb6e4ea3),
(0xbe9779229d7544b7889cae7313b7d9d7, 'Combien font 2+2 ?', '4', 1, '2025-04-11', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x590b4289ae1e41a089b8a150bb6e4ea3);

-- --------------------------------------------------------

--
-- Structure de la table `question_difficultys`
--

CREATE TABLE `question_difficultys` (
  `id` binary(16) NOT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `question_difficultys`
--

INSERT INTO `question_difficultys` (`id`, `name`) VALUES
(0x1ba744b533594078ab8daccd7c79a2da, 'Difficile'),
(0xc0dfbfd94f694604a1eb38c6f6fa10a3, 'Facile'),
(0xd96a74e2f95a4e2285123545778edfc9, 'Moyen');

-- --------------------------------------------------------

--
-- Structure de la table `question_favorites`
--

CREATE TABLE `question_favorites` (
  `id` binary(16) NOT NULL,
  `streak` int(11) DEFAULT NULL,
  `next_response_date` date DEFAULT NULL,
  `id_user` binary(16) DEFAULT NULL,
  `id_question` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `question_favorites`
--

INSERT INTO `question_favorites` (`id`, `streak`, `next_response_date`, `id_user`, `id_question`) VALUES
(0x4e2a10b8e9a447caa9a4ada65bd1ecca, 0, '2025-04-11', 0x31a16d369ea0441980079aba874691f8, 0xbe9779229d7544b7889cae7313b7d9d7),
(0xffa094e5fe384a1fbb5d5cd4db5366b3, 6, '2025-04-18', 0x31a16d369ea0441980079aba874691f8, 0xa9dee7963d7c48d4bded17be8a48d75e);

-- --------------------------------------------------------

--
-- Structure de la table `question_themes`
--

CREATE TABLE `question_themes` (
  `id` binary(16) NOT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `question_themes`
--

INSERT INTO `question_themes` (`id`, `name`) VALUES
(0x238b37c2ad8a4b9b89e648ea1a89107b, 'Biologie'),
(0x4fd03bc274be448ab1c4927a91e1c19b, 'Physique'),
(0x590b4289ae1e41a089b8a150bb6e4ea3, 'Mathématique'),
(0x7039ae7b101b4e4caf774ab23ada853a, 'Français'),
(0xba2ab4e0ee584c6bab5ea390de9fee96, 'Géographie'),
(0xbc2f5f7128c942c0b07c263245569ef9, 'Histoire'),
(0xe447e12132304b119be0629495fd77bf, 'Anglais'),
(0xe9bc675f74a34486a30c78d1c4bcfc52, 'Informatique'),
(0xfb10adb979994bc893a0eb0347534ead, 'Chimie');

-- --------------------------------------------------------

--
-- Structure de la table `reports`
--

CREATE TABLE `reports` (
  `id` binary(16) NOT NULL,
  `more_details` varchar(255) DEFAULT NULL,
  `creation_date` date DEFAULT NULL,
  `id_user` binary(16) DEFAULT NULL,
  `id_question` binary(16) DEFAULT NULL,
  `id_report_theme` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `report_themes`
--

CREATE TABLE `report_themes` (
  `id` binary(16) NOT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `report_themes`
--

INSERT INTO `report_themes` (`id`, `name`) VALUES
(0x122705b040fc4d9da768eb159fb07633, 'Difficulté mal choisie'),
(0x15b92372ef444418bc97cc9ff47b9531, 'Mauvais thème'),
(0xac41e31143574e2685d094a1c0f6aab7, 'Question mal formulée'),
(0xdb5a5615b9a047688e6f5847b92c21f3, 'Question vulgaire'),
(0xe52b0aa2ce50449d855f11e5c12c2f3b, 'Mauvaise réponse'),
(0xfc1218dc85ac49f9af746ca9eb60041e, 'Autre');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` binary(16) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  `date_creation_account` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `is_deleted`, `date_creation_account`) VALUES
(0x31a16d369ea0441980079aba874691f8, 'Louis', 'louis@test.com', '$2b$12$T9WYGXmDoRI6Hzpz9RnrV.NPMEIuTIVpuq.FM.f7A0Epxq9i6t8dm', 0, '2025-03-20'),
(0x78867977678d4de7a9d75576aca2bf93, 'Pierre', 'pierre@test.com', '$2b$12$MjpLdtRA1ah3WhGZqQXDk.RrZ/WSy6t3toY0.mEWfhn8a2pmW40gm', 1, '2025-03-06');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_question_difficulty` (`id_question_difficulty`),
  ADD KEY `id_question_theme` (`id_question_theme`);

--
-- Index pour la table `question_difficultys`
--
ALTER TABLE `question_difficultys`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `question_favorites`
--
ALTER TABLE `question_favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_question` (`id_question`);

--
-- Index pour la table `question_themes`
--
ALTER TABLE `question_themes`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_question` (`id_question`),
  ADD KEY `id_report_theme` (`id_report_theme`);

--
-- Index pour la table `report_themes`
--
ALTER TABLE `report_themes`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `questions_ibfk_2` FOREIGN KEY (`id_question_difficulty`) REFERENCES `question_difficultys` (`id`),
  ADD CONSTRAINT `questions_ibfk_3` FOREIGN KEY (`id_question_theme`) REFERENCES `question_themes` (`id`);

--
-- Contraintes pour la table `question_favorites`
--
ALTER TABLE `question_favorites`
  ADD CONSTRAINT `question_favorites_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `question_favorites_ibfk_2` FOREIGN KEY (`id_question`) REFERENCES `questions` (`id`);

--
-- Contraintes pour la table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`id_question`) REFERENCES `questions` (`id`),
  ADD CONSTRAINT `reports_ibfk_3` FOREIGN KEY (`id_report_theme`) REFERENCES `report_themes` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
