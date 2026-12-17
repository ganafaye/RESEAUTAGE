# RESEAUTAGE - Guide de reprise du projet

Ce document rassemble les informations nécessaires pour reprendre, maintenir ou faire évoluer le projet RESEAUTAGE.

## 1. Présentation

RESEAUTAGE est une application Flutter offline-first de réseautage professionnel.

Elle permet de gérer :

- Un profil professionnel.
- Les contacts.
- Les rencontres.
- Les événements de l’agenda.
- Les suivis.
- Les notifications locales.
- La recherche globale.
- Le scanner QR.
- La carte numérique professionnelle.

## 2. Configuration du projet

```text
Nom : reseautage
Version : 1.0.0+1
SDK Dart : >=3.4.0 <4.0.0
Flutter recommandé : 3.22 ou supérieur
Application Android : faye.gana.reseautage
```

## 3. Technologies principales

- Flutter
- Dart
- Riverpod
- GoRouter
- Drift / SQLite
- SharedPreferences
- Table Calendar
- Flutter Local Notifications
- Mobile Scanner
- QR Flutter
- Share Plus
- Screenshot
- Gal
- Image Picker
- URL Launcher
- Google Fonts
- flutter_launcher_icons

## 4. Structure principale

```text
lib/
├── app.dart
├── main.dart
├── donnees/
│   ├── base_donnees.dart
│   ├── base_donnees_provider.dart
│   ├── depots/
│   └── tables/
├── fonctionnalites/
│   ├── accueil/
│   ├── agenda/
│   ├── contacts/
│   ├── demarrage/
│   ├── notifications/
│   ├── profil/
│   ├── rencontres/
│   ├── recherche/
│   ├── scanner/
│   └── suivis/
├── noyau/
│   ├── composants/
│   ├── navigation/
│   ├── services/
│   └── theme/
└── services/
```

## 5. Installation

```bash
flutter pub get
flutter run
```

Pour Android :

```bash
flutter run -d android
```

Pour générer les icônes :

```bash
dart run flutter_launcher_icons
```

## 6. Base de données

La base locale utilise Drift.

Fichier principal :

```text
lib/donnees/base_donnees.dart
```

Nom SQLite :

```text
reseautage
```

Version du schéma :

```text
1
```

Tables principales :

- Profils
- Ressources
- Contacts
- CartesVisite
- Rencontres
- Evenements
- Rappels
- Suivis
- Categories

Toute modification du schéma nécessite :

1. Modifier la table correspondante.
2. Augmenter `schemaVersion`.
3. Ajouter une stratégie de migration.
4. Relancer `dart run build_runner build --delete-conflicting-outputs`.
5. Tester la mise à niveau d’une ancienne base.

## 7. Navigation

Le routeur principal est :

```text
lib/noyau/navigation/routeur_app.dart
```

Navigation utilisée :

- GoRouter pour les routes.
- ShellRoute pour la barre de navigation principale.
- Riverpod pour les données réactives.

Écrans principaux hors shell :

- Splash
- Bienvenue
- Onboarding
- Connexion locale
- Inscription/configuration locale
- Carte QR

Écrans principaux dans le shell :

- Accueil
- Réseau
- Scanner
- Agenda
- Profil

## 8. Profils et données locales

Le profil est créé automatiquement au premier lancement si aucun profil n’existe.

Fichiers principaux :

```text
lib/donnees/depots/depot_profil.dart
lib/fonctionnalites/profil/controleurs/controleur_profil.dart
lib/fonctionnalites/profil/ecrans/ecran_profil.dart
```

Informations du profil :

- Nom complet
- Titre
- Organisation
- Email
- Téléphone
- Localisation
- Bio
- Photo locale
- Ressources professionnelles

## 9. Contacts

Fichiers principaux :

```text
lib/donnees/depots/depot_contact.dart
lib/fonctionnalites/contacts/controleurs/controleur_contacts.dart
```

Fonctions importantes :

- Ajout
- Modification
- Suppression avec données liées
- Recherche de doublons
- Favoris
- Origine du contact

