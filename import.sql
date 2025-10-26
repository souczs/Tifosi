
-- Création de la table principale CLIENT
CREATE TABLE `p_client` (
  `id_client` int NOT NULL,
  `nom_client` varchar(45) COLLATE utf8mb4_bin NOT NULL,
  `age` int NOT NULL,
  `cp_client` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de la table CLIENT
ALTER TABLE `p_client`
  ADD PRIMARY KEY (`id_client`);

-- Création de la table principale BOISSON
CREATE TABLE `p_boisson` (
  `id_boisson` int NOT NULL,
  `nom_boisson` varchar(45) COLLATE utf8mb4_bin NOT NULL,
  `id_marque` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de la table BOISSON
ALTER TABLE `p_boisson`
  ADD PRIMARY KEY (`id_boisson`),
  ADD KEY `fk_boisson_marque` (`id_marque`),
  ADD CONSTRAINT `p_boisson_ibfk_1` FOREIGN KEY (`id_marque`) REFERENCES `p_marque` (`id_marque`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

-- Création de la table principale FOCACCIA
CREATE TABLE `p_focaccia` (
  `id_focaccia` int NOT NULL,
  `nom_focaccia` varchar(45) COLLATE utf8mb4_bin NOT NULL,
  `prix_focaccia` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de la table FOCACCIA
ALTER TABLE `p_focaccia`
  ADD PRIMARY KEY (`id_focaccia`);

-- Création de la table principale INGREDIENT
CREATE TABLE `p_ingredient` (
  `id_ingredient` int NOT NULL,
  `nom_ingredient` varchar(45) COLLATE utf8mb4_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de la table INGREDIENT
ALTER TABLE `p_ingredient`
  ADD PRIMARY KEY (`id_ingredient`);

-- Création de la table principale MARQUE
CREATE TABLE `p_marque` (
  `id_marque` int NOT NULL,
  `nom_marque` varchar(45) COLLATE utf8mb4_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de la table MARQUE
ALTER TABLE `p_marque`
  ADD PRIMARY KEY (`id_marque`);

-- Création de la table principale MENU
CREATE TABLE `p_menu` (
  `id_menu` int NOT NULL,
  `nom_menu` varchar(45) COLLATE utf8mb4_bin NOT NULL,
  `prix_menu` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de la table MENU
ALTER TABLE `p_menu`
  ADD PRIMARY KEY (`id_menu`);

------------------------------------------------------------------------------------------------------------------------------

-- Création de l'association des tables CLIENT et MENU
CREATE TABLE `a_achat` (
  `id_client` int NOT NULL,
  `id_menu` int NOT NULL,
  `jour` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de l'association CLIENT-MENU
ALTER TABLE `a_achat`
  ADD PRIMARY KEY (`id_client`,`id_menu`,`jour`),
  ADD KEY `id_menu` (`id_menu`),
  ADD KEY `id_client` (`id_client`),
  ADD CONSTRAINT `a_achat_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `p_client` (`id_client`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_achat_ibfk_2` FOREIGN KEY (`id_menu`) REFERENCES `p_menu` (`id_menu`) ON DELETE RESTRICT ON UPDATE RESTRICT;

-- Création de l'association des tables CLIENT et FOCACCIA
CREATE TABLE `a_commande` (
  `id_client` int NOT NULL,
  `id_focaccia` int NOT NULL,
  `jour` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de l'association CLIENT-FOCACCIA
ALTER TABLE `a_commande`
  ADD PRIMARY KEY (`id_client`,`id_focaccia`,`jour`),
  ADD KEY `id_focaccia` (`id_focaccia`),
  ADD KEY `id_client` (`id_client`),
  ADD CONSTRAINT `a_commande_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `p_client` (`id_client`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_commande_ibfk_2` FOREIGN KEY (`id_focaccia`) REFERENCES `p_focaccia` (`id_focaccia`) ON DELETE RESTRICT ON UPDATE RESTRICT;

-- Création de l'association des tables FOCACCIA et INGREDIENT
CREATE TABLE `a_composition` (
  `id_focaccia` int NOT NULL,
  `id_ingredient` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de l'association FOCACCIA-INGREDIENT
ALTER TABLE `a_composition`
  ADD PRIMARY KEY (`id_focaccia`,`id_ingredient`),
  ADD KEY `id_focaccia` (`id_focaccia`),
  ADD KEY `id_ingredient` (`id_ingredient`),
  ADD CONSTRAINT `a_composition_ibfk_1` FOREIGN KEY (`id_focaccia`) REFERENCES `p_focaccia` (`id_focaccia`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_composition_ibfk_2` FOREIGN KEY (`id_ingredient`) REFERENCES `p_ingredient` (`id_ingredient`) ON DELETE RESTRICT ON UPDATE RESTRICT;

-- Création de l'association des tables MENU et BOISSON
CREATE TABLE `a_contenu` (
  `id_menu` int NOT NULL,
  `id_boisson` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de l'association MENU-BOISSON
ALTER TABLE `a_contenu`
  ADD PRIMARY KEY (`id_menu`,`id_boisson`),
  ADD KEY `id_menu` (`id_menu`),
  ADD KEY `id_boisson` (`id_boisson`),
  ADD CONSTRAINT `a_contenu_ibfk_1` FOREIGN KEY (`id_menu`) REFERENCES `p_menu` (`id_menu`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_contenu_ibfk_2` FOREIGN KEY (`id_boisson`) REFERENCES `p_boisson` (`id_boisson`) ON DELETE RESTRICT ON UPDATE RESTRICT;

-- Création de l'association des tables MENU et FOCACCIA
CREATE TABLE `a_englobe` (
  `id_menu` int NOT NULL,
  `id_focaccia` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Structure de l'association MENU-FOCACCIA
ALTER TABLE `a_englobe`
  ADD PRIMARY KEY (`id_menu`,`id_focaccia`),
  ADD KEY `id_menu` (`id_menu`),
  ADD KEY `id_focaccia` (`id_focaccia`),
  ADD CONSTRAINT `a_englobe_ibfk_1` FOREIGN KEY (`id_menu`) REFERENCES `p_menu` (`id_menu`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `a_englobe_ibfk_2` FOREIGN KEY (`id_focaccia`) REFERENCES `p_focaccia` (`id_focaccia`) ON DELETE RESTRICT ON UPDATE RESTRICT;