# 📘 Mes Notes --- Documentation Complète

## 📌 Présentation

**Mes Notes** est une application Flutter mobile permettant aux
utilisateurs de gérer leurs notes de manière simple et efficace.\
L'application propose l'inscription, la connexion, ainsi que la gestion
complète des notes (ajout, modification, suppression) avec stockage
local via **SQLite (sqflite)**.\
Elle suit une architecture **MVC** et applique le **Material Design** de
Google.

------------------------------------------------------------------------

# 🎯 Fonctionnalités

-   ✍️ Ajouter une note\
-   ✏️ Modifier une note\
-   🗑️ Supprimer une note\
-   💾 Sauvegarde locale avec SQLite\
-   👤 Authentification (Inscription + Connexion)\
-   📱 Interface Material Design\
-   📲 Plateforme cible : Android

------------------------------------------------------------------------

# 🏗️ Architecture du Projet

L'application utilise l'architecture **MVC** (Model -- View --
Controller).

### 📁 **Arborescence complète Flutter + fichiers personnalisés**

    MesNotes/
    │
    ├── android/                 # Fichiers spécifiques à Android
    │   ├── app/
    │   ├── gradle/
    │   └── build.gradle
    │
    ├── ios/                     # Fichiers spécifiques à iOS
    │   ├── Runner/
    │   └── Info.plist
    │
    ├── lib/
    │   ├── main.dart            # Point d'entrée de l'application
    │   │
    │   ├── modele/
    │   │     ├── note.dart          # Modèle Note
    │   │     └── utilisateur.dart   # Modèle Utilisateur
    │   │
    │   ├── screens/
    │   │     ├── login.dart          # Écran de connexion
    │   │     ├── register.dart       # Écran d'inscription
    │   │     └── notes_interface.dart# Écran principal des notes
    │   │
    │   └── services/
    │         └── database_manager.dart   # Gestion SQLite (CRUD)
    │
    ├── assets/                  # Images, fonts...
    │   └── (optionnel)
    │
    ├── test/                    # Tests unitaires Flutter
    │
    ├── pubspec.yaml             # Dépendances du projet
    ├── pubspec.lock
    ├── README.md
    └── .gitignore

------------------------------------------------------------------------

# 🗄️ Base de Données SQLite

### 📌 Base : `todolist.db`

## 🧑‍💼 Table : `utilisateurs`

  -----------------------------------------------------------------------
  Champ                   Type                  Description
  ----------------------- --------------------- -------------------------
  id                      INTEGER PRIMARY KEY   Identifiant utilisateur
                          AUTOINCREMENT         

  nom                     TEXT                  Nom de l'utilisateur

  password                TEXT                  Mot de passe
  -----------------------------------------------------------------------

## 📝 Table : `notes`

  -----------------------------------------------------------------------
  Champ                   Type                  Description
  ----------------------- --------------------- -------------------------
  id                      INTEGER PRIMARY KEY   Identifiant de la note
                          AUTOINCREMENT         

  nom                     TEXT                  Texte de la note
  -----------------------------------------------------------------------

------------------------------------------------------------------------

# 📦 Installation

## 1️⃣ Installer Flutter

Si Flutter n'est pas encore installé, voir la documentation officielle
:\
https://docs.flutter.dev/get-started/install

Vérifier l'installation :

``` bash
flutter doctor
```

------------------------------------------------------------------------

## 2️⃣ Cloner le projet

``` bash
git clone <lien_du_projet>
cd MesNotes
```

------------------------------------------------------------------------

## 3️⃣ Installer les dépendances

``` bash
flutter pub get
```

------------------------------------------------------------------------

## 4️⃣ Exécuter l'application

``` bash
flutter run
```

------------------------------------------------------------------------

# 🧪 Utilisation

## 🔐 1. Inscription

-   Ouvrir l'application\
-   Renseigner un nom et un mot de passe\
-   Valider pour créer un compte

