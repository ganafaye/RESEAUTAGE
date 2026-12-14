import 'package:drift/drift.dart';
import '../base_donnees.dart';

class DepotContact {
  final BaseDonnees _base;
  DepotContact(this._base);

  /// Stream de tous les contacts triés par date d'ajout (les plus récents d'abord).
  Stream<List<Contact>> ecouterContacts() {
    return (_base.select(_base.contacts)
          ..orderBy([(t) => OrderingTerm.desc(t.creeLe)]))
        .watch();
  }

  /// Stream d'un seul contact par son ID.
  Stream<Contact?> ecouterContact(int id) {
    return (_base.select(_base.contacts)..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  /// Récupère un contact par son ID (Future).
  Future<Contact?> obtenirContact(int id) {
    return (_base.select(_base.contacts)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Ajoute un contact et renvoie son ID généré.
  Future<int> ajouterContact(ContactsCompanion contact) {
    return _base.into(_base.contacts).insert(contact);
  }

  /// Met à jour un contact existant.
  Future<void> mettreAJourContact(Contact contact) {
    return _base.update(_base.contacts).replace(contact);
  }

  /// Supprime un contact.
  Future<void> supprimerContact(int id) {
    return (_base.delete(_base.contacts)..where((t) => t.id.equals(id))).go();
  }

  /// Supprime le contact ET toutes ses données liées (rencontres, suivis).
  /// Utilisé depuis la fiche contact pour un nettoyage complet.
  Future<void> supprimerContactAvecDonnees(int id) async {
    await _base.transaction(() async {
      await (_base.delete(_base.suivis)..where((t) => t.contactId.equals(id)))
          .go();
      await (_base.delete(_base.rencontres)
            ..where((t) => t.contactId.equals(id)))
          .go();
      await (_base.delete(_base.contacts)..where((t) => t.id.equals(id))).go();
    });
  }

  /// Détecte les doublons potentiels (même email OU même téléphone).
  Future<List<Contact>> chercherDoublons({
    String? email,
    String? telephone,
    int? ignorerId,
  }) async {
    if ((email == null || email.isEmpty) &&
        (telephone == null || telephone.isEmpty)) {
      return [];
    }

    final query = _base.select(_base.contacts);

    if (ignorerId != null) {
      query.where((t) => t.id.equals(ignorerId).not());
    }

    query.where((t) {
      Expression<bool> condition = const Constant(false);
      if (email != null && email.isNotEmpty) {
        condition = condition | t.email.equals(email);
      }
      if (telephone != null && telephone.isNotEmpty) {
        condition = condition | t.telephone.equals(telephone);
      }
      return condition;
    });

    return query.get();
  }
}