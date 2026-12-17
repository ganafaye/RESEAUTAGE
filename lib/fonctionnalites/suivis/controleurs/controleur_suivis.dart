import 'package:drift/drift.dart' show Value, innerJoin;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../donnees/base_donnees.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_suivi.dart';
import '../../../services/service_notifications.dart';

/// Expose le dépôt suivi.
final depotSuiviProvider = Provider<DepotSuivi>((ref) {
  return DepotSuivi(ref.watch(baseDonneesProvider));
});

/// Stream de tous les suivis avec contact.
final listeSuivisProvider = StreamProvider<List<SuiviAvecContact>>((ref) {
  final depot = ref.watch(depotSuiviProvider);
  return depot.ecouterSuivis();
});

/// Filtre actif pour l'écran Suivis.
/// 0 = En retard, 1 = À venir, 2 = Fait
final filtreSuivisProvider = StateProvider<int>((ref) => 0);

/// Contact pré-sélectionné quand on crée un suivi depuis une fiche contact.
final contactPreSelectionneSuiviProvider = StateProvider<Contact?>((ref) => null);

// ───────────────────────────────────────────────
// HELPERS NOTIFICATIONS
// ───────────────────────────────────────────────

Future<void> _syncNotificationSuivi({
  required int suiviId,
  required String libelle,
  required String contactNom,
  DateTime? echeance,
  required bool estFait,
}) async {
  await ServiceNotifications.instance.annuler(suiviId);

  if (estFait) return;
  if (echeance == null) return;
  if (echeance.isBefore(DateTime.now())) return;

  await ServiceNotifications.instance.planifier(
    id: suiviId,
    titre: '🔔 Suivi à effectuer',
    corps: '$libelle · $contactNom',
    quand: echeance,
  );
}

Future<int> ajouterSuiviAvecNotif({
  required WidgetRef ref,
  required SuivisCompanion companion,
  required String libelle,
  required String contactNom,
  DateTime? echeance,
}) async {
  final depot = ref.read(depotSuiviProvider);
  final id = await depot.ajouterSuivi(companion);
  await _syncNotificationSuivi(
    suiviId: id,
    libelle: libelle,
    contactNom: contactNom,
    echeance: echeance,
    estFait: false,
  );
  return id;
}

Future<void> mettreAJourSuiviAvecNotif({
  required WidgetRef ref,
  required Suivi suivi,
  required String libelle,
  required String contactNom,
  DateTime? echeance,
  String? notes,
}) async {
  final depot = ref.read(depotSuiviProvider);

  final misAJour = suivi.copyWith(
    libelle: libelle,
    // echeance est nullable → copyWith attend Value<DateTime?>
    echeance: Value(echeance),
    // notes est non-nullable avec default → copyWith attend String?
    notes: notes ?? suivi.notes,
  );

  await depot.mettreAJourSuivi(misAJour);
  await _syncNotificationSuivi(
    suiviId: suivi.id,
    libelle: libelle,
    contactNom: contactNom,
    echeance: echeance,
    estFait: suivi.statut == 'fait',
  );
}

Future<void> supprimerSuiviAvecNotif({
  required WidgetRef ref,
  required int suiviId,
}) async {
  await ServiceNotifications.instance.annuler(suiviId);
  await ref.read(depotSuiviProvider).supprimerSuivi(suiviId);
}

Future<void> changerStatutSuiviAvecNotif({
  required WidgetRef ref,
  required Suivi suivi,
  required String nouveauStatut,
  required String contactNom,
}) async {
  final depot = ref.read(depotSuiviProvider);
  await depot.changerStatut(suivi.id, nouveauStatut);
  await _syncNotificationSuivi(
    suiviId: suivi.id,
    libelle: suivi.libelle,
    contactNom: contactNom,
    echeance: suivi.echeance,
    estFait: nouveauStatut == 'fait',
  );
}

/// Reprogramme les notifications des suivis actifs au démarrage.
///
/// Utile après un redémarrage Android ou lorsque des suivis ont été créés
/// avant une mise à jour de l'application.
Future<int> synchroniserNotificationsSuivis({
  required WidgetRef ref,
}) async {
  final base = ref.read(baseDonneesProvider);
  final rows = await base.select(base.suivis).join([
    innerJoin(
      base.contacts,
      base.contacts.id.equalsExp(base.suivis.contactId),
    ),
  ]).get();

  int programmees = 0;
  for (final row in rows) {
    final suivi = row.readTable(base.suivis);
    final contact = row.readTable(base.contacts);
    final estFait = suivi.statut == 'fait';

    await ServiceNotifications.instance.annuler(suivi.id);
    if (estFait || suivi.echeance == null) continue;
    if (suivi.echeance!.isBefore(DateTime.now())) continue;

    final ok = await ServiceNotifications.instance.planifier(
      id: suivi.id,
      titre: '🔔 Suivi à effectuer',
      corps: '${suivi.libelle} · ${contact.nomComplet}',
      quand: suivi.echeance!,
    );
    if (ok) programmees++;
  }
  return programmees;
}