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
import '../../fonctionnalites/contacts/ecrans/ecran_edition_contact.dart';
import '../../fonctionnalites/rencontres/ecrans/ecran_rencontres.dart';
import '../../fonctionnalites/rencontres/ecrans/ecran_nouvelle_rencontre.dart';
import '../../fonctionnalites/rencontres/ecrans/ecran_edition_rencontre.dart';
import '../../fonctionnalites/scanner/ecrans/ecran_scanner.dart';
import '../../fonctionnalites/agenda/ecrans/ecran_agenda.dart';
import '../../fonctionnalites/agenda/ecrans/ecran_creation_evenement.dart';
import '../../fonctionnalites/agenda/ecrans/ecran_detail_evenement.dart';
import '../../fonctionnalites/agenda/ecrans/ecran_edition_evenement.dart'; // ✨ AJOUT
import '../../fonctionnalites/profil/ecrans/ecran_profil.dart';
import '../../fonctionnalites/profil/ecrans/ecran_profil_qr.dart';
import '../../fonctionnalites/suivis/ecrans/ecran_suivis.dart';
import '../../fonctionnalites/suivis/ecrans/ecran_nouveau_suivi.dart';
import '../../fonctionnalites/recherche/ecrans/ecran_recherche.dart';
import '../../fonctionnalites/notifications/ecrans/ecran_notifications.dart';
import '../composants/barre_navigation_app.dart';

class RouteurApp {
  RouteurApp._();

  // ===== Hors Shell (plein écran) =====
  static const String splash = '/';
  static const String bienvenue = '/bienvenue';
  static const String onboardingIdentite = '/onboarding-identite';
  static const String onboardingReseau = '/onboarding-reseau';
  static const String onboardingAgenda = '/onboarding-agenda';
  static const String onboardingCommencer = '/onboarding-commencer';
  static const String connexion = '/connexion';
  static const String inscription = '/inscription';
  static const String profilQr = '/profil/qr';

  // ===== Dans le Shell (bottom nav) =====
  static const String accueil = '/accueil';
  static const String reseau = '/reseau';
  static const String ajoutContact = '/contact/nouveau';
  static const String detailContact = '/contact';
  static const String scanner = '/scanner';
  static const String agenda = '/agenda';
  static const String agendaNouveau = '/agenda/nouveau';
  static const String agendaDetail = '/agenda';
  static const String editionEvenement = '/agenda'; // ✨ AJOUT
  static const String profil = '/profil';
  static const String notifications = '/notifications';
  static const String rencontres = '/rencontres';
  static const String nouvelleRencontre = '/rencontre/nouvelle';
  static const String editionRencontre = '/rencontre';
  static const String suivis = '/suivis';
  static const String nouveauSuivi = '/suivi/nouveau';
  static const String recherche = '/recherche';

  static final GoRouter routeur = GoRouter(
    initialLocation: splash,
    routes: [
      // ─────────────────────────────────────────────
      // ÉCRANS PLEIN ÉCRAN (hors bottom nav)
      // ─────────────────────────────────────────────
      GoRoute(path: splash, builder: (_, __) => const EcranSplash()),
      GoRoute(path: bienvenue, builder: (_, __) => const EcranBienvenue()),
      GoRoute(
        path: onboardingIdentite,
        builder: (_, __) => const EcranOnboardingIdentite(),
      ),
      GoRoute(
        path: onboardingReseau,
        builder: (_, __) => const EcranOnboardingReseau(),
      ),
      GoRoute(
        path: onboardingAgenda,
        builder: (_, __) => const EcranOnboardingAgenda(),
      ),
      GoRoute(
        path: onboardingCommencer,
        builder: (_, __) => const EcranOnboardingCommencer(),
      ),
      GoRoute(path: connexion, builder: (_, __) => const EcranConnexion()),
      GoRoute(path: inscription, builder: (_, __) => const EcranInscription()),
      GoRoute(path: profilQr, builder: (_, __) => const EcranProfilQr()),

      // ─────────────────────────────────────────────
      // SHELL (avec bottom nav)
      // ─────────────────────────────────────────────
      ShellRoute(
        builder: (context, state, child) => BarreNavigationApp(enfant: child),
        routes: [
          // Tab 0 : Accueil
          GoRoute(path: accueil, builder: (_, __) => const EcranAccueil()),

          // Tab 1 : Réseau + Contacts
          GoRoute(path: reseau, builder: (_, __) => const EcranMonReseau()),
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
            path: '$detailContact/:id/edition',
            builder: (context, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
              return EcranEditionContact(contactId: id);
            },
          ),

          // Tab 2 : Scanner
          GoRoute(path: scanner, builder: (_, __) => const EcranScanner()),

          // Tab 3 : Agenda + Événements
          GoRoute(path: agenda, builder: (_, __) => const EcranAgenda()),
          GoRoute(
            path: agendaNouveau,
            builder: (context, state) => EcranCreationEvenement(
              dateInitiale: state.extra is DateTime
                  ? state.extra as DateTime
                  : null,
            ),
          ),
          // ✨ NOUVEAU : Édition événement (AVANT le détail pour priorité)
          GoRoute(
            path: '$editionEvenement/:id/edition',
            builder: (context, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
              return EcranEditionEvenement(evenementId: id);
            },
          ),
          GoRoute(
            path: '$agendaDetail/:id',
            builder: (context, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
              return EcranDetailEvenement(evenementId: id);
            },
          ),

          // Tab 4 : Profil
          GoRoute(path: profil, builder: (_, __) => const EcranProfil()),

          // Autres écrans accessibles depuis le Shell
          GoRoute(
            path: notifications,
            builder: (_, __) => const EcranNotifications(),
          ),
          GoRoute(
            path: rencontres,
            builder: (_, __) => const EcranRencontres(),
          ),
          GoRoute(
            path: nouvelleRencontre,
            builder: (_, __) => const EcranNouvelleRencontre(),
          ),
          GoRoute(
            path: '$editionRencontre/:id/edition',
            builder: (context, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
              return EcranEditionRencontre(rencontreId: id);
            },
          ),
          GoRoute(path: suivis, builder: (_, __) => const EcranSuivis()),
          GoRoute(
            path: nouveauSuivi,
            builder: (_, __) => const EcranNouveauSuivi(),
          ),
          GoRoute(path: recherche, builder: (_, __) => const EcranRecherche()),
        ],
      ),
    ],
    errorBuilder: (context, state) => const EcranBienvenue(),
  );
}