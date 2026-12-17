# RESEAUTAGE

RESEAUTAGE est une application mobile professionnelle **offline-first** destinée à organiser les rencontres, développer un réseau professionnel et rappeler les actions importantes.

L’application fonctionne principalement avec une base locale SQLite grâce à Drift. Les données restent sur l’appareil et ne nécessitent aucun serveur pour les fonctionnalités principales.

## Fonctionnalités principales

### Profil professionnel

- Création et modification du profil personnel.
- Nom, titre, organisation, email, téléphone, localisation et bio.
- Photo de profil avec choix depuis la galerie.
- Compétences professionnelles.
- LinkedIn, GitHub, portfolio et autres liens.
- Gestion des ressources professionnelles : CV, portfolio, projets et certifications.
- Carte numérique professionnelle avec QR Code.
- Export et partage de la carte en image.

### Contacts

- Ajout manuel des contacts.
- Modification et suppression.
- Recherche textuelle.
- Contacts favoris.
- Détection des doublons par email ou téléphone.
- Organisation des contacts récents.
- Contacts à recontacter.
- Conservation des rencontres et suivis associés.

### Rencontres

- Enregistrement d’une rencontre avec un contact.
- Date, lieu, contexte, sujets, notes, opportunités et prochaine action.
- Liaison facultative avec un événement de l’agenda.
- Modification des rencontres existantes.
- Visualisation des suivis associés à chaque contact.
- Historique des rencontres.

### Agenda

- Calendrier mensuel.
- Vue mois, semaine et jour.
- Sélection directe du mois et de l’année.
- Filtres Professionnel, Académique et Personnel.
- Périodes Tous, À venir et Passés.
- Historique des événements passés.
- Création, modification, consultation et suppression.
- Événements sur plusieurs jours.
- Indicateurs colorés selon la catégorie.
- Timeline des événements du jour.
- Liaison des rencontres à un événement.

### Suivis

- Création d’une action de suivi liée à un contact.
- Date et heure d’échéance.
- Statuts En attente et Terminé.
- Remise en attente.
- Filtrage des suivis en retard, à venir ou terminés.
- Suppression automatique de la notification lors de la suppression ou completion du suivi.
- Synchronisation des notifications au démarrage.

### Notifications

- Notifications locales Android et iOS.
- Rappels d’événements progressifs.
- Notifications pour les échéances de suivis.
- Canal Android dédié.
- Support des alarmes exactes Android.
- Fallback vers les alarmes inexactes si la permission exacte n’est pas disponible.
- Test des notifications depuis les paramètres.
- Icône professionnelle RESEAUTAGE.

### Recherche

- Recherche globale dans les contacts.
- Recherche dans les rencontres.
- Recherche dans les suivis.
- Recherche dans les événements.
- Filtres par type de résultat.
- Navigation directe vers les éléments trouvés.

### Scanner professionnel

- Scanner QR avec la caméra.
- Support des anciennes cartes JSON RESEAUTAGE.
- Support des cartes vCard universelles.
- Lecture du nom, titre, organisation, localisation, email et téléphone.
- LinkedIn, GitHub et portfolio.
- Validation avant création du contact.
- Import dans la base locale.
- Détection des doublons.

### Accueil

- Résumé du réseau.
- Événements à venir.
- Mini-applications rapides.
- Journal des activités récentes.
- Compteurs des rencontres de la semaine.
- Compteurs des suivis en attente.
- Boutons vers Profil, Scanner, Rencontres, Suivis et Agenda.

## Architecture technique

### Technologies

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

### Organisation du projet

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

## Version 1 — État actuel

### Fonctionnel

- Application entièrement utilisable hors ligne.
- Base locale Drift opérationnelle.
- Démarrage, onboarding et configuration du profil.
- CRUD des contacts, rencontres, événements et suivis.
- Agenda mensuel, hebdomadaire et journalier.
- Historique des événements passés.
- Recherche transversale.
- Notifications locales.
- QR universel vCard.
- Scanner QR avec création de contact.
- Partage et téléchargement de la carte professionnelle.
- Icônes Android, iOS et Web personnalisées.
- Interface avec la palette RESEAUTAGE.

### Mode compte

La V1 fonctionne sans compte distant ni mot de passe.

Le profil est local à l’appareil. Les écrans de configuration remplacent les anciens écrans fictifs de connexion afin de respecter réellement le fonctionnement offline-first.

