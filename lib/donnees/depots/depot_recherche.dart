import 'package:drift/drift.dart';
import '../base_donnees.dart';

/// Résultat unifié pour la recherche transversale.
class ResultatRecherche {
  final String type; // 'contact', 'rencontre', 'suivi', 'evenement'
  final int id;
  /// Id du contact parent (pour rencontre/suivi) → utilisé pour la navigation.
  final int? parentId;
  final String titre;
  final String sousTitre;
  final String? extrait;
  final DateTime? date;

  ResultatRecherche({
    required this.type,
    required this.id,
    this.parentId,
    required this.titre,
    required this.sousTitre,
    this.extrait,
    this.date,
  });
}

class DepotRecherche {
  final BaseDonnees _base;
  DepotRecherche(this._base);

  /// Recherche transversale dans contacts, rencontres, suivis et événements.
  Future<List<ResultatRecherche>> rechercher(String query) async {
    final q = query.trim();
    if (q.isEmpty) return [];
    final pattern = '%$q%';

    final resultats = <ResultatRecherche>[];

    // ─────────────────────────────────────────────
    // 1. CONTACTS
    // ─────────────────────────────────────────────
    final contacts = await (_base.select(_base.contacts)
          ..where((t) =>
              t.nomComplet.like(pattern) |
              t.profession.like(pattern) |
              t.organisation.like(pattern) |
              t.domaine.like(pattern) |
              t.competences.like(pattern) |
              t.notes.like(pattern) |
              t.email.like(pattern) |
              t.telephone.like(pattern) |
              t.whatsapp.like(pattern) |
              t.telegram.like(pattern)))
        .get();

    for (final c in contacts) {
      resultats.add(ResultatRecherche(
        type: 'contact',
        id: c.id,
        titre: c.nomComplet,
        sousTitre: [c.profession, c.organisation]
            .where((s) => s.isNotEmpty)
            .join(' · '),
        extrait: c.notes.isNotEmpty ? c.notes : null,
        date: c.creeLe,
      ));
    }

    // ─────────────────────────────────────────────
    // 2. RENCONTRES (jointure contact)
    // ─────────────────────────────────────────────
    final rencontresQuery = _base.select(_base.rencontres).join([
      innerJoin(_base.contacts,
          _base.contacts.id.equalsExp(_base.rencontres.contactId)),
    ])..where(
        _base.rencontres.contexte.like(pattern) |
        _base.rencontres.sujets.like(pattern) |
        _base.rencontres.lieu.like(pattern) |
        _base.rencontres.notes.like(pattern) |
        _base.rencontres.prochaineAction.like(pattern) |
        _base.contacts.nomComplet.like(pattern),
      );

    final rencontres = await rencontresQuery.get();
    for (final row in rencontres) {
      final rencontre = row.readTable(_base.rencontres);
      final contact = row.readTable(_base.contacts);
      resultats.add(ResultatRecherche(
        type: 'rencontre',
        id: rencontre.id,
        parentId: contact.id,
        titre: contact.nomComplet,
        sousTitre: rencontre.contexte.isNotEmpty
            ? rencontre.contexte
            : 'Rencontre',
        extrait: rencontre.sujets.isNotEmpty
            ? 'Sujets : ${rencontre.sujets}'
            : null,
        date: rencontre.dateHeure,
      ));
    }

    // ─────────────────────────────────────────────
    // 3. SUIVIS (jointure contact) — ✨ NOUVEAU
    // ─────────────────────────────────────────────
    final suivisQuery = _base.select(_base.suivis).join([
      innerJoin(_base.contacts,
          _base.contacts.id.equalsExp(_base.suivis.contactId)),
    ])..where(
        _base.suivis.libelle.like(pattern) |
        _base.suivis.notes.like(pattern) |
        _base.contacts.nomComplet.like(pattern),
      );

    final suivis = await suivisQuery.get();
    for (final row in suivis) {
      final suivi = row.readTable(_base.suivis);
      final contact = row.readTable(_base.contacts);
      resultats.add(ResultatRecherche(
        type: 'suivi',
        id: suivi.id,
        parentId: contact.id,
        titre: contact.nomComplet,
        sousTitre: suivi.libelle,
        extrait: suivi.notes.isNotEmpty ? suivi.notes : null,
        date: suivi.echeance ?? suivi.creeLe,
      ));
    }

    // ─────────────────────────────────────────────
    // 4. ÉVÉNEMENTS
    // ─────────────────────────────────────────────
    final evenements = await (_base.select(_base.evenements)
          ..where((t) =>
              t.titre.like(pattern) |
              t.description.like(pattern) |
              t.lieu.like(pattern) |
              t.notes.like(pattern)))
        .get();

    for (final e in evenements) {
      resultats.add(ResultatRecherche(
        type: 'evenement',
        id: e.id,
        titre: e.titre,
        sousTitre: e.lieu.isNotEmpty ? e.lieu : e.categorie,
        extrait: e.description.isNotEmpty ? e.description : null,
        date: e.dateDebut,
      ));
    }

    // Tri par date décroissante
    resultats.sort((a, b) {
      if (a.date == null) return 1;
      if (b.date == null) return -1;
      return b.date!.compareTo(a.date!);
    });

    return resultats;
  }
}