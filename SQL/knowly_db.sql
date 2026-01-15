-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : ven. 19 sep. 2025 à 17:16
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
-- Doublure de structure pour la vue `fav_questions`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `fav_questions` (
`id` binary(16)
,`statement` varchar(255)
,`response` varchar(255)
,`is_shared` tinyint(1)
,`creation_date` date
,`is_deleted` tinyint(1)
,`id_user` binary(16)
,`id_question_difficulty` binary(16)
,`id_question_theme` binary(16)
,`next_response_date` date
,`streak` int(11)
);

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
(0x07d3ee1c7b4a4360922a64679de7f2e7, 'Combien y a t-il de planète dans le système solaire ?', '8', 1, '2025-04-17', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x4fd03bc274be448ab1c4927a91e1c19b),
(0x39178a4630a311f0bba202bd5dc36ec7, 'Quelle est la capitale de la France ?', 'Paris', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0xba2ab4e0ee584c6bab5ea390de9fee96),
(0x3917d56e30a311f0bba202bd5dc36ec7, 'Combien de continents existe-t-il ?', '7', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xd96a74e2f95a4e2285123545778edfc9, 0xba2ab4e0ee584c6bab5ea390de9fee96),
(0x3917d88e30a311f0bba202bd5dc36ec7, 'Quel est l’élément chimique He ?', 'Helium', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0xfb10adb979994bc893a0eb0347534ead),
(0x3917d99c30a311f0bba202bd5dc36ec7, 'Quel est le résultat de 5x5 ?', '25', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x590b4289ae1e41a089b8a150bb6e4ea3),
(0x3917f65230a311f0bba202bd5dc36ec7, 'Qui a écrit \"Le Cid\" ?', 'Corneille', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xd96a74e2f95a4e2285123545778edfc9, 0x7039ae7b101b4e4caf774ab23ada853a),
(0x3917fe4030a311f0bba202bd5dc36ec7, 'Quel est le pays d’origine du mot \"Ketchup\" ?', 'Chine', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0xbc2f5f7128c942c0b07c263245569ef9),
(0x3917ff8a30a311f0bba202bd5dc36ec7, 'Combien de côtés a un hexagone ?', '6', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x590b4289ae1e41a089b8a150bb6e4ea3),
(0x3918006630a311f0bba202bd5dc36ec7, 'Qu’est-ce qu’un synonyme ?', 'Un mot qui a un sens proche d’un autre', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x7039ae7b101b4e4caf774ab23ada853a),
(0x3918013830a311f0bba202bd5dc36ec7, 'Quel est l’organe principal de la respiration ?', 'Les poumons', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xd96a74e2f95a4e2285123545778edfc9, 0x238b37c2ad8a4b9b89e648ea1a89107b),
(0x3918020030a311f0bba202bd5dc36ec7, 'Que mesure un thermomètre ?', 'La température', 1, '2025-05-14', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x4fd03bc274be448ab1c4927a91e1c19b),
(0x391802c830a311f0bba202bd5dc36ec7, 'Quelle est la langue parlée au Brésil ?', 'Portugais', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0xba2ab4e0ee584c6bab5ea390de9fee96),
(0x391803c230a311f0bba202bd5dc36ec7, 'Quelle planète est la plus proche du Soleil ?', 'Mercure', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xd96a74e2f95a4e2285123545778edfc9, 0x4fd03bc274be448ab1c4927a91e1c19b),
(0x3918048030a311f0bba202bd5dc36ec7, 'Quelle est la racine carrée de 81 ?', '9', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x590b4289ae1e41a089b8a150bb6e4ea3),
(0x3918054830a311f0bba202bd5dc36ec7, 'Quel est le mot anglais pour \"chien\" ?', 'Dog', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0xe447e12132304b119be0629495fd77bf),
(0x391805fc30a311f0bba202bd5dc36ec7, 'Que produit un volcan ?', 'De la lave', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xd96a74e2f95a4e2285123545778edfc9, 0x4fd03bc274be448ab1c4927a91e1c19b),
(0x391806f630a311f0bba202bd5dc36ec7, 'Quel est l’océan le plus grand ?', 'Pacifique', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xd96a74e2f95a4e2285123545778edfc9, 0xba2ab4e0ee584c6bab5ea390de9fee96),
(0x391807be30a311f0bba202bd5dc36ec7, 'Quelle est la capitale du Canada ?', 'Ottawa', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xd96a74e2f95a4e2285123545778edfc9, 0xba2ab4e0ee584c6bab5ea390de9fee96),
(0x3918087c30a311f0bba202bd5dc36ec7, 'Quel animal est le plus grand sur Terre ?', 'La baleine bleue', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x238b37c2ad8a4b9b89e648ea1a89107b),
(0x3918093a30a311f0bba202bd5dc36ec7, 'Quel est l’acide dans notre estomac ?', 'Acide chlorhydrique', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x1ba744b533594078ab8daccd7c79a2da, 0xfb10adb979994bc893a0eb0347534ead),
(0x39180a1630a311f0bba202bd5dc36ec7, 'Que veut dire HTTP ?', 'HyperText Transfer Protocol', 1, '2025-05-14', 0, 0x34e8d0e7fa6c44d690103c738ae8ad06, 0xd96a74e2f95a4e2285123545778edfc9, 0xe9bc675f74a34486a30c78d1c4bcfc52),
(0xa9dee7963d7c48d4bded17be8a48d75e, 'Combien font 1+1 ?', '2', 1, '2025-03-21', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x590b4289ae1e41a089b8a150bb6e4ea3),
(0xbe9779229d7544b7889cae7313b7d9d7, 'Combien font 2+2 ?', '4', 1, '2025-04-11', 0, 0x31a16d369ea0441980079aba874691f8, 0xc0dfbfd94f694604a1eb38c6f6fa10a3, 0x590b4289ae1e41a089b8a150bb6e4ea3);

