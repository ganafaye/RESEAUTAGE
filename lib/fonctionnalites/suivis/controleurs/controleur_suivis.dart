import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_suivi.dart';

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