Origines importantes :

- manuel
- qr
- scanner

## 10. Rencontres

Une rencontre peut être liée à :

- Un contact avec `contactId`.
- Un événement avec `evenementId`.

Lors de la suppression d’un événement :

1. Les rencontres sont dissociées.
2. Les rencontres restent enregistrées.
3. Le lieu reste conservé.

Ne pas supprimer les rencontres lors de la suppression d’un événement.

## 11. Agenda

Fichiers principaux :

```text
lib/fonctionnalites/agenda/ecrans/ecran_agenda.dart
lib/fonctionnalites/agenda/controleurs/controleur_agenda.dart
lib/donnees/depots/depot_evenement.dart
```

Fonctionnalités actuelles :

- Mois
- Semaine
- Jour
- Historique
- Filtres par catégorie
- Filtres temporels
- Rappels automatiques
- Rencontres liées

## 12. Suivis

Fichiers principaux :

```text
lib/donnees/depots/depot_suivi.dart
lib/fonctionnalites/suivis/controleurs/controleur_suivis.dart
lib/fonctionnalites/suivis/ecrans/ecran_suivis.dart
```

Statuts actuels :

- en_attente
- fait

Lors des changements :

- Ajouter une échéance future programme une notification.
- Modifier une échéance annule puis reprogramme.
- Marquer fait annule la notification.
- Remettre en attente reprogramme si l’échéance est future.
- Supprimer annule puis supprime.

## 13. Notifications

Fichier principal :

```text
lib/services/service_notifications.dart
```

Configuration :

```text
Timezone : Africa/Dakar avec fallback UTC
Canal Android : reseautage_rappels
Nom : Rappels RESEAUTAGE
```

Permissions Android :

- POST_NOTIFICATIONS
- SCHEDULE_EXACT_ALARM
- USE_EXACT_ALARM
- RECEIVE_BOOT_COMPLETED

Android utilise aussi :

- Récepteur des notifications planifiées.
- Récepteur au démarrage.

## 14. Scanner QR

Fichiers principaux :

```text
lib/fonctionnalites/scanner/controleurs/controleur_scanner.dart
lib/fonctionnalites/scanner/ecrans/ecran_scanner.dart
lib/fonctionnalites/profil/ecrans/ecran_profil_qr.dart
```

Formats acceptés :

1. Ancien JSON RESEAUTAGE.
2. vCard universelle.

Format vCard principal :

- BEGIN:VCARD
- VERSION:3.0
- FN
- N
- TITLE
- ORG
- EMAIL
- TEL
- ADR
- NOTE
- URL LinkedIn
- URL GitHub
- URL Portfolio
- END:VCARD

## 15. Carte QR

Les informations suivantes sont générées dans la vCard :

- Nom complet
- Titre
- Organisation
- Localisation
- Bio
- Email
- Téléphone
- LinkedIn
- GitHub
- Portfolio

La carte peut être :

- Partagée en image.
- Téléchargée dans la galerie.
- Présentée à un autre appareil.

## 16. Icônes de l’application

Fichier source :

```text
assets/images/reseautage_app_icon.png
```

Configuration dans :

```text
pubspec.yaml
```

Commande de régénération :

```bash
dart run flutter_launcher_icons
```

Régénérer après :

- Modification du logo.
- Changement des couleurs.
- Changement des variantes Android.

## 17. Signature Android

Keystore :

```text
android/app/reseautage-release.jks
```

Configuration :

```text
android/key.properties
```

Alias :

```text
reseautage
```

Fichiers sensibles :

- Ne jamais versionner le keystore.
- Ne jamais versionner `key.properties`.
- Conserver une sauvegarde du keystore hors du projet.
- Conserver les mots de passe dans un gestionnaire de mots de passe.
- Conserver la copie du certificat ou empreinte publique.

Vérification de l’APK :

```bash
D:\SDK\build-tools\36.1.0\apksigner.bat verify --verbose --print-certs build\app\outputs\flutter-apk\app-release.apk
```

