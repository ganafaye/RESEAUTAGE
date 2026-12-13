import 'package:drift/drift.dart';
import '../base_donnees.dart';

class DepotEvenement {
  final BaseDonnees _base;
  DepotEvenement(this._base);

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
}