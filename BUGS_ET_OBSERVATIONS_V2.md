# RESEAUTAGE - Bugs et observations pour la prochaine APK

Ce document centralise les problèmes observés, les corrections à planifier et les améliorations futures avant la prochaine version.

## Priorités

- P0 : bloque l’utilisation ou peut provoquer une perte de données.
- P1 : bug visible important.
- P2 : amélioration fonctionnelle ou UX.
- P3 : amélioration future.

## État global de la V1

- Application offline-first fonctionnelle.
- L’écran de démarrage et la navigation principale sont disponibles.
- Les données sont enregistrées dans Drift/SQLite.
- Les notifications locales sont disponibles.
- L’APK actuelle a été générée avec une signature release.

## Bugs confirmés

### P1 - Actions bloquées uniquement après installation APK

Statut : À investiguer.

Symptômes :

- Une création peut rester sur le bouton avec un indicateur de chargement.
- Une modification ou suppression peut ne donner aucune réponse.
- Le comportement est différent entre `flutter run` et l’APK release.
- La même application semble fonctionner correctement pendant les tests en debug.

Actions à vérifier :

- Ajouter des logs dans les méthodes CRUD.
- Vérifier les exceptions Drift en release.
- Vérifier les permissions notifications Android.
- Vérifier les alarmes exactes Android.
- Vérifier les opérations post-insertion liées aux notifications.
- Vérifier les opérations post-mise-à-jour liées aux notifications.
- Vérifier les opérations post-suppression liées aux notifications.
- Reproduire une création sans notifications activées.
- Reproduire une création avec notifications activées.
- Reproduire une modification sans notifications activées.
- Reproduire une modification avec notifications activées.
- Reproduire une suppression.
- Tester sur plusieurs modèles Android.

Écrans concernés :

- Création d’événement.
- Modification d’événement.
- Suppression d’événement.
- Création de rencontre.
- Modification de rencontre.
- Suppression de rencontre.
- Ajout de contact.
- Modification de contact.
- Suppression de contact.
- Ajout de suivi.
- Modification de suivi.
- Suppression de suivi.

Cause à exclure ou confirmer :

- Exception de synchronisation des notifications.
- Permission exacte d’alarme refusée.
- Permission de notification refusée.
- Blocage du thread principal.
- Timeout de plugin natif.
- État `_chargement` jamais remis à false.
- Absence de `try/catch/finally`.
- Exception SQLite/Drift non visible en release.
- Mauvaise fermeture de contexte après la navigation.
- Double insertion ou double suppression.

Critère de validation :

- Après chaque action, l’utilisateur reçoit immédiatement une confirmation.
- En cas d’échec, l’utilisateur reçoit un message d’erreur compréhensible.
- Le bouton recharge revient à son état normal.
- Les données locales sont enregistrées indépendamment des notifications.
- L’application ne reste jamais bloquée sur le spinner.

### P1 - Synchronisation des notifications potentiellement bloquante

Statut : À corriger.

Les actions sont parfois exécutées avec une synchronisation immédiate des notifications.

Comportement attendu :

1. Enregistrer ou supprimer les données Drift.
2. Fermer l’écran ou naviguer.
3. Afficher une confirmation locale.
4. Planifier ou annuler les notifications en arrière-plan.
5. Ne jamais bloquer une action CRUD sur les notifications.

À vérifier :

- `main.dart`.
- `ecran_splash.dart`.
- `service_notifications.dart`.
- `controleur_agenda.dart`.
- `controleur_suivis.dart`.

### P1 - Absence de logs visuels lors des exceptions

Statut : À corriger.

Plusieurs écrans utilisent `_chargement = true` sans gérer toutes les exceptions.

Règle attendue :

- Chaque opération async doit utiliser `try/catch/finally`.
- `_chargement` doit être remis à false dans `finally`.
- Les exceptions Drift doivent afficher une erreur.
- Les erreurs de notification ne doivent pas être présentées comme des erreurs de données.

### P1 - Suppression dépendante des notifications

Statut : À corriger.

Certaines suppressions utilisent d’abord l’annulation des notifications avant la suppression locale.

Ordre attendu :

1. Supprimer ou dissocier les données locales.
2. Naviguer ou afficher une confirmation.
3. Annuler les notifications séparément.

Écrans à vérifier :

- Suppression d’événement.
- Suppression de suivi.
- Suppression de contact avec données liées.
- Suppression de rencontre.

## Bugs potentiels

### P1 - Réponse des boutons sur APK

- Vérifier que chaque bouton désactivé reste récupérable.
- Vérifier que chaque `onPressed` possède un cas d’exception.
- Vérifier que chaque navigation possède `mounted`.

### P1 - Création d’événement

- Vérifier l’enregistrement dans Drift avant la synchronisation des rappels.
- Vérifier les rappels si la date est passée.
- Vérifier les événements sans rappel.
- Vérifier les événements multi-jours.
- Vérifier les modifications de catégorie.

### P1 - Modification d’événement

- Vérifier la mise à jour de l’événement sans reprogrammation bloquante.
- Vérifier l’annulation des anciens rappels.
- Vérifier la suppression ou recréation des nouveaux rappels.
- Vérifier l’ouverture du détail après modification.

### P1 - Suppression d’événement

- Vérifier que les rencontres restent conservées.
- Vérifier que `evenementId` est remis à null.
- Vérifier que les rappels sont annulés sans bloquer la suppression locale.

### P1 - Ajout de contact

- Vérifier l’insertion complète avec les champs optionnels.
- Vérifier la création optionnelle d’une rencontre.
- Vérifier l’absence de blocage si aucune rencontre n’est renseignée.
- Vérifier les doublons.

### P1 - Modification de contact

- Vérifier que toutes les valeurs sont sauvegardées.
- Vérifier que les champs nuls ou optionnels restent correctement représentés.
- Vérifier la navigation vers la fiche après modification.

### P1 - Suppression de contact

- Vérifier la transaction avec rencontres et suivis.
- Vérifier que les données sont supprimées complètement.
- Vérifier qu’une exception partielle ne laisse pas une suppression bloquée.

### P1 - Création de rencontre

- Vérifier la sélection du contact.
- Vérifier la sélection ou absence d’événement.
- Vérifier le lieu manuel.
- Vérifier le lieu provenant de l’événement.
- Vérifier l’enregistrement sans événement.

### P1 - Modification de rencontre

- Vérifier le remplacement de l’événement.
- Vérifier la dissociation de l’événement.
- Vérifier la mise à jour du lieu.
- Vérifier la mise à jour de la date.

### P1 - Création de suivi

- Vérifier l’insertion du suivi.
- Vérifier l’échéance vide.
- Vérifier l’échéance future.
- Vérifier l’échéance passée.
- Vérifier la notification en dehors de la base.

### P1 - Modification de suivi

- Vérifier l’annulation de l’ancienne notification.
- Vérifier la nouvelle notification.
- Vérifier la suppression de l’échéance.
- Vérifier le passage en fait puis en attente.

### P1 - Suppression de suivi

- Vérifier la suppression locale immédiate.
- Vérifier l’annulation de la notification ensuite.
- Vérifier le retour à la liste.

## Observations déjà corrigées

### Débordement horizontal de l’accueil

Statut : Corrigé.

Les textes flexibles ont été ajoutés dans les cartes en deux colonnes.

### Icône Flutter par défaut

Statut : Corrigé.

Les icônes Android, iOS et Web ont été remplacées par l’icône RESEAUTAGE.

### Icône des notifications

Statut : Corrigé.

Le service utilise maintenant l’icône drawable RESEAUTAGE.

### QR JSON affiché par les scanners externes

Statut : Corrigé.

La carte principale utilise maintenant une vCard universelle.

Le scanner interne conserve la compatibilité JSON.

### Champs d’inscription trop petits

Statut : Corrigé.

Les champs ont été agrandis pour occuper toute la largeur disponible.

### Authentification fictive hors ligne

Statut : Corrigé.

La connexion est devenue un accès local sans mot de passe.

### Stockage insuffisant de l’émulateur

Statut : Corrigé.

L’émulateur a été effacé et dispose maintenant de suffisamment d’espace.

## Observations futures

### P2 - Démarrage

- Réduire le splash.
- Déplacer les notifications hors du chemin bloquant.
- Déplacer la synchronisation des suivis en arrière-plan.
- Mesurer le temps réel de démarrage.

### P2 - Widget téléphone

- Widget Android.
- Widget iOS.
- Prochain événement.
- Suivis en retard.
- Nombre de contacts.
- Boutons rapides.

### P2 - Agenda

- Afficher une timeline horaire complète.
- Détecter les chevauchements.
- Permettre les événements récurrents.
- Ajouter des filtres supplémentaires.

### P2 - Contacts

- Fusion des doublons.
- Import depuis les contacts Android.
- Export vCard.
- Tags personnalisés.
- Historique complet des interactions.

### P2 - QR

- QR public avec backend.
- QR temporaire.
- QR confidentiel.
- OCR amélioré.
- Statistiques de présentation du QR.

### P2 - Notifications

- Snooze depuis la notification.
- Action rapide « Marquer fait ».
- Résumé quotidien.
- Personnalisation des rappels.
- Préférences par type de suivi.

### P2 - Interface

- Mode sombre.
- Support tablette.
- Support grand écran.
- Accessibilité vocale.
- Personnalisation des couleurs.

### P3 - Synchronisation

- Sauvegarde cloud.
- Synchronisation multi-appareils.
- Gestion des conflits.
- Export/import JSON ou CSV.

### P3 - Compte distant

- Authentification optionnelle.
- Réinitialisation de mot de passe.
- Vérification email.
- Synchronisation entre appareils.

## Procédure de test pour chaque nouvelle APK

### Création

1. Désactiver les notifications.
2. Créer un événement.
3. Créer une rencontre.
4. Créer un contact.
5. Créer un suivi.
6. Vérifier que chaque objet est enregistré.
7. Vérifier que chaque écran revient immédiatement.

### Modification

1. Modifier chaque objet.
2. Vérifier la mise à jour immédiate.
3. Vérifier l’absence de spinner bloqué.
4. Vérifier les notifications après modification.

### Suppression

1. Supprimer un événement.
2. Supprimer une rencontre.
3. Supprimer un contact.
4. Supprimer un suivi.
5. Vérifier la navigation.
6. Vérifier que les données liées restent cohérentes.

### Notifications

1. Autoriser les notifications.
2. Refuser les notifications.
3. Autoriser les alarmes exactes.
4. Refuser les alarmes exactes.
5. Tester avec l’écran hors énergie.
6. Tester après redémarrage du téléphone.

## Procédure de correction recommandée

Pour chaque écran :

1. Ajouter `try/catch/finally`.
2. Remettre `_chargement` à false dans `finally`.
3. Sauvegarder Drift en premier.
4. Afficher une confirmation locale.
5. Naviguer immédiatement.
6. Exécuter les notifications après.
7. Capturer les exceptions de notification sans bloquer.
8. Loguer les erreurs techniques en debug.
9. Ne jamais afficher d’exception technique brute aux utilisateurs.
