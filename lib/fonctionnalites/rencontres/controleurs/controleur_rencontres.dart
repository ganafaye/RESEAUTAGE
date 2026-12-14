import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_rencontre.dart';
import '../../../donnees/base_donnees.dart';

final depotRencontreProvider = Provider<DepotRencontre>((ref) {
  return DepotRencontre(ref.watch(baseDonneesProvider));
});

/// Stream de toutes les rencontres triées par date.
final listeRencontresProvider = StreamProvider<List<RencontreAvecContact>>((ref) {
  final depot = ref.watch(depotRencontreProvider);
  return depot.ecouterRencontres();
});

/// Texte de recherche dans la timeline des rencontres.
final rechercheRencontresProvider = StateProvider<String>((ref) => '');

/// Filtre actif :
/// 0 = Toutes
/// 1 = Favoris (contact favori)
/// 2 = Avec suivi (prochaine action définie)
/// 3 = Ce mois
final filtreRencontresProvider = StateProvider<int>((ref) => 0);

/// Contact pré-sélectionné quand on ouvre "+ Rencontre" depuis une fiche contact.
final contactPreSelectionneProvider = StateProvider<Contact?>((ref) => null);