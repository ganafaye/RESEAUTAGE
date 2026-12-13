import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../fonctionnalites/demarrage/ecrans/ecran_splash.dart';
import '../../fonctionnalites/demarrage/ecrans/ecran_bienvenue.dart';
import '../../fonctionnalites/demarrage/ecrans/ecran_onboarding_identite.dart';
import '../../fonctionnalites/demarrage/ecrans/ecran_onboarding_reseau.dart';
import '../../fonctionnalites/demarrage/ecrans/ecran_onboarding_agenda.dart';
import '../../fonctionnalites/demarrage/ecrans/ecran_onboarding_commencer.dart';
import '../../fonctionnalites/demarrage/ecrans/ecran_connexion.dart';
import '../../fonctionnalites/demarrage/ecrans/ecran_inscription.dart';
import '../../fonctionnalites/accueil/ecrans/ecran_accueil.dart';
import '../../fonctionnalites/contacts/ecrans/ecran_mon_reseau.dart';
import '../../fonctionnalites/contacts/ecrans/ecran_ajout_contact.dart';
import '../../fonctionnalites/contacts/ecrans/ecran_detail_contact.dart';
import '../../fonctionnalites/rencontres/ecrans/ecran_rencontres.dart';
import '../../fonctionnalites/rencontres/ecrans/ecran_nouvelle_rencontre.dart';
import '../../fonctionnalites/scanner/ecrans/ecran_scanner.dart';
import '../../fonctionnalites/agenda/ecrans/ecran_agenda.dart';
import '../../fonctionnalites/agenda/ecrans/ecran_creation_evenement.dart';
import '../../fonctionnalites/agenda/ecrans/ecran_detail_evenement.dart';
import '../../fonctionnalites/profil/ecrans/ecran_profil.dart';
import '../../fonctionnalites/profil/ecrans/ecran_profil_qr.dart';
import '../composants/barre_navigation_app.dart';
import '../../fonctionnalites/suivis/ecrans/ecran_suivis.dart';

class RouteurApp {
  RouteurApp._();

  // Chemins
  static const String splash = '/';
  static const String bienvenue = '/bienvenue';
  static const String onboardingIdentite = '/onboarding-identite';
  static const String onboardingReseau = '/onboarding-reseau';
  static const String onboardingAgenda = '/onboarding-agenda';
  static const String onboardingCommencer = '/onboarding-commencer';
  static const String connexion = '/connexion';
  static const String inscription = '/inscription';
  static const String profilQr = '/profil/qr';

  // Chemins principaux (Shell)
  static const String accueil = '/accueil';
  static const String reseau = '/reseau';
  static const String ajoutContact = '/contact/nouveau';
  static const String detailContact = '/contact';
  static const String scanner = '/scanner';
  static const String agenda = '/agenda';
  static const String agendaNouveau = '/agenda/nouveau'; // ✨ AJOUTÉ
  static const String agendaDetail = '/agenda'; // ✨ Base pour /agenda/:id
  static const String profil = '/profil';

  // Rencontres
  static const String rencontres = '/rencontres';
  static const String nouvelleRencontre = '/rencontre/nouvelle';

  // Chemins temporaires (modules à venir)
  static const String recherche = '/recherche';
  static const String suivis = '/suivis';

  static final GoRouter routeur = GoRouter(
    initialLocation: splash,
    routes: [
      // Splash
      GoRoute(
        path: splash,
        builder: (_, __) => const EcranSplash(),
      ),

      // Bienvenue
      GoRoute(
        path: bienvenue,
        builder: (_, __) => const EcranBienvenue(),
      ),

      // Onboarding 1/3 — Identité
      GoRoute(
        path: onboardingIdentite,
        builder: (_, __) => const EcranOnboardingIdentite(),
      ),

      // Onboarding 2/3 — Réseau
      GoRoute(
        path: onboardingReseau,
        builder: (_, __) => const EcranOnboardingReseau(),
      ),

      // Onboarding 3/3 — Agenda
      GoRoute(
        path: onboardingAgenda,
        builder: (_, __) => const EcranOnboardingAgenda(),
      ),

      // Onboarding — Commencer l'expérience
      GoRoute(
        path: onboardingCommencer,
        builder: (_, __) => const EcranOnboardingCommencer(),
      ),

      // Authentification — Connexion (00g)
      GoRoute(
        path: connexion,
        builder: (_, __) => const EcranConnexion(),
      ),

      // Authentification — Inscription (00h)
      GoRoute(
        path: inscription,
        builder: (_, __) => const EcranInscription(),
      ),

      // Partage QR — plein écran SANS bottom nav
      GoRoute(
        path: profilQr,
        builder: (_, __) => const EcranProfilQr(),
      ),
      // ✨ MODULE 8 — Suivis
      GoRoute(
        path: suivis,
        builder: (_, __) => const EcranSuivis(),
      ),

      // Shell avec bottom nav
      ShellRoute(
        builder: (context, state, child) => BarreNavigationApp(enfant: child),
        routes: [
          GoRoute(
            path: accueil,
            builder: (_, __) => const EcranAccueil(),
          ),
          GoRoute(
            path: reseau,
            builder: (_, __) => const EcranMonReseau(),
          ),
          GoRoute(
            path: ajoutContact,
            builder: (_, __) => const EcranAjoutContact(),
          ),
          GoRoute(
            path: '$detailContact/:id',
            builder: (context, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
              return EcranDetailContact(contactId: id);
            },
          ),
          GoRoute(
            path: scanner,
            builder: (_, __) => const EcranScanner(),
          ),
          GoRoute(
            path: agenda,
            builder: (_, __) => const EcranAgenda(),
          ),
          // ✨ MODULE 7 — Agenda : création et détail
          GoRoute(
            path: agendaNouveau,
            builder: (_, __) => const EcranCreationEvenement(),
          ),
          GoRoute(
            path: '$agendaDetail/:id',
            builder: (context, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
              return EcranDetailEvenement(evenementId: id);
            },
          ),
          GoRoute(
            path: profil,
            builder: (_, __) => const EcranProfil(),
          ),

          // MODULE 6 — Rencontres
          GoRoute(
            path: rencontres,
            builder: (_, __) => const EcranRencontres(),
          ),
          GoRoute(
            path: nouvelleRencontre,
            builder: (_, __) => const EcranNouvelleRencontre(),
          ),

          // --- ROUTES TEMPORAIRES (Modules 8 et 9) ---
          GoRoute(
            path: recherche,
            builder: (_, __) => const Scaffold(
                body: Center(child: Text('Recherche — Module 9'))),
          ),
          GoRoute(
            path: suivis,
            builder: (_, __) =>
                const Scaffold(body: Center(child: Text('Suivis — Module 8'))),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => const EcranBienvenue(),
  );
}