## 🔑 2. Connexion

-   Entrer le nom et le mot de passe créés\
-   Appuyer sur **Se connecter**

## 📝 3. Gestion des notes

### ➕ Ajouter une note

-   Appuyer sur le bouton **+**
-   Saisir le texte
-   Enregistrer

### ✏️ Modifier une note

-   Appuyer sur une note existante
-   Modifier et sauvegarder

### 🗑️ Supprimer une note

-   Appuyer sur l'icône poubelle
-   Confirmer

------------------------------------------------------------------------

# 🧰 Technologies utilisées

-   Flutter\
-   Dart\
-   SQLite + sqflite\
-   Material Design

------------------------------------------------------------------------

# 🚀 Améliorations futures

-   Mode sombre\
-   Gestion avancée des utilisateurs\
-   Catégories de notes\
-   Sauvegarde cloud Firebase\
-   Recherche dans les notes

------------------------------------------------------------------------

# 👤 Auteur

Projet réalisé par **Franck kapula**.

------------------------------------------------------------------------

# 📄 Licence

Ce projet peut être utilisé à des fins éducatives et personnelles.





⸻

📦 GUIDE D’INSTALLATION — Mes Notes

1️⃣ Installer Flutter

Si Flutter n’est pas encore installé :

➡️ Télécharger Flutter :
https://docs.flutter.dev/get-started/install

Ensuite vérifiez l’installation avec :

flutter doctor

Si toutes les lignes sont en vert, tout est OK.
Sinon, suivez les instructions affichées par Flutter.

⸻

2️⃣ Télécharger le projet

Si vous utilisez Git :

git clone <lien_du_projet>
cd MesNotes

Sinon, décompressez simplement le dossier du projet sur votre machine.

⸻

3️⃣ Installer les dépendances

Depuis la racine du projet :

flutter pub get

Cela installe toutes les librairies nécessaires, notamment sqflite et path_provider.

⸻

4️⃣ Lancer l’application

Connectez un smartphone ou utilisez un émulateur Android.

Puis lancez :

flutter run

Flutter compile et exécute l’application sur l’appareil.

⸻

5️⃣ Compilation d’une APK (optionnel)

Pour générer une APK installable :

flutter build apk --release

Vous trouverez le fichier ici :

build/app/outputs/flutter-apk/app-release.apk


⸻

📱 GUIDE D’UTILISATION — Mes Notes

🔐 1. Inscription

Lorsque vous ouvrez l’application :
	1.	Appuyez sur Créer un compte
	2.	Saisissez :
	•	un nom d’utilisateur
	•	un mot de passe
	3.	Validez pour enregistrer votre compte localement

Votre compte est maintenant créé dans la base SQLite.

⸻

🔑 2. Connexion

Depuis l’écran de connexion :
	1.	Entrez votre nom d’utilisateur
	2.	Entrez votre mot de passe
	3.	Appuyez sur Se connecter

Vous serez redirigé vers l’interface des notes.

⸻

📝 3. Ajouter une note

Dans l’écran principal :
	1.	Saisisez le nom de la  note et appuyez sur le bouton +


La note apparaît immédiatement dans la liste.

⸻

✏️ 4. Modifier une note
	1.	Appuyez sur l'icone  modfier de la note
	2.	Changez le texte dans le champ
	3.	Appuyez sur Mettre à jour

La note est mise à jour dans la base SQLite.

⸻

🗑️ 5. Supprimer une note
	1.	Appuyez sur l’icône poubelle associée à la note
	2.	Confirmez la suppression

La note est définitivement retirée de la base.

⸻


🎨 Interface utilisateur

L’application respecte les principes du Material Design, notamment :
	•	champs de texte Material
	•	icônes claires et intuitives
	•	interface simple et épurée

Elle est conçue pour être :
	•	rapide
	•	facile à utiliser
	•	lisible




