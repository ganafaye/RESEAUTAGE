import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_contact.dart';

/// Expose le dépôt contact.
final depotContactProvider = Provider<DepotContact>((ref) {
  return DepotContact(ref.watch(baseDonneesProvider));
});

/// Stream de tous les contacts.
final listeContactsProvider = StreamProvider<List<Contact>>((ref) {
  final depot = ref.watch(depotContactProvider);
  return depot.ecouterContacts();
});

/// Stream d'un contact spécifique (via son ID).
final contactSpecifiqueProvider =
    StreamProvider.family<Contact?, int>((ref, id) {
  final depot = ref.watch(depotContactProvider);
  return depot.ecouterContact(id);
});

/// Stream des rencontres pour un contact spécifique.
final rencontresParContactProvider =
    StreamProvider.family<List<Rencontre>, int>((ref, contactId) {
  final base = ref.watch(baseDonneesProvider);
  return (base.select(base.rencontres)
        ..where((t) => t.contactId.equals(contactId))
        ..orderBy([(t) => OrderingTerm.desc(t.dateHeure)]))
      .watch();
});

/// État de la recherche textuelle dans le réseau.
final filtreRechercheContactsProvider = StateProvider<String>((ref) => '');

/// État de l'onglet actif (Tous, Favoris, Récents, À recontacter).
final filtreOngletContactsProvider = StateProvider<int>((ref) => 0);