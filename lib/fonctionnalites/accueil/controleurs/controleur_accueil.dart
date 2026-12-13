import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_accueil.dart';

final depotAccueilProvider = Provider<DepotAccueil>((ref) {
  return DepotAccueil(ref.watch(baseDonneesProvider));
});

final donneesAccueilProvider = FutureProvider<DonneesAccueil>((ref) async {
  final depot = ref.watch(depotAccueilProvider);
  await depot.initialiserDemo(); // idempotent : n'insère qu'une fois
  return depot.chargerTableauDeBord();
});