## 18. APK final

APK généré :

```text
build/app/outputs/flutter-apk/app-release.apk
```

Copie de distribution :

```text
dist/RESEAUTAGE-v1.0.0.apk
```

Empreinte SHA-256 du premier APK release :

```text
DBF0414DB75C260BEF1DDC2DE4D8382F6CA6BE44F0E401E9AF6EDCF367365194
```

Cette empreinte doit être recalculée pour chaque nouvelle version.

## 19. Commandes de build

### Tests

```bash
flutter analyze
flutter test
```

### APK release

```bash
flutter build apk --release
```

### APK universel partagé

```bash
flutter build apk --release
```

### App Bundle Play Store

```bash
flutter build appbundle --release
```

## 20. Tests rapides avant livraison

Avant chaque APK :

- Tester l’accueil sur petit et grand écran.
- Vérifier la barre de navigation.
- Tester création/modification/suppression des contacts.
- Tester création/modification/suppression des rencontres.
- Tester création/modification/suppression des événements.
- Tester les liens vers les rencontres.
- Tester les suivis et leurs notifications.
- Tester marquer fait/remettre en attente.
- Tester la recherche globale.
- Tester le profil et l’avatar.
- Tester le QR vCard.
- Tester le scan QR.
- Tester partage et téléchargement QR.
- Tester les permissions Android.
- Vérifier les icônes.
- Vérifier l’absence d’overflow.
- Vérifier l’APK sur un vrai téléphone.

## 21. V2 : Améliorations prévues

### Widgets téléphone

- Widget Android prochain événement.
- Widget Android suivis en retard.
- Widget Android nombre de contacts.
- Widget iOS WidgetKit.
- Boutons rapides depuis les widgets.
- Synchronisation après modification des données.

À implémenter avec :

- home_widget pour Android.
- App Groups pour iOS.
- WidgetKit pour iOS.
- Des liens profonds vers l’application.

### Sécurité locale

- PIN local facultatif.
- Biométrie.
- Verrouillage après inactivité.
- Chiffrement des données sensibles.

### Synchronisation

- Compte distant optionnel.
- Sauvegarde cloud.
- Synchronisation multi-appareils.
- Gestion des conflits.
- Export/import JSON ou CSV.

### Agenda

- Timeline horaire complète.
- Détection des chevauchements.
- Glisser-déplacer.
- Événements récurrents.
- Calendrier natif.
- Invitations.
- Catégories personnalisées.

### QR

- Mode public avec backend.
- QR temporaire.
- Liens publics.
- OCR de cartes de visite.
- QR avec confidentialité.

### Interface

- Mode sombre.
- Personnalisation du thème.
- Support tablette.
- Accessibilité.
- Taille de texte adaptable.
- Grands écrans.

### Performance

- Démarrage plus rapide.
- Synchronisation notifications en arrière-plan.
- Pagination des listes.
- Cache des données d’accueil.
- Optimisation des requêtes Drift.

## 22. Éléments à ne pas perdre

- La clé `reseautage-release.jks`.
- Les mots de passe du keystore.
- Le logo original `reseautage_app_icon.png`.
- Les fichiers de signature Android.
- Les paramètres du bundle iOS.
- Les fichiers de configuration iOS.
- Les versions des dépendances dans `pubspec.lock`.
- La base Drift générée `base_donnees.g.dart`.

## 23. Génération après modification

Après modification des tables Drift :

```bash
dart run build_runner build --delete-conflicting-outputs
```

Après modification des icônes :

```bash
dart run flutter_launcher_icons
flutter clean
flutter pub get
```

Après modification des notifications :

```bash
flutter clean
flutter pub get
flutter run
```

## 24. Etat Git conseillé

Avant une prochaine version :

```bash
git status
git diff --stat
flutter analyze
flutter test
flutter build apk --release
```

Ne pas commit les fichiers suivants :

- android/key.properties
- android/app/*.jks
- android/app/*.keystore
- android/local.properties
- build/
- .dart_tool/
