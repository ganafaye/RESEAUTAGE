import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_contact.dart';
import 'package:drift/drift.dart'; // ✨ pour OrderingTerm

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

/// Toggle le favori d'un contact (utilisé depuis la timeline Rencontres ou la fiche contact).
Future<void> toggleFavori(WidgetRef ref, Contact contact) async {
  final depot = ref.read(depotContactProvider);
  final misAJour = contact.copyWith(favori: !contact.favori);
  await depot.mettreAJourContact(misAJour);
}

/// Stream des contacts ayant un suivi en retard (pour l'onglet "À recontacter").
final contactsARelancerProvider = StreamProvider<Set<int>>((ref) {
  final base = ref.watch(baseDonneesProvider);
  final maintenant = DateTime.now();
  final query = (base.select(base.suivis)
    ..where((t) =>
        t.statut.equals('en_attente') &
        t.echeance.isSmallerThanValue(maintenant)));
  return query.watch().map((rows) => rows.map((s) => s.contactId).toSet());
});

/// Nombre total de suivis en retard (compteur).
final nombreRelancesEnRetardProvider = StreamProvider<int>((ref) {
  final base = ref.watch(baseDonneesProvider);
  final maintenant = DateTime.now();
  final query = (base.select(base.suivis)
    ..where((t) =>
        t.statut.equals('en_attente') &
        t.echeance.isSmallerThanValue(maintenant)));
  return query.watch().map((rows) => rows.length);
});

/// Nombre total de rencontres (compteur).
final nombreRencontresProvider = StreamProvider<int>((ref) {
  final base = ref.watch(baseDonneesProvider);
  return base.select(base.rencontres).watch().map((rows) => rows.length);
});

/// Suivis en attente pour un contact spécifique.
final suivisDuContactProvider =
    StreamProvider.family<List<Suivi>, int>((ref, contactId) {
  final base = ref.watch(baseDonneesProvider);
  return (base.select(base.suivis)
        ..where((t) =>
            t.contactId.equals(contactId) & t.statut.equals('en_attente'))
        ..orderBy([(t) => OrderingTerm.asc(t.echeance)]))
      .watch();
});
