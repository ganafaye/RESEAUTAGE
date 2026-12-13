import 'package:drift/drift.dart';
import '../base_donnees.dart';

class DonneesAccueil {
  final int nombreContacts;
  final int nombreEvenementsAVenir;
  final Evenement? prochainEvenement;
  final List<ActiviteRecente> activites;

  DonneesAccueil({
    required this.nombreContacts,
    required this.nombreEvenementsAVenir,
    this.prochainEvenement,
    required this.activites,
  });
}

class ActiviteRecente {
  final String titre;
  final String sousTitre;
  final String temps;
  final String type; // 'contact', 'rencontre', 'relance', 'evenement'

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

  /// Insère des données de démo si la base est vide (1 seule fois).
  Future<void> initialiserDemo() async {
    final eventsCount = await _base.select(_base.evenements).get();
    if (eventsCount.isNotEmpty) return;

    final now = DateTime.now();

    // ---- Événements ----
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

    // ---- Contacts ----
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

    // ---- Rencontres ----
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

    // ---- Suivis ----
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

    // 1. Contacts
    final contacts = await _base.select(_base.contacts).get();

    // 2. Prochain événement
    final prochainsEvents = await (_base.select(_base.evenements)
          ..where((t) => t.dateDebut.isBiggerOrEqualValue(now))
          ..orderBy([(t) => OrderingTerm.asc(t.dateDebut)])
          ..limit(1))
        .get();
    final prochainEvenement =
        prochainsEvents.isNotEmpty ? prochainsEvents.first : null;

    // 3. Nombre d'événements à venir
    final eventsAVenir = await (_base.select(_base.evenements)
          ..where((t) => t.dateDebut.isBiggerOrEqualValue(now)))
        .get();

    // 4. Activités récentes (4 items max)
    final activites = <ActiviteRecente>[];

    // Dernier contact ajouté
    final derniersContacts = await (_base.select(_base.contacts)
          ..orderBy([(t) => OrderingTerm.desc(t.creeLe)])
          ..limit(1))
        .get();
    if (derniersContacts.isNotEmpty) {
      final c = derniersContacts.first;
      activites.add(ActiviteRecente(
        titre: 'Nouveau contact ajouté',
        sousTitre: '${c.nomComplet} · ${c.organisation}',
        temps: '14:20',
        type: 'contact',
      ));
    }

    // Dernière rencontre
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
        temps: 'Hier',
        type: 'rencontre',
      ));
    }

    // Dernier suivi en attente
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
        temps: '09 déc.',
        type: 'relance',
      ));
    }

    // Prochain événement
    if (prochainEvenement != null) {
      final joursRestants =
          prochainEvenement.dateDebut.difference(now).inDays;
      activites.add(ActiviteRecente(
        titre: 'Événement à venir',
        sousTitre: '${prochainEvenement.titre} · J-$joursRestants',
        temps: '18 déc.',
        type: 'evenement',
      ));
    }

    return DonneesAccueil(
      nombreContacts: contacts.length,
      nombreEvenementsAVenir: eventsAVenir.length,
      prochainEvenement: prochainEvenement,
      activites: activites,
    );
  }
}