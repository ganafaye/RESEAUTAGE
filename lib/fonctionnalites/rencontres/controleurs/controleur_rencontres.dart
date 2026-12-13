import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_rencontre.dart';

final depotRencontreProvider = Provider<DepotRencontre>((ref) {
  return DepotRencontre(ref.watch(baseDonneesProvider));
});

/// Stream de toutes les rencontres triées par date.
final listeRencontresProvider = StreamProvider<List<RencontreAvecContact>>((ref) {
  final depot = ref.watch(depotRencontreProvider);
  return depot.ecouterRencontres();
});