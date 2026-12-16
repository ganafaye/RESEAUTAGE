import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_recherche.dart';

final depotRechercheProvider = Provider<DepotRecherche>((ref) {
  return DepotRecherche(ref.watch(baseDonneesProvider));
});

/// Texte de recherche courant.
final queryRechercheProvider = StateProvider<String>((ref) => '');

/// Filtre de type actif : 'tout', 'contact', 'rencontre', 'suivi', 'evenement'
final filtreRechercheProvider = StateProvider<String>((ref) => 'tout');

/// Résultats de recherche en temps réel.
final resultatsRechercheProvider =
    FutureProvider<List<ResultatRecherche>>((ref) async {
  final query = ref.watch(queryRechercheProvider);
  if (query.trim().isEmpty) return [];
  final depot = ref.watch(depotRechercheProvider);
  return depot.rechercher(query);
});

/// Compteurs par type (pour les puces de filtre).
final compteursRechercheProvider = Provider<Map<String, int>>((ref) {
  final async = ref.watch(resultatsRechercheProvider);
  final results = async.valueOrNull ?? [];
  return {
    'tout': results.length,
    'contact': results.where((r) => r.type == 'contact').length,
    'rencontre': results.where((r) => r.type == 'rencontre').length,
    'suivi': results.where((r) => r.type == 'suivi').length,
    'evenement': results.where((r) => r.type == 'evenement').length,
  };
});