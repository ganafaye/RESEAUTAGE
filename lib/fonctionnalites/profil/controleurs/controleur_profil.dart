import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_profil.dart';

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