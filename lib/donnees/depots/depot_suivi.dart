import 'package:drift/drift.dart';
import '../base_donnees.dart';

/// Objet composite : suivi + contact associé (pour l'affichage).
class SuiviAvecContact {
  final Suivi suivi;
  final Contact contact;
  SuiviAvecContact(this.suivi, this.contact);
}

class DepotSuivi {
  final BaseDonnees _base;
  DepotSuivi(this._base);

  /// Stream de tous les suivis avec les infos du contact (jointure).
  Stream<List<SuiviAvecContact>> ecouterSuivis() {
    final query = _base.select(_base.suivis).join([
      innerJoin(_base.contacts, _base.contacts.id.equalsExp(_base.suivis.contactId)),
    ])..orderBy([
        OrderingTerm.asc(_base.suivis.statut),
        OrderingTerm.asc(_base.suivis.echeance),
      ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return SuiviAvecContact(
          row.readTable(_base.suivis),
          row.readTable(_base.contacts),
        );
      }).toList();
    });
  }

  /// Stream des suivis en attente pour un contact donné.
  Stream<List<Suivi>> ecouterSuivisDuContact(int contactId) {
    return (_base.select(_base.suivis)
          ..where((t) =>
              t.contactId.equals(contactId) & t.statut.equals('en_attente'))
          ..orderBy([(t) => OrderingTerm.asc(t.echeance)]))
        .watch();
  }

  /// Ajouter un suivi.
  Future<int> ajouterSuivi(SuivisCompanion suivi) {
    return _base.into(_base.suivis).insert(suivi);
  }

  /// Marquer un suivi comme fait (ou le remettre en attente).
  Future<void> changerStatut(int id, String nouveauStatut) {
    return (_base.update(_base.suivis)..where((t) => t.id.equals(id)))
        .write(SuivisCompanion(statut: Value(nouveauStatut)));
  }

  /// Supprimer un suivi.
  Future<void> supprimerSuivi(int id) {
    return (_base.delete(_base.suivis)..where((t) => t.id.equals(id))).go();
  }

    /// Récupère un suivi par son id.
  Future<Suivi?> obtenirSuivi(int id) {
    return (_base.select(_base.suivis)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Met à jour un suivi existant.
  Future<void> mettreAJourSuivi(Suivi suivi) {
    return _base.update(_base.suivis).replace(suivi);
  }
}