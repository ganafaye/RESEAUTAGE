import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_evenement.dart';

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