## Installation

### Prérequis

- Flutter 3.22 ou supérieur recommandé.
- SDK Dart compatible avec le projet.
- Android Studio ou Android SDK pour Android.
- Xcode pour iOS.

### Installation des dépendances

```bash
flutter pub get
```

### Génération des icônes

```bash
dart run flutter_launcher_icons
```

### Android

```bash
flutter run -d android
```

### iOS

```bash
flutter run -d ios
```

### Web

```bash
flutter run -d chrome
```

### Windows

```bash
flutter run -d windows
```

## Build Android

```bash
flutter build apk --debug
flutter build apk --release
flutter build appbundle
```

## Tests

```bash
flutter test
flutter analyze
```

## Configuration des notifications

Android exige :

- Permission de notification.
- Permission d’alarme exacte pour les rappels précis.
- Canal `reseautage_rappels`.
- Récepteur de démarrage pour reconstruire certaines notifications.

Si les rappels semblent absents :

1. Ouvrir les paramètres de l’application.
2. Autoriser les notifications.
3. Autoriser les alarmes exactes.
4. Désactiver toute économie d’énergie agressive pour RESEAUTAGE.
5. Reprogrammer un événement ou un suivi.

## Plateformes prises en charge

| Plateforme | État |
|---|---|
| Android | Pris en charge |
| iOS | Configuration disponible |
| Web | Pris en charge |
| Windows | Pris en charge |

## V2 — Améliorations futures

### Produit

- Widgets Android sur l’écran d’accueil.
- Widgets iOS via WidgetKit.
- Widget prochain événement.
- Widget suivis en retard.
- Widget nombre de contacts.
- Boutons rapides depuis les widgets.
- Synchronisation automatique des widgets.

### Sécurité locale

- PIN local facultatif.
- Verrouillage automatique après inactivité.
- Chiffrement des données sensibles.
- Sauvegarde chiffrée locale.
- Export sécurisé des données.

### Sauvegarde et synchronisation

- Sauvegarde cloud optionnelle.
- Synchronisation multi-appareils.
- Gestion des conflits.
- Historique des modifications.
- Import/export JSON ou CSV.
- Sauvegarde Google Drive ou iCloud.

### Authentification distante

- Compte utilisateur optionnel.
- Synchronisation cloud.
- Réinitialisation de mot de passe.
- Vérification de l’adresse email.
- Gestion de plusieurs appareils.

### Agenda

- Vue semaine plus détaillée.
- Timeline horaire complète.
- Détection des chevauchements.
- Déplacement par glisser-déposer.
- Événements récurrents.
- Calendrier natif Android/iOS.
- Invitations à des contacts.
- Catégories personnalisées.

### QR et réseau

- QR public avec backend optionnel.
- Statistiques de présentation du QR.
- QR temporaire avec expiration.
- Lien direct vers les réseaux sociaux.
- Import automatique depuis une image.
- OCR amélioré des cartes de visite.
- Modes confidentiels du QR.

### Contacts

- Fusion des doublons.
- Import depuis les contacts téléphoniques.
- Export VCARD.
- Tags personnalisés.
- Historique complet des interactions.
- Score de relation.
- Suggestions de recontact.

### Notifications

- Rappels personnalisables.
- Rappels avant une échéance de suivi.
- Notifications quotidiennes résumées.
- Préférences par type de rappel.
- Snooze ou report depuis la notification.
- Action rapide « Marquer fait ».

### Recherche

- Recherche avec filtres avancés.
- Recherche vocale.
- Recherche par catégorie.
- Recherche par période.
- Résultats classés par pertinence.

### Interface

- Mode sombre.
- Personnalisation des couleurs.
- Taille de texte adaptée.
- Animations plus riches.
- Accessibilité améliorée.
- Support tablette et grand écran.

### Performance

- Réduction encore plus importante du démarrage.
- Chargement différé des providers lourds.
- Mise en cache des données de l’accueil.
- Pagination des grandes listes.
- Optimisation des requêtes Drift.
- Synchronisation de notifications en arrière-plan.

## Structure des données

Les principales entités locales sont :

- Profils
- Ressources
- Contacts
- Cartes de visite
- Rencontres
- Événements
- Rappels
- Suivis
- Catégories

La base porte le nom `reseautage` et utilise la migration Drift en version 1.

## Licence

Le projet RESEAUTAGE est une application personnelle en développement.
