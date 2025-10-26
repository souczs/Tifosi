## Projet Tifosi

### Prérequis
Assurez-vous que les éléments suivants sont installés et configurés :
- Environnement Serveur Local : XAMPP, WAMP, MAMP, ou un serveur MySQL équivalent.
- phpMyAdmin : Pour la gestion et l'importation de la base de données.

### Création de la Base de Données et de l'Utilisateur
Via phpMyAdmin :
- Ouvrez l'interface, allez dans l'onglet Bases de données, entrez tifosi et "utf8mb4_bin", et créez-la.
- Allez dans l'onglet Privilèges et ajoutez un nouvel utilisateur, avec pour nom d'utilisateur et mdp "tifosi".
- Accordez lui les privilèges globaux pour la base et validez.

### Importation de la Structure et des Données
Le fichier import.sql contient la structure complète de la base de données (CREATE TABLE et PRIMARY KEY/FOREIGN KEY).
- Sélectionnez la base de données tifosi.
- Cliquez sur l'onglet Importer.
- Sélectionnez le fichier import.sql (inclus dans ce dépôt).
- Cliquez sur Exécuter pour importer la structure.

Le fichier data.sql contient les données test de la base de données (INSERT INTO).
- Procédez de la même façon pour importer les données test.

Le fichier backup_tifosi permet le backup de la base de données.
