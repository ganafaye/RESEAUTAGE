import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_recherche.dart';

final depotRechercheProvider = Provider<DepotRecherche>((ref) {
  return DepotRecherche(ref.watch(baseDonneesProvider));
});

/// Texte de recherche courant.
final queryRechercheProvider = StateProvider<String>((ref) => '');

/// Filtre de type actif : 'tout', 'contact', 'rencontre', 'evenement'
final filtreRechercheProvider = StateProvider<String>((ref) => 'tout');

/// Résultats de recherche en temps réel.
final resultatsRechercheProvider = FutureProvider<List<ResultatRecherche>>((ref) async {
  final query = ref.watch(queryRechercheProvider);
  if (query.trim().isEmpty) return [];
  final depot = ref.watch(depotRechercheProvider);
  return depot.rechercher(query);
});