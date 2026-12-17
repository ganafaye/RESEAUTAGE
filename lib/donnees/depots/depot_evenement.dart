import 'package:drift/drift.dart';
import '../base_donnees.dart';

/// Objet composite pour lier un rappel à son événement.
class RappelAvecEvenement {
  final Rappel rappel;
  final Evenement evenement;
  RappelAvecEvenement(this.rappel, this.evenement);
}

class DepotEvenement {
  final BaseDonnees _base;
  DepotEvenement(this._base);

  // ───────────────────────────────────────────────
  // CRUD ÉVÉNEMENTS
  // ───────────────────────────────────────────────

  /// Stream de tous les événements triés par date de début.
  Stream<List<Evenement>> ecouterEvenements() {
    return (_base.select(_base.evenements)
          ..orderBy([(t) => OrderingTerm.asc(t.dateDebut)]))
        .watch();
  }

  /// Stream des événements d'un mois donné (inclus les événements multi-jours).
  Stream<List<Evenement>> ecouterEvenementsDuMois(DateTime mois) {
    final debut = DateTime(mois.year, mois.month, 1);
    final fin = DateTime(mois.year, mois.month + 1, 1);
    return (_base.select(_base.evenements)
          ..where((t) =>
              t.dateFin.isBiggerOrEqualValue(debut) &
              t.dateDebut.isSmallerThanValue(fin))
          ..orderBy([(t) => OrderingTerm.asc(t.dateDebut)]))
        .watch();
  }

  /// Stream des événements d'un jour précis.
  Stream<List<Evenement>> ecouterEvenementsDuJour(DateTime jour) {
    final debut = DateTime(jour.year, jour.month, jour.day);
    final fin = debut.add(const Duration(days: 1));
    return (_base.select(_base.evenements)
          ..where((t) =>
              t.dateFin.isBiggerOrEqualValue(debut) &
              t.dateDebut.isSmallerThanValue(fin))
          ..orderBy([(t) => OrderingTerm.asc(t.dateDebut)]))
        .watch();
  }

  /// Récupère un événement par son ID.
  Stream<Evenement?> ecouterEvenement(int id) {
    return (_base.select(_base.evenements)..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  /// Ajoute un événement.
  Future<int> ajouterEvenement(EvenementsCompanion evenement) {
    return _base.into(_base.evenements).insert(evenement);
  }

  /// Met à jour un événement.
  Future<void> mettreAJour(Evenement evenement) {
    return _base.update(_base.evenements).replace(evenement);
  }

  /// Supprime un événement (sans toucher aux rencontres liées, cf. RG21).
  Future<void> supprimerEvenement(int id) {
    return (_base.delete(_base.evenements)..where((t) => t.id.equals(id))).go();
  }

  /// Dissocie les rencontres liées avant la suppression de l'événement.
  /// Les rencontres et leur lieu sont conservés.
  Future<void> dissocierRencontres(int evenementId) {
    return (_base.update(_base.rencontres)
          ..where((t) => t.evenementId.equals(evenementId)))
        .write(const RencontresCompanion(evenementId: Value<int?>(null)));
  }

  // ───────────────────────────────────────────────
  // CRUD RAPPELS
  // ───────────────────────────────────────────────

  /// Stream de TOUS les rappels avec leur événement associé.
  /// ⚠️ Pas de filtre date côté SQL : le filtrage "futur" se fait côté client
  /// pour que le stream se déclenche bien à chaque insertion.
  Stream<List<RappelAvecEvenement>> ecouterRappels() {
    final query = _base.select(_base.rappels).join([
      innerJoin(_base.evenements,
          _base.evenements.id.equalsExp(_base.rappels.evenementId)),
    ])..orderBy([OrderingTerm.asc(_base.rappels.planifieA)]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return RappelAvecEvenement(
          row.readTable(_base.rappels),
          row.readTable(_base.evenements),
        );
      }).toList();
    });
  }

  /// Stream de tous les rappels d'un événement donné.
  Stream<List<Rappel>> ecouterRappelsEvenement(int evenementId) {
    return (_base.select(_base.rappels)
          ..where((t) => t.evenementId.equals(evenementId))
          ..orderBy([(t) => OrderingTerm.asc(t.planifieA)]))
        .watch();
  }

  /// Ajoute un rappel.
  Future<int> ajouterRappel(RappelsCompanion rappel) {
    return _base.into(_base.rappels).insert(rappel);
  }

  /// Supprime un rappel.
  Future<void> supprimerRappel(int id) {
    return (_base.delete(_base.rappels)..where((t) => t.id.equals(id))).go();
  }

  /// Marque un rappel comme fait.
  Future<void> marquerRappelFait(int id) {
    return (_base.update(_base.rappels)..where((t) => t.id.equals(id)))
        .write(RappelsCompanion(fait: Value(true)));
  }

    /// Récupère un événement par son id (Future — pour pré-remplir l'édition).
  Future<Evenement?> obtenirEvenement(int id) {
    return (_base.select(_base.evenements)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Supprime TOUS les rappels d'un événement.
  Future<void> supprimerRappelsParEvenement(int evenementId) {
    return (_base.delete(_base.rappels)
          ..where((t) => t.evenementId.equals(evenementId)))
        .go();
  }

  /// Récupère la liste des rappels d'un événement (Future).
  Future<List<Rappel>> obtenirRappelsEvenement(int evenementId) {
    return (_base.select(_base.rappels)
          ..where((t) => t.evenementId.equals(evenementId))
          ..orderBy([(t) => OrderingTerm.asc(t.planifieA)]))
        .get();
  }
}