import 'package:drift/drift.dart';
import '../base_donnees.dart';

/// Objet composite pour lier une rencontre à son contact + les suivis du contact.
class RencontreAvecContact {
  final Rencontre rencontre;
  final Contact contact;
  final List<Suivi> suivis; // Suivis du CONTACT (pas de la rencontre)

  RencontreAvecContact(this.rencontre, this.contact, {this.suivis = const []});

  /// Suivis en attente, triés par échéance (les plus urgents d'abord).
  List<Suivi> get suivisEnAttente {
    final enAttente = suivis.where((s) => s.statut == 'en_attente').toList();
    enAttente.sort((a, b) {
      if (a.echeance == null) return 1;
      if (b.echeance == null) return -1;
      return a.echeance!.compareTo(b.echeance!);
    });
    return enAttente;
  }

  /// Y a-t-il au moins un suivi en retard ?
  bool get aSuiviEnRetard {
    final maintenant = DateTime.now();
    return suivisEnAttente
        .any((s) => s.echeance != null && s.echeance!.isBefore(maintenant));
  }
}

class DepotRencontre {
  final BaseDonnees _base;
  DepotRencontre(this._base);

  /// Stream des rencontres avec contact (SANS suivis — les suivis sont
  /// ajoutés par composition dans le contrôleur pour rester réactif).
  Stream<List<RencontreAvecContact>> ecouterRencontres() {
    final query = _base.select(_base.rencontres).join([
      innerJoin(_base.contacts,
          _base.contacts.id.equalsExp(_base.rencontres.contactId)),
    ])
      ..orderBy([OrderingTerm.desc(_base.rencontres.dateHeure)]);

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

  /// Récupère une rencontre par son id.
  Future<Rencontre?> obtenirRencontre(int id) {
    return (_base.select(_base.rencontres)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Met à jour une rencontre existante.
  Future<void> mettreAJourRencontre(Rencontre rencontre) {
    return _base.update(_base.rencontres).replace(rencontre);
  }

  /// Supprime une rencontre par son id.
  Future<void> supprimerRencontre(int id) {
    return (_base.delete(_base.rencontres)..where((t) => t.id.equals(id))).go();
  }
}
