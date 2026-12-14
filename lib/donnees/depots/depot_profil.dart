import 'package:drift/drift.dart';
import '../base_donnees.dart';

class DepotProfil {
  final BaseDonnees _base;
  DepotProfil(this._base);

  /// Garde en mémoire le Future d'initialisation pour éviter que 2 appels
  /// simultanés (race condition) créent chacun un profil.
  Future<Profil>? _initialisationEnCours;

  /// Récupère (ou crée au premier lancement) le profil + ses ressources par défaut.
  /// Verrouillé pour éviter les créations multiples en cas d'appel concurrent.
  Future<Profil> obtenirOuCreerProfil() {
    return _initialisationEnCours ??=
        _doObtenirOuCreer().whenComplete(() {
      _initialisationEnCours = null;
    });
  }

  Future<Profil> _doObtenirOuCreer() async {
    // Sécurité : ne récupère qu'un seul profil, même si par erreur la base en contient plusieurs.
    final profils =
        await (_base.select(_base.profils)..limit(1)).get();

    if (profils.isNotEmpty) {
      return profils.first;
    }

    // Aucun profil → on le crée
    final id = await _base.into(_base.profils).insert(
          ProfilsCompanion.insert(
            nomComplet: const Value('Gana FAYE'),
            titre:
                const Value('Étudiant en Master 2 Systèmes d\'Information'),
            organisation:
                const Value('Université Alioune Diop de Bambey'),
            email: const Value('gana.faye@uadb.sn'),
            telephone: const Value('+221 77 000 00 00'),
            bio: const Value(
                'Intéressé par le développement logiciel, les systèmes intelligents et les nouvelles technologies. Passionné par la conception de solutions numériques utiles et innovantes.'),
          ),
        );
    await _seedRessourcesParDefaut(id);
    return (_base.select(_base.profils)..where((t) => t.id.equals(id)))
        .getSingle();
  }

  Future<void> _seedRessourcesParDefaut(int profilId) async {
    final ressources = <RessourcesCompanion>[
      // Compétences
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'Développement logiciel',
          type: 'competence'),
      RessourcesCompanion.insert(
          profilId: profilId, titre: 'Flutter', type: 'competence'),
      RessourcesCompanion.insert(
          profilId: profilId, titre: 'Python', type: 'competence'),
      RessourcesCompanion.insert(
          profilId: profilId, titre: 'Java', type: 'competence'),
      RessourcesCompanion.insert(
          profilId: profilId, titre: 'Spring Boot', type: 'competence'),
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'Intelligence artificielle',
          type: 'competence'),
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'Data Engineering',
          type: 'competence'),
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'Bases de données',
          type: 'competence'),
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'Architecture logicielle',
          type: 'competence'),
      // Liens
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'LinkedIn',
          description: const Value('linkedin.com/in/gana-faye-uadb'),
          type: 'lien'),
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'GitHub',
          description: const Value('github.com/ganafaye-dev'),
          type: 'lien'),
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'X · Instagram · Facebook',
          description: const Value('@ganafaye.si'),
          type: 'lien'),
      // Ressources pro
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'CV PDF',
          description: const Value('Mise à jour déc. 2026'),
          type: 'cv'),
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'Portfolio',
          description: const Value('6 projets présentés'),
          type: 'portfolio'),
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'Projets M2 SI',
          description: const Value('IA & Data UADB'),
          type: 'projet'),
      RessourcesCompanion.insert(
          profilId: profilId,
          titre: 'Certifications',
          description: const Value('Flutter & Cloud'),
          type: 'certification'),
    ];
    await _base.batch((b) => b.insertAll(_base.ressources, ressources));
  }

  /// Stream du profil. `limit(1)` protège contre les doublons en base
  /// (sinon `watchSingleOrNull()` planterait avec "Expected exactly one element").
  Stream<Profil?> ecouterProfil() {
    return (_base.select(_base.profils)..limit(1)).watchSingleOrNull();
  }

  Stream<List<Ressource>> ecouterToutesRessources(int profilId) {
    return (_base.select(_base.ressources)
          ..where((t) => t.profilId.equals(profilId))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .watch();
  }

  Future<void> mettreAJour(Profil profil) async {
    await _base.update(_base.profils).replace(profil);
  }

   // ───────────────────────────────────────────────
  // CRUD RESSOURCES
  // ───────────────────────────────────────────────

  /// Ajoute une ressource (compétence, lien, cv, etc.).
  Future<int> ajouterRessource(RessourcesCompanion ressource) {
    return _base.into(_base.ressources).insert(ressource);
  }

  /// Met à jour une ressource existante.
  Future<void> mettreAJourRessource(Ressource ressource) {
    return _base.update(_base.ressources).replace(ressource);
  }

  /// Supprime une ressource par son id.
  Future<void> supprimerRessource(int id) {
    return (_base.delete(_base.ressources)..where((t) => t.id.equals(id))).go();
  }

  /// Récupère le profil actuel (pour l'id dans les ressources).
  Future<Profil> obtenirProfilCourant() async {
    final profils = await (_base.select(_base.profils)..limit(1)).get();
    return profils.first;
  }

    // ───────────────────────────────────────────────
  // MISE À JOUR INFOS PROFIL (depuis l'inscription)
  // ───────────────────────────────────────────────

  /// Met à jour les infos principales du profil (nom, titre, org, email).
  Future<void> mettreAJourInfosProfil({
    required String nomComplet,
    required String titre,
    required String organisation,
    required String email,
  }) async {
    final profil = await obtenirOuCreerProfil();
    await _base.update(_base.profils).replace(profil.copyWith(
      nomComplet: nomComplet,
      titre: titre,
      organisation: organisation,
      email: email,
      modifieLe: DateTime.now(),
    ));
  }

  /// Vérifie si un profil existe avec cet email.
  Future<bool> emailExiste(String email) async {
    final profils = await (_base.select(_base.profils)
          ..where((t) => t.email.equals(email.trim())))
        .get();
    return profils.isNotEmpty;
  }
}
