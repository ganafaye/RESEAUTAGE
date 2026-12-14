import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_accueil.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../agenda/controleurs/controleur_agenda.dart';
import '../../contacts/controleurs/controleur_contacts.dart';
import '../../rencontres/controleurs/controleur_rencontres.dart';
import '../../suivis/controleurs/controleur_suivis.dart';

/// Expose le dépôt Accueil.
final depotAccueilProvider = Provider<DepotAccueil>((ref) {
  return DepotAccueil(ref.watch(baseDonneesProvider));
});

/// Tableau de bord de l'Accueil.
///
/// ✨ Écoute automatiquement les streams de contacts, événements,
/// rencontres et suivis. Dès qu'une de ces données change (ajout,
/// modification, suppression), le tableau de bord est recalculé.
final donneesAccueilProvider = FutureProvider<DonneesAccueil>((ref) async {
  final depot = ref.watch(depotAccueilProvider);
  final prefs = ref.watch(preferencesAppProvider);

  // ───────────────────────────────────────────────
  // ✨ REACTIVITÉ AUTOMATIQUE
  // ───────────────────────────────────────────────
  // Chaque watch invalide ce provider à la moindre émission
  // du stream concerné. Combiné avec `skipLoadingOnReload`
  // dans l'UI, cela donne une mise à jour fluide sans clignotement.
  ref.watch(listeContactsProvider);
  ref.watch(listeEvenementsProvider);
  ref.watch(listeRencontresProvider);
  ref.watch(listeSuivisProvider);

  // Seed uniquement si l'utilisateur ne l'a pas désactivé
  if (!prefs.seedDesactive) {
    await depot.initialiserDemo(); // idempotent
  }

  return depot.chargerTableauDeBord();
});

/// Compteurs dynamiques pour les mini-apps.
final compteursAccueilProvider = Provider<CompteursAccueil>((ref) {
  final rencontresAsync = ref.watch(listeRencontresProvider);
  final suivisAsync = ref.watch(listeSuivisProvider);

  final rencontres = rencontresAsync.value ?? [];
  final suivis = suivisAsync.value ?? [];

  final maintenant = DateTime.now();
  final ilYaUneSemaine = maintenant.subtract(const Duration(days: 7));

  final rencontresSemaine = rencontres
      .where((r) => r.rencontre.dateHeure.isAfter(ilYaUneSemaine))
      .length;

  final suivisEnAttente =
      suivis.where((s) => s.suivi.statut == 'en_attente').length;

  return CompteursAccueil(
    rencontresSemaine: rencontresSemaine,
    suivisEnAttente: suivisEnAttente,
  );
});

class CompteursAccueil {
  final int rencontresSemaine;
  final int suivisEnAttente;
  const CompteursAccueil({
    required this.rencontresSemaine,
    required this.suivisEnAttente,
  });
}