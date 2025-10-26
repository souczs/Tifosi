-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:8889
-- Généré le : sam. 25 oct. 2025 à 19:32
-- Version du serveur : 8.0.40
-- Version de PHP : 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `tifosi`
--

-- --------------------------------------------------------

--
-- Structure de la table `a_achat`
--

DROP TABLE IF EXISTS `a_achat`;
CREATE TABLE `a_achat` (
  `id_client` int NOT NULL,
  `id_menu` int NOT NULL,
  `jour` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- --------------------------------------------------------

--
-- Structure de la table `a_commande`
--

DROP TABLE IF EXISTS `a_commande`;
CREATE TABLE `a_commande` (
  `id_client` int NOT NULL,
  `id_focaccia` int NOT NULL,
  `jour` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- --------------------------------------------------------

--
-- Structure de la table `a_composition`
--

DROP TABLE IF EXISTS `a_composition`;
CREATE TABLE `a_composition` (
  `id_focaccia` int NOT NULL,
  `id_ingredient` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Déchargement des données de la table `a_composition`
--

INSERT INTO `a_composition` (`id_focaccia`, `id_ingredient`) VALUES
(1, 1),
(1, 3),
(1, 5),
(1, 7),
(1, 9),
(1, 13),
(1, 16),
(1, 18),
(1, 20),
(1, 25),
(2, 1),
(2, 5),
(2, 7),
(2, 9),
(2, 11),
(2, 16),
(2, 18),
(2, 20),
(3, 1),
(3, 5),
(3, 7),
(3, 9),
(3, 18),
(3, 20),
(3, 22),
(4, 6),
(4, 7),
(4, 9),
(4, 10),
(4, 15),
(4, 18),
(4, 20),
(5, 5),
(5, 7),
(5, 9),
(5, 12),
(5, 16),
(5, 17),
(5, 18),
(5, 20),
(5, 25),
(6, 2),
(6, 4),
(6, 5),
(6, 9),
(6, 16),
(6, 18),
(6, 19),
(6, 20),
(6, 25),
(7, 4),
(7, 5),
(7, 9),
(7, 16),
(7, 18),
(7, 20),
(7, 21),
(7, 25),
(8, 1),
(8, 3),
(8, 6),
(8, 7),
(8, 8),
(8, 9),
(8, 13),
(8, 14),
(8, 16),
(8, 18),
(8, 20),
(8, 21);

-- --------------------------------------------------------

--
-- Structure de la table `a_contenu`
--

DROP TABLE IF EXISTS `a_contenu`;
CREATE TABLE `a_contenu` (
  `id_menu` int NOT NULL,
  `id_boisson` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- --------------------------------------------------------

--
-- Structure de la table `a_englobe`
--

DROP TABLE IF EXISTS `a_englobe`;
CREATE TABLE `a_englobe` (
  `id_menu` int NOT NULL,
  `id_focaccia` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- --------------------------------------------------------

--
-- Structure de la table `p_boisson`
--

DROP TABLE IF EXISTS `p_boisson`;
CREATE TABLE `p_boisson` (
  `id_boisson` int NOT NULL,
  `nom_boisson` varchar(45) COLLATE utf8mb4_bin NOT NULL,
  `id_marque` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Déchargement des données de la table `p_boisson`
--

INSERT INTO `p_boisson` (`id_boisson`, `nom_boisson`, `id_marque`) VALUES
(1, 'Coca-cola zero', 1),
(2, 'Coca-cola original', 1),
(3, 'Fanta citron', 1),
(4, 'Fanta orange', 1),
(5, 'Capri-sun', 1),
(6, 'Pepsi', 4),
(7, 'Pepsi Max Zero', 4),
(8, 'Lipton zero citron', 4),
(9, 'Lipton Peach', 4),
(10, 'Monster energy ultra gold', 3),
(11, 'Monster energy ultra blue', 3),
(12, 'Eau de source', 2);

-- --------------------------------------------------------

--
-- Structure de la table `p_client`
--

DROP TABLE IF EXISTS `p_client`;
CREATE TABLE `p_client` (
  `id_client` int NOT NULL,
  `nom_client` varchar(45) COLLATE utf8mb4_bin NOT NULL,
  `age` int NOT NULL,
  `cp_client` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- --------------------------------------------------------

--
-- Structure de la table `p_focaccia`
--

DROP TABLE IF EXISTS `p_focaccia`;
CREATE TABLE `p_focaccia` (
  `id_focaccia` int NOT NULL,
  `nom_focaccia` varchar(45) COLLATE utf8mb4_bin NOT NULL,
  `prix_focaccia` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Déchargement des données de la table `p_focaccia`
--

INSERT INTO `p_focaccia` (`id_focaccia`, `nom_focaccia`, `prix_focaccia`) VALUES
(1, 'Mozaccia', 9.8),
(2, 'Gorgonzollaccia', 10.8),
(3, 'Raclaccia', 8.9),
(4, 'Emmentalaccia', 9.8),
(5, 'Tradizione', 8.9),
(6, 'Hawaienne', 11.2),
(7, 'Américaine', 10.8),
(8, 'Paysanne', 12.8);

-- --------------------------------------------------------

--
-- Structure de la table `p_ingredient`
--

DROP TABLE IF EXISTS `p_ingredient`;
CREATE TABLE `p_ingredient` (
  `id_ingredient` int NOT NULL,
  `nom_ingredient` varchar(45) COLLATE utf8mb4_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Déchargement des données de la table `p_ingredient`
--

INSERT INTO `p_ingredient` (`id_ingredient`, `nom_ingredient`) VALUES
(1, 'Ail'),
(2, 'Ananas'),
(3, 'Artichaut'),
(4, 'Bacon'),
(5, 'Base Tomate'),
(6, 'Base crème'),
(7, 'Champignon'),
(8, 'Chevre'),
(9, 'Cresson'),
(10, 'Emmental'),
(11, 'Gorgonzola'),
(12, 'Jambon cuit'),
(13, 'Jambon fumé'),
(14, 'Oeuf'),
(15, 'Oignon'),
(16, 'Olive noire'),
(17, 'Olive verte'),
(18, 'Parmesan'),
(19, 'Piment'),
(20, 'Poivre'),
(21, 'Pomme de terre'),
(22, 'Raclette'),
(23, 'Salami'),
(24, 'Tomate cerise'),
(25, 'Mozarella');

-- --------------------------------------------------------

--
-- Structure de la table `p_marque`
--

DROP TABLE IF EXISTS `p_marque`;
CREATE TABLE `p_marque` (
  `id_marque` int NOT NULL,
  `nom_marque` varchar(45) COLLATE utf8mb4_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Déchargement des données de la table `p_marque`
--

INSERT INTO `p_marque` (`id_marque`, `nom_marque`) VALUES
(1, 'Coca-cola'),
(2, 'Cristalline'),
(3, 'Monster'),
(4, 'Pepsico');

-- --------------------------------------------------------

--
-- Structure de la table `p_menu`
--

DROP TABLE IF EXISTS `p_menu`;
CREATE TABLE `p_menu` (
  `id_menu` int NOT NULL,
  `nom_menu` varchar(45) COLLATE utf8mb4_bin NOT NULL,
  `prix_menu` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `a_achat`
--
ALTER TABLE `a_achat`
  ADD PRIMARY KEY (`id_client`,`id_menu`,`jour`),
  ADD KEY `id_menu` (`id_menu`),
  ADD KEY `id_client` (`id_client`) USING BTREE;

--
-- Index pour la table `a_commande`
--
ALTER TABLE `a_commande`
  ADD PRIMARY KEY (`id_client`,`id_focaccia`,`jour`),
  ADD KEY `id_focaccia` (`id_focaccia`),
  ADD KEY `id_client` (`id_client`);

--
-- Index pour la table `a_composition`
--
ALTER TABLE `a_composition`
  ADD PRIMARY KEY (`id_focaccia`,`id_ingredient`),
  ADD KEY `id_focaccia` (`id_focaccia`),
  ADD KEY `id_ingredient` (`id_ingredient`) USING BTREE;

--
-- Index pour la table `a_contenu`
--
ALTER TABLE `a_contenu`
  ADD PRIMARY KEY (`id_menu`,`id_boisson`),
  ADD KEY `id_menu` (`id_menu`),
  ADD KEY `id_boisson` (`id_boisson`) USING BTREE;

--
-- Index pour la table `a_englobe`
--
ALTER TABLE `a_englobe`
  ADD PRIMARY KEY (`id_menu`,`id_focaccia`),
  ADD KEY `id_menu` (`id_menu`),
  ADD KEY `id_focaccia` (`id_focaccia`) USING BTREE;

--
-- Index pour la table `p_boisson`
--
ALTER TABLE `p_boisson`
  ADD PRIMARY KEY (`id_boisson`),
  ADD KEY `fk_boisson_marque` (`id_marque`);

--
-- Index pour la table `p_client`
--
ALTER TABLE `p_client`
  ADD PRIMARY KEY (`id_client`);

--
-- Index pour la table `p_focaccia`
--
ALTER TABLE `p_focaccia`
  ADD PRIMARY KEY (`id_focaccia`);

--
-- Index pour la table `p_ingredient`
--
ALTER TABLE `p_ingredient`
  ADD PRIMARY KEY (`id_ingredient`);

--
-- Index pour la table `p_marque`
--
ALTER TABLE `p_marque`
  ADD PRIMARY KEY (`id_marque`);

--
-- Index pour la table `p_menu`
--
ALTER TABLE `p_menu`
  ADD PRIMARY KEY (`id_menu`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `p_boisson`
--
ALTER TABLE `p_boisson`
  MODIFY `id_boisson` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT pour la table `p_client`
--
ALTER TABLE `p_client`
  MODIFY `id_client` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `p_focaccia`
--
ALTER TABLE `p_focaccia`
  MODIFY `id_focaccia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `p_ingredient`
--
ALTER TABLE `p_ingredient`
  MODIFY `id_ingredient` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `p_marque`
--
ALTER TABLE `p_marque`
  MODIFY `id_marque` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `p_menu`
--
ALTER TABLE `p_menu`
  MODIFY `id_menu` int NOT NULL AUTO_INCREMENT;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `a_achat`
--
ALTER TABLE `a_achat`
  ADD CONSTRAINT `a_achat_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `p_client` (`id_client`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_achat_ibfk_2` FOREIGN KEY (`id_menu`) REFERENCES `p_menu` (`id_menu`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Contraintes pour la table `a_commande`
--
ALTER TABLE `a_commande`
  ADD CONSTRAINT `a_commande_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `p_client` (`id_client`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_commande_ibfk_2` FOREIGN KEY (`id_focaccia`) REFERENCES `p_focaccia` (`id_focaccia`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Contraintes pour la table `a_composition`
--
ALTER TABLE `a_composition`
  ADD CONSTRAINT `a_composition_ibfk_1` FOREIGN KEY (`id_focaccia`) REFERENCES `p_focaccia` (`id_focaccia`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_composition_ibfk_2` FOREIGN KEY (`id_ingredient`) REFERENCES `p_ingredient` (`id_ingredient`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Contraintes pour la table `a_contenu`
--
ALTER TABLE `a_contenu`
  ADD CONSTRAINT `a_contenu_ibfk_1` FOREIGN KEY (`id_menu`) REFERENCES `p_menu` (`id_menu`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_contenu_ibfk_2` FOREIGN KEY (`id_boisson`) REFERENCES `p_boisson` (`id_boisson`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Contraintes pour la table `a_englobe`
--
ALTER TABLE `a_englobe`
  ADD CONSTRAINT `a_englobe_ibfk_1` FOREIGN KEY (`id_menu`) REFERENCES `p_menu` (`id_menu`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_englobe_ibfk_2` FOREIGN KEY (`id_focaccia`) REFERENCES `p_focaccia` (`id_focaccia`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Contraintes pour la table `p_boisson`
--
ALTER TABLE `p_boisson`
  ADD CONSTRAINT `fk_boisson_marque` FOREIGN KEY (`id_marque`) REFERENCES `p_marque` (`id_marque`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
