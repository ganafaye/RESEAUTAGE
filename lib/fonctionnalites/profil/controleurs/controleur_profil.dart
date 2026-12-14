import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../donnees/base_donnees.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_profil.dart';
import '../../../noyau/services/preferences_app.dart';

final depotProfilProvider = Provider<DepotProfil>((ref) {
  final base = ref.watch(baseDonneesProvider);
  return DepotProfil(base);
});

/// Profil actuel (temps réel).
final profilActuelProvider = StreamProvider<Profil?>((ref) {
  final depot = ref.watch(depotProfilProvider);
  depot.obtenirOuCreerProfil(); // garantit l'existence
  return depot.ecouterProfil();
});

/// Toutes les ressources (temps réel), à filtrer par `type` dans l'UI.
final ressourcesProfilProvider = StreamProvider<List<Ressource>>((ref) async* {
  final depot = ref.watch(depotProfilProvider);
  final profil = await depot.obtenirOuCreerProfil();
  yield* depot.ecouterToutesRessources(profil.id);
});

// ───────────────────────────────────────────────
// RÉINITIALISATION COMPLÈTE (tests & démo)
// ───────────────────────────────────────────────

/// Réinitialise complètement l'application :
/// - Efface toutes les tables Drift (dans l'ordre pour éviter les FK)
/// - Efface les préférences (onboarding)
/// - CONSERVE le choix `seedDesactive` (préférence utilisateur)
///
/// Après appel, il faut rediriger vers le Splash + invalidate
/// les providers concernés.
Future<void> reinitialiserApp(WidgetRef ref) async {
  final base = ref.read(baseDonneesProvider);
  final prefs = ref.read(preferencesAppProvider);

  // 1. Efface toutes les tables Drift (ordre important : enfants avant parents)
  await base.transaction(() async {
    await base.delete(base.rappels).go();
    await base.delete(base.rencontres).go();
    await base.delete(base.suivis).go();
    await base.delete(base.cartesVisite).go();
    await base.delete(base.contacts).go();
    await base.delete(base.evenements).go();
    await base.delete(base.ressources).go();
    await base.delete(base.profils).go();
  });

  // 2. Efface les préférences d'onboarding
  // (on garde `seedDesactive` pour respecter le choix utilisateur)
  await prefs.resetOnboarding();
}