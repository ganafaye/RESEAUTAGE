import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import '../base_donnees.dart';

class DonneesAccueil {
  final int nombreContacts;
  final int nombreEvenementsAVenir;
  final List<Evenement> prochainsEvenements;
  final List<ActiviteRecente> activites;

  DonneesAccueil({
    required this.nombreContacts,
    required this.nombreEvenementsAVenir,
    required this.prochainsEvenements,
    required this.activites,
  });

  /// Getter de rétro-compatibilité (premier événement, ou null).
  Evenement? get prochainEvenement =>
      prochainsEvenements.isNotEmpty ? prochainsEvenements.first : null;
}

class ActiviteRecente {
  final String titre;
  final String sousTitre;
  final String temps;
  final String type;

  ActiviteRecente({
    required this.titre,
    required this.sousTitre,
    required this.temps,
    required this.type,
  });
}

class DepotAccueil {
  final BaseDonnees _base;
  DepotAccueil(this._base);

  Future<void> initialiserDemo() async {
    final eventsCount = await _base.select(_base.evenements).get();
    if (eventsCount.isNotEmpty) return;

    final now = DateTime.now();

    await _base.into(_base.evenements).insert(EvenementsCompanion.insert(
          titre: 'SIPEN 2026',
          dateDebut: DateTime(2026, 12, 18, 9, 0),
          dateFin: DateTime(2026, 12, 18, 18, 0),
          lieu: const Value('CICAD, Dakar'),
          description: const Value(
              'Salon International des Professionnels de l\'Économie Numérique'),
          categorie: const Value('Networking'),
        ));
    await _base.into(_base.evenements).insert(EvenementsCompanion.insert(
          titre: 'Atelier Dev Logiciel',
          dateDebut: now.add(const Duration(days: 1, hours: 10)),
          dateFin: now.add(const Duration(days: 1, hours: 12)),
          lieu: const Value('UADB Bambey'),
          categorie: const Value('Académique'),
        ));
    await _base.into(_base.evenements).insert(EvenementsCompanion.insert(
          titre: 'Café avec Mamadou Diop',
          dateDebut: now.add(const Duration(days: 2, hours: 15)),
          dateFin: now.add(const Duration(days: 2, hours: 16)),
          lieu: const Value('Dakar'),
          categorie: const Value('Personnel'),
        ));
    await _base.into(_base.evenements).insert(EvenementsCompanion.insert(
          titre: 'Conférence sur l\'IA',
          dateDebut: now.add(const Duration(days: 3, hours: 9)),
          dateFin: now.add(const Duration(days: 3, hours: 17)),
          lieu: const Value('Dakar'),
          categorie: const Value('Professionnel'),
        ));

    final c1 = await _base.into(_base.contacts).insert(ContactsCompanion.insert(
          nomComplet: 'Aïssatou Ndiaye',
          profession: const Value('Développeuse Full Stack'),
          organisation: const Value('Teranga Tech'),
          creeLe: Value(now.subtract(const Duration(hours: 2))),
        ));
    final c2 = await _base.into(_base.contacts).insert(ContactsCompanion.insert(
          nomComplet: 'Mamadou Diop',
          profession: const Value('Entrepreneur · Fondateur'),
          organisation: const Value('SunuLabs'),
          creeLe: Value(now.subtract(const Duration(days: 1))),
        ));
    final c3 = await _base.into(_base.contacts).insert(ContactsCompanion.insert(
          nomComplet: 'Fatou Sarr',
          profession: const Value('Data Analyst'),
          organisation: const Value('Baobab Data'),
          creeLe: Value(now.subtract(const Duration(days: 2))),
        ));
    await _base.into(_base.contacts).insert(ContactsCompanion.insert(
          nomComplet: 'Ibrahima Diallo',
          profession: const Value('Responsable technique'),
          organisation: const Value('Kauris Pay'),
          creeLe: Value(now.subtract(const Duration(days: 3))),
        ));

    await _base.into(_base.rencontres).insert(RencontresCompanion.insert(
          contactId: c1,
          dateHeure: now.subtract(const Duration(hours: 3)),
          contexte: const Value('Forum UADB'),
          sujets: const Value('Flutter & IA'),
        ));
    await _base.into(_base.rencontres).insert(RencontresCompanion.insert(
          contactId: c2,
          dateHeure: now.subtract(const Duration(days: 1)),
          contexte: const Value('Forum Dakar'),
          sujets: const Value('Entrepreneuriat numérique'),
        ));
    await _base.into(_base.rencontres).insert(RencontresCompanion.insert(
          contactId: c3,
          dateHeure: now.subtract(const Duration(days: 2)),
          contexte: const Value('Atelier Data'),
          sujets: const Value('Data Engineering'),
        ));

    await _base.into(_base.suivis).insert(SuivisCompanion.insert(
          contactId: c3,
          libelle: 'Partage dataset IA',
          echeance: Value(now.add(const Duration(days: 2))),
        ));
    await _base.into(_base.suivis).insert(SuivisCompanion.insert(
          contactId: c1,
          libelle: 'Relance proposition',
          echeance: Value(now.add(const Duration(days: 5))),
        ));
  }

