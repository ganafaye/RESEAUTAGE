import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../donnees/base_donnees.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_rencontre.dart';

/// Expose le dépôt rencontre.
final depotRencontreProvider = Provider<DepotRencontre>((ref) {
  return DepotRencontre(ref.watch(baseDonneesProvider));
});

// ───────────────────────────────────────────────
// PROVIDERS INTERNES
// ───────────────────────────────────────────────

/// Rencontres + contacts (sans suivis).
final _rencontresBrutesProvider =
    StreamProvider<List<RencontreAvecContact>>((ref) {
  final depot = ref.watch(depotRencontreProvider);
  return depot.ecouterRencontres();
});

/// Suivis groupés par contactId (temps réel).
final _suivisParContactProvider =
    StreamProvider<Map<int, List<Suivi>>>((ref) {
  final base = ref.watch(baseDonneesProvider);
  return base.select(base.suivis).watch().map((suivis) {
    final map = <int, List<Suivi>>{};
    for (final s in suivis) {
      map.putIfAbsent(s.contactId, () => []).add(s);
    }
    return map;
  });
});

// ───────────────────────────────────────────────
// PROVIDER PUBLIC : rencontres + contacts + suivis
// ───────────────────────────────────────────────

/// Stream enrichi : rencontres + contact + suivis du contact.
/// Se met à jour automatiquement quand une rencontre, un contact
/// OU un suivi change.
final listeRencontresProvider =
    Provider<AsyncValue<List<RencontreAvecContact>>>((ref) {
  final rencontresAsync = ref.watch(_rencontresBrutesProvider);
  final suivisAsync = ref.watch(_suivisParContactProvider);

  if (rencontresAsync.isLoading || suivisAsync.isLoading) {
    return const AsyncValue.loading();
  }
  if (rencontresAsync.hasError) {
    return AsyncValue.error(
        rencontresAsync.error!, rencontresAsync.stackTrace ?? StackTrace.empty);
  }
  if (suivisAsync.hasError) {
    return AsyncValue.error(
        suivisAsync.error!, suivisAsync.stackTrace ?? StackTrace.empty);
  }

  final suivisParContact = suivisAsync.value ?? {};
  final rencontres = rencontresAsync.value ?? [];

  final enriched = rencontres.map((r) {
    return RencontreAvecContact(
      r.rencontre,
      r.contact,
      suivis: suivisParContact[r.contact.id] ?? [],
    );
  }).toList();

  return AsyncValue.data(enriched);
});

// ───────────────────────────────────────────────
// ÉTATS UI
// ───────────────────────────────────────────────

/// Texte de recherche dans la timeline des rencontres.
final rechercheRencontresProvider = StateProvider<String>((ref) => '');

/// Filtre actif :
/// 0 = Toutes
/// 1 = Favoris (contact favori)
/// 2 = Avec suivi (au moins 1 suivi en attente OU prochaineAction définie)
/// 3 = Ce mois
final filtreRencontresProvider = StateProvider<int>((ref) => 0);

/// Contact pré-sélectionné quand on ouvre "+ Rencontre" depuis une fiche contact.
final contactPreSelectionneProvider = StateProvider<Contact?>((ref) => null);

/// Événement pré-sélectionné quand on ouvre "+ Rencontre" depuis l'agenda.
final evenementPreSelectionneProvider = StateProvider<Evenement?>((ref) => null);