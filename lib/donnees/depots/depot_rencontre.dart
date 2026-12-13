import 'package:drift/drift.dart';
import '../base_donnees.dart';

/// Objet composite pour lier une rencontre à son contact.
class RencontreAvecContact {
  final Rencontre rencontre;
  final Contact contact;
  RencontreAvecContact(this.rencontre, this.contact);
}

class DepotRencontre {
  final BaseDonnees _base;
  DepotRencontre(this._base);

  /// Stream des rencontres avec les infos du contact (via une jointure).
  Stream<List<RencontreAvecContact>> ecouterRencontres() {
    final query = _base.select(_base.rencontres).join([
      innerJoin(_base.contacts, _base.contacts.id.equalsExp(_base.rencontres.contactId)),
    ])..orderBy([OrderingTerm.desc(_base.rencontres.dateHeure)]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return RencontreAvecContact(
          row.readTable(_base.rencontres),
          row.readTable(_base.contacts),
        );
      }).toList();
    });
  }

  /// Ajouter une rencontre.
  Future<int> ajouterRencontre(RencontresCompanion rencontre) {
    return _base.into(_base.rencontres).insert(rencontre);
  }
}