  Future<DonneesAccueil> chargerTableauDeBord() async {
    final now = DateTime.now();

    final contacts = await _base.select(_base.contacts).get();

    // ✨ Jusqu'à 5 prochains événements (pour le carrousel)
    final prochainsEvents = await (_base.select(_base.evenements)
          ..where((t) => t.dateDebut.isBiggerOrEqualValue(now))
          ..orderBy([(t) => OrderingTerm.asc(t.dateDebut)])
          ..limit(5))
        .get();

    final eventsAVenir = await (_base.select(_base.evenements)
          ..where((t) => t.dateDebut.isBiggerOrEqualValue(now)))
        .get();

    final activites = <ActiviteRecente>[];

    final derniersContacts = await (_base.select(_base.contacts)
          ..orderBy([(t) => OrderingTerm.desc(t.creeLe)])
          ..limit(1))
        .get();
    if (derniersContacts.isNotEmpty) {
      final c = derniersContacts.first;
      activites.add(ActiviteRecente(
        titre: 'Nouveau contact ajouté',
        sousTitre: '${c.nomComplet} · ${c.organisation}',
        temps: _formaterTemps(c.creeLe),
        type: 'contact',
      ));
    }

    final dernieresRencontres = await (_base.select(_base.rencontres)
          ..orderBy([(t) => OrderingTerm.desc(t.dateHeure)])
          ..limit(1))
        .get();
    if (dernieresRencontres.isNotEmpty) {
      final r = dernieresRencontres.first;
      final contact = await (_base.select(_base.contacts)
            ..where((t) => t.id.equals(r.contactId)))
          .getSingle();
      activites.add(ActiviteRecente(
        titre: 'Rencontre enregistrée',
        sousTitre: '${contact.nomComplet} · ${r.contexte}',
        temps: _formaterTemps(r.dateHeure),
        type: 'rencontre',
      ));
    }

    final suivis = await (_base.select(_base.suivis)
          ..where((t) => t.statut.equals('en_attente'))
          ..limit(1))
        .get();
    if (suivis.isNotEmpty) {
      final s = suivis.first;
      final contact = await (_base.select(_base.contacts)
            ..where((t) => t.id.equals(s.contactId)))
          .getSingle();
      activites.add(ActiviteRecente(
        titre: 'Relance en attente',
        sousTitre: '${contact.nomComplet} · ${s.libelle}',
        temps: _formaterTemps(s.echeance ?? s.creeLe),
        type: 'relance',
      ));
    }

    if (prochainsEvents.isNotEmpty) {
      final prochainEvenement = prochainsEvents.first;
      final joursRestants = prochainEvenement.dateDebut.difference(now).inDays;
      activites.add(ActiviteRecente(
        titre: 'Événement à venir',
        sousTitre: '${prochainEvenement.titre} · J-$joursRestants',
        temps: _formaterTemps(prochainEvenement.dateDebut),
        type: 'evenement',
      ));
    }

    return DonneesAccueil(
      nombreContacts: contacts.length,
      nombreEvenementsAVenir: eventsAVenir.length,
      prochainsEvenements: prochainsEvents,
      activites: activites,
    );
  }

  /// Formate une date selon sa proximité avec maintenant.
  String _formaterTemps(DateTime date) {
    final maintenant = DateTime.now();
    final aujourdhui =
        DateTime(maintenant.year, maintenant.month, maintenant.day);
    final jour = DateTime(date.year, date.month, date.day);
    final diffJours = jour.difference(aujourdhui).inDays;

    if (diffJours == 0) {
      return DateFormat('HH:mm').format(date);
    } else if (diffJours == -1) {
      return 'Hier';
    } else if (diffJours == 1) {
      return 'Demain';
    } else if (diffJours > -7 && diffJours < 7) {
      return DateFormat('EEE.', 'fr_FR').format(date);
    } else if (date.year == maintenant.year) {
      return DateFormat('dd MMM.', 'fr_FR').format(date);
    } else {
      return DateFormat('dd MMM. yy', 'fr_FR').format(date);
    }
  }
}