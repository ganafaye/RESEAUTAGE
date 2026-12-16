import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../donnees/base_donnees.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_evenement.dart';
import '../../../services/service_notifications.dart';

/// Expose le dépôt événement.
final depotEvenementProvider = Provider<DepotEvenement>((ref) {
  return DepotEvenement(ref.watch(baseDonneesProvider));
});

/// Stream de tous les événements.
final listeEvenementsProvider = StreamProvider<List<Evenement>>((ref) {
  final depot = ref.watch(depotEvenementProvider);
  return depot.ecouterEvenements();
});

/// Stream des événements du mois en cours.
final evenementsDuMoisProvider = StreamProvider<List<Evenement>>((ref) {
  final mois = ref.watch(moisSelectionneProvider);
  final depot = ref.watch(depotEvenementProvider);
  return depot.ecouterEvenementsDuMois(mois);
});

/// Stream des événements d'un jour précis.
final evenementsDuJourProvider =
    StreamProvider.family<List<Evenement>, DateTime>((ref, jour) {
  final depot = ref.watch(depotEvenementProvider);
  return depot.ecouterEvenementsDuJour(jour);
});

/// Stream d'un événement par ID.
final evenementSpecifiqueProvider =
    StreamProvider.family<Evenement?, int>((ref, id) {
  final depot = ref.watch(depotEvenementProvider);
  return depot.ecouterEvenement(id);
});

/// Mois actuellement affiché dans le calendrier.
final moisSelectionneProvider = StateProvider<DateTime>((ref) => DateTime.now());

/// Jour actuellement sélectionné (par défaut aujourd'hui).
final jourSelectionneProvider = StateProvider<DateTime>((ref) => DateTime.now());

/// Stream des rencontres associées à un événement spécifique.
final rencontresParEvenementProvider =
    StreamProvider.family<List<Rencontre>, int>((ref, evenementId) {
  final base = ref.watch(baseDonneesProvider);
  return (base.select(base.rencontres)
        ..where((t) => t.evenementId.equals(evenementId))
        ..orderBy([(t) => OrderingTerm.desc(t.dateHeure)]))
      .watch();
});

// ───────────────────────────────────────────────
// RAPPELS
// ───────────────────────────────────────────────

/// Stream de TOUS les rappels avec leur événement (sans filtre date côté SQL).
final rappelsFutursProvider =
    StreamProvider<List<RappelAvecEvenement>>((ref) {
  final depot = ref.watch(depotEvenementProvider);
  return depot.ecouterRappels();
});

/// Rappels actifs (futurs et non faits) — filtrage côté client.
final rappelsActifsProvider = Provider<List<RappelAvecEvenement>>((ref) {
  final rappels = ref.watch(rappelsFutursProvider).value ?? [];
  final maintenant = DateTime.now();
  return rappels
      .where((r) => r.rappel.planifieA.isAfter(maintenant) && !r.rappel.fait)
      .toList();
});

/// Nombre de rappels actifs (pour le badge de l'Agenda).
final nombreRappelsProvider = Provider<int>((ref) {
  return ref.watch(rappelsActifsProvider).length;
});

// ───────────────────────────────────────────────
// CASCADE DES RAPPELS AUTOMATIQUES
// ───────────────────────────────────────────────

/// Cascade de rappels : (minutes avant l'événement, label affiché).
const List<(int, String)> cascadeRappels = [
  (2880, '2 jours'),
  (1440, '1 jour'),
  (60, '1 heure'),
  (30, '30 minutes'),
  (20, '20 minutes'),
  (15, '15 minutes'),
  (10, '10 minutes'),
  (5, '5 minutes'),
];

/// Construit le corps de la notification avec toutes les infos de l'événement.
String _construireCorpsNotification({
  required String label,
  required DateTime dateDebut,
  required String lieu,
  required String description,
}) {
  final heure =
      '${dateDebut.hour.toString().padLeft(2, '0')}h${dateDebut.minute.toString().padLeft(2, '0')}';

  final lignes = <String>[
    '⏱️ Commence dans $label',
    '🕐 Heure : $heure',
    if (lieu.trim().isNotEmpty) '📍 Lieu : ${lieu.trim()}',
  ];

  // Ajoute un extrait de la description si elle existe
  final desc = description.trim();
  if (desc.isNotEmpty) {
    final extrait = desc.length > 120 ? '${desc.substring(0, 120)}…' : desc;
    lignes.add('📝 $extrait');
  }

  return lignes.join('\n');
}

/// Synchronise les rappels d'un événement :
///
/// 1. Annule TOUTES les anciennes notifications (tous les slots de l'événement)
/// 2. Supprime TOUS les anciens rappels en DB pour cet événement
/// 3. Si [actifs] == true, recrée la cascade complète :
///    - Ne crée que les rappels dont la date est dans le futur
///    - Chaque rappel a un ID de notification unique (evenementId * 10000 + index)
///
/// Retourne le nombre de rappels effectivement programmés.
Future<int> synchroniserRappelsEvenement({
  required WidgetRef ref,
  required int evenementId,
  required DateTime dateDebut,
  required String titre,
  required String lieu,
  required String description,
  required bool actifs,
}) async {
  // 1. Annuler TOUTES les anciennes notifications (8 slots par événement)
  final idsAnnuler = List.generate(
    cascadeRappels.length,
    (i) => evenementId * 10000 + i,
  );
  await ServiceNotifications.instance.annulerPlusieurs(idsAnnuler);

  // 2. Supprimer anciens rappels en DB pour cet événement
  await ref
      .read(depotEvenementProvider)
      .supprimerRappelsParEvenement(evenementId);

  // 3. Si rappels désactivés → stop
  if (!actifs) return 0;

  // 4. Créer les nouveaux rappels (cascade complète, filtrée par date future)
  final maintenant = DateTime.now();
  final depot = ref.read(depotEvenementProvider);
  int compteur = 0;

  for (int i = 0; i < cascadeRappels.length; i++) {
    final (minutes, label) = cascadeRappels[i];
    final quand = dateDebut.subtract(Duration(minutes: minutes));

    // Skip si le rappel est déjà dans le passé
    if (quand.isBefore(maintenant)) continue;

    // 4a. Enregistrer le rappel en base (source de vérité pour l'UI)
    await depot.ajouterRappel(
      RappelsCompanion.insert(
        evenementId: evenementId,
        planifieA: quand,
        message: Value('Rappel : $titre commence dans $label'),
      ),
    );

    // 4b. Construire le corps enrichi
    final corps = _construireCorpsNotification(
      label: label,
      dateDebut: dateDebut,
      lieu: lieu,
      description: description,
    );

    // 4c. Programmer la notification Android
    final ok = await ServiceNotifications.instance.planifier(
      id: evenementId * 10000 + i,
      titre: '🔔 $titre',
      corps: corps,
      quand: quand,
    );

    if (ok) {
      compteur++;
      debugPrint('✅ Rappel [$label] programmé pour $quand');
    } else {
      debugPrint('❌ Échec programmation rappel [$label] pour $quand');
    }
  }

  debugPrint(
      '📊 $compteur/${cascadeRappels.length} rappels programmés pour "$titre"');
  return compteur;
}