--
-- Déclencheurs `questions`
--
DELIMITER $$
CREATE TRIGGER `addQuestionToFavorite` AFTER INSERT ON `questions` FOR EACH ROW BEGIN
    INSERT INTO question_favorites (id, streak, next_response_date, id_user, id_question)
    VALUES (UNHEX(REPLACE(UUID(), '-', '')), 0, NOW() + INTERVAL 1 DAY, NEW.id_user, NEW.id);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `removeQuestionFromFavorite` BEFORE DELETE ON `questions` FOR EACH ROW BEGIN
    DELETE FROM question_favorites
    WHERE id_user = OLD.id_user AND id_question = OLD.id;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `question_difficultys`
--

CREATE TABLE `question_difficultys` (
  `id` binary(16) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `difficulty_order` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `question_difficultys`
--

INSERT INTO `question_difficultys` (`id`, `name`, `difficulty_order`) VALUES
(0x1ba744b533594078ab8daccd7c79a2da, 'Difficile', 2),
(0xc0dfbfd94f694604a1eb38c6f6fa10a3, 'Facile', 0),
(0xd96a74e2f95a4e2285123545778edfc9, 'Moyen', 1);

-- --------------------------------------------------------

--
-- Structure de la table `question_favorites`
--

CREATE TABLE `question_favorites` (
  `id` binary(16) NOT NULL,
  `streak` int(11) DEFAULT NULL,
  `bestStreak` int(11) DEFAULT NULL,
  `next_response_date` date DEFAULT NULL,
  `id_user` binary(16) DEFAULT NULL,
  `id_question` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `question_favorites`
--

INSERT INTO `question_favorites` (`id`, `streak`, `bestStreak`, `next_response_date`, `id_user`, `id_question`) VALUES
(0x3917a21030a311f0bba202bd5dc36ec7, 5, 5, '2025-09-22', 0x31a16d369ea0441980079aba874691f8, 0x39178a4630a311f0bba202bd5dc36ec7),
(0x3917d7c630a311f0bba202bd5dc36ec7, 1, 0, '2025-09-17', 0x31a16d369ea0441980079aba874691f8, 0x3917d56e30a311f0bba202bd5dc36ec7),
(0x3917d92e30a311f0bba202bd5dc36ec7, 1, 1, '2025-09-18', 0x31a16d369ea0441980079aba874691f8, 0x3917d88e30a311f0bba202bd5dc36ec7),
(0x3917da1e30a311f0bba202bd5dc36ec7, 5, 4, '2025-09-17', 0x31a16d369ea0441980079aba874691f8, 0x3917d99c30a311f0bba202bd5dc36ec7),
(0x3917ff1c30a311f0bba202bd5dc36ec7, 6, 6, '2025-09-23', 0x31a16d369ea0441980079aba874691f8, 0x3917fe4030a311f0bba202bd5dc36ec7),
(0x3918001630a311f0bba202bd5dc36ec7, 3, 1, '2025-09-19', 0x31a16d369ea0441980079aba874691f8, 0x3917ff8a30a311f0bba202bd5dc36ec7),
(0x391800e830a311f0bba202bd5dc36ec7, 0, 0, '2025-09-17', 0x31a16d369ea0441980079aba874691f8, 0x3918006630a311f0bba202bd5dc36ec7),
(0x391801b030a311f0bba202bd5dc36ec7, 1, 1, '2025-09-18', 0x31a16d369ea0441980079aba874691f8, 0x3918013830a311f0bba202bd5dc36ec7),
(0x3918027830a311f0bba202bd5dc36ec7, 1, 3, '2025-09-18', 0x31a16d369ea0441980079aba874691f8, 0x3918020030a311f0bba202bd5dc36ec7),
(0x3918036830a311f0bba202bd5dc36ec7, 0, 0, '2025-05-13', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x391802c830a311f0bba202bd5dc36ec7),
(0x3918043a30a311f0bba202bd5dc36ec7, 3, 3, '2025-05-17', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x391803c230a311f0bba202bd5dc36ec7),
(0x391804f830a311f0bba202bd5dc36ec7, 4, 4, '2025-05-18', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x3918048030a311f0bba202bd5dc36ec7),
(0x391805b630a311f0bba202bd5dc36ec7, 0, 0, '2025-05-12', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x3918054830a311f0bba202bd5dc36ec7),
(0x3918066a30a311f0bba202bd5dc36ec7, 2, 2, '2025-05-19', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x391805fc30a311f0bba202bd5dc36ec7),
(0x3918077830a311f0bba202bd5dc36ec7, 1, 1, '2025-05-14', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x391806f630a311f0bba202bd5dc36ec7),
(0x3918082c30a311f0bba202bd5dc36ec7, 3, 3, '2025-05-17', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x391807be30a311f0bba202bd5dc36ec7),
(0x391808f430a311f0bba202bd5dc36ec7, 0, 0, '2025-05-11', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x3918087c30a311f0bba202bd5dc36ec7),
(0x391809c630a311f0bba202bd5dc36ec7, 2, 2, '2025-05-15', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x3918093a30a311f0bba202bd5dc36ec7),
(0x39180a8e30a311f0bba202bd5dc36ec7, 1, 1, '2025-05-16', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x39180a1630a311f0bba202bd5dc36ec7),
(0x4e2a10b8e9a447caa9a4ada65bd1ecca, 2, 1, '2025-09-18', 0x31a16d369ea0441980079aba874691f8, 0xbe9779229d7544b7889cae7313b7d9d7),
(0x53b4987a0c884a58a3cde2f31bc0df66, 2, 1, '2025-09-18', 0x31a16d369ea0441980079aba874691f8, 0x3918054830a311f0bba202bd5dc36ec7),
(0xd66fbc7a0b0a43f3a412bee414a51a6d, 0, 0, '2025-09-17', 0x31a16d369ea0441980079aba874691f8, 0x39180a1630a311f0bba202bd5dc36ec7),
(0xdfcb4d0a1b6d11f0bba202bd5dc36ec7, 1, 1, '2025-04-17', 0x34e8d0e7fa6c44d690103c738ae8ad06, 0x07d3ee1c7b4a4360922a64679de7f2e7),
(0xffa094e5fe384a1fbb5d5cd4db5366b3, 8, 7, '2025-09-24', 0x31a16d369ea0441980079aba874691f8, 0xa9dee7963d7c48d4bded17be8a48d75e);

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
(0x34e8d0e7fa6c44d690103c738ae8ad06, 'random', 'random@test.com', '$2b$12$uMl4SByz5Z.RwewEY/zzeurSHVUQwHba1U6D/Nex7qlY77dCHK8W2', 0, '2025-04-17'),
(0x78867977678d4de7a9d75576aca2bf93, 'Pierre', 'pierre@test.com', '$2b$12$MjpLdtRA1ah3WhGZqQXDk.RrZ/WSy6t3toY0.mEWfhn8a2pmW40gm', 1, '2025-03-06'),
(0xc511eb6142f54add8cec0e9216c47e3a, 'Pierre', 'pierre@gmail.com', '$2b$12$.bDAulOgrcKQLVSBJP8ZUOe7rNjWGt0dKyaQjgz1j3Nz0YJ32ENJm', 0, '2025-06-20'),
(0xea9df31b2b414fbf995fab179acea023, 'Mathilde', 'mathilde@gmail.com', '$2b$12$74CCfv2wKqwbBWzbXBwPAe1PoSwGy9wbqkh2uLYItHU81kts6MYp6', 0, '2025-06-20');

-- --------------------------------------------------------

--
-- Structure de la vue `fav_questions`
--
DROP TABLE IF EXISTS `fav_questions`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `fav_questions`  AS SELECT `questions`.`id` AS `id`, `questions`.`statement` AS `statement`, `questions`.`response` AS `response`, `questions`.`is_shared` AS `is_shared`, `questions`.`creation_date` AS `creation_date`, `questions`.`is_deleted` AS `is_deleted`, `questions`.`id_user` AS `id_user`, `questions`.`id_question_difficulty` AS `id_question_difficulty`, `questions`.`id_question_theme` AS `id_question_theme`, `question_favorites`.`next_response_date` AS `next_response_date`, `question_favorites`.`streak` AS `streak` FROM (`questions` join `question_favorites` on(`questions`.`id` = `question_favorites`.`id_question`)) ;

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
