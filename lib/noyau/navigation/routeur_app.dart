import 'package:go_router/go_router.dart';

import '../../fonctionnalites/demarrage/ecrans/ecran_splash.dart';
import '../../fonctionnalites/accueil/ecrans/ecran_accueil.dart';
import '../../fonctionnalites/contacts/ecrans/ecran_mon_reseau.dart';
import '../../fonctionnalites/scanner/ecrans/ecran_scanner.dart';
import '../../fonctionnalites/agenda/ecrans/ecran_agenda.dart';
import '../../fonctionnalites/profil/ecrans/ecran_profil.dart';
import '../composants/barre_navigation_app.dart';

class RouteurApp {
  RouteurApp._();

  // Chemins
  static const String splash = '/';
  static const String accueil = '/accueil';
  static const String reseau = '/reseau';
  static const String scanner = '/scanner';
  static const String agenda = '/agenda';
  static const String profil = '/profil';

  static final GoRouter routeur = GoRouter(
    initialLocation: splash,
    routes: [
      // Splash hors shell (plein écran)
      GoRoute(
        path: splash,
        builder: (_, __) => const EcranSplash(),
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
            path: scanner,
            builder: (_, __) => const EcranScanner(),
          ),
          GoRoute(
            path: agenda,
            builder: (_, __) => const EcranAgenda(),
          ),
          GoRoute(
            path: profil,
            builder: (_, __) => const EcranProfil(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => const EcranSplash(),
  );
}