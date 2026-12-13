import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../navigation/routeur_app.dart';
import '../theme/couleurs_app.dart';
import '../theme/typographie_app.dart';

class BarreNavigationApp extends StatelessWidget {
  final Widget enfant;
  const BarreNavigationApp({super.key, required this.enfant});

  int _indexPour(String location) {
    if (location.startsWith(RouteurApp.reseau)) return 1;
    if (location.startsWith(RouteurApp.scanner)) return 2;
    if (location.startsWith(RouteurApp.agenda)) return 3;
    if (location.startsWith(RouteurApp.profil)) return 4;
    return 0;
  }

  void _aller(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go(RouteurApp.accueil); // ✅ CORRIGÉ (était bienvenue)
        break;
      case 1:
        context.go(RouteurApp.reseau);
        break;
      case 2:
        context.go(RouteurApp.scanner);
        break;
      case 3:
        context.go(RouteurApp.agenda);
        break;
      case 4:
        context.go(RouteurApp.profil);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final index = _indexPour(location);

    return Scaffold(
      extendBody: true,
      body: enfant,
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 4),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 12,
            top: 28,
          ),
          child: SizedBox(
            height: 64,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Barre principale (pill blanche + ombre dure)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: CouleursApp.blanc,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: CouleursApp.bleuNuit, width: 2),
                      boxShadow: const [
                        BoxShadow(
                          color: CouleursApp.bleuNuit,
                          offset: Offset(4, 4),
                          blurRadius: 0,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        _onglet(0, 'Accueil', Icons.home, index, context),
                        _onglet(1, 'Réseau', Icons.people, index, context),
                        _ongletScanner(context),
                        _onglet(3, 'Agenda', Icons.calendar_month, index, context),
                        _onglet(4, 'Profil', Icons.person, index, context),
                      ],
                    ),
                  ),
                ),
                // Bouton Scanner flottant
                Positioned(
                  top: -28,
                  left: 0,
                  right: 0,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: _boutonScanner(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _onglet(
    int i,
    String libelle,
    IconData icone,
    int index,
    BuildContext context,
  ) {
    final actif = index == i;
    final couleurIcone = actif ? CouleursApp.bleuNuit : CouleursApp.grisBleute;
    final couleurTexte = actif ? CouleursApp.bleuNuit : CouleursApp.muted;

    return Expanded(
      child: GestureDetector(
        onTap: () => _aller(i, context),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone, size: 22, color: couleurIcone),
            const SizedBox(height: 2),
            Text(
              libelle,
              style: TypographieApp.labelSm(couleurTexte)
                  .copyWith(letterSpacing: 0.2),
            ),
          ],
        ),
      ),
    );
  }

  /// Onglet Scanner : réserve juste la place du label sous le bouton flottant.
  Widget _ongletScanner(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => _aller(2, context),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 22),
            const SizedBox(height: 2),
            Text(
              'Scanner',
              style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                  .copyWith(letterSpacing: 0.2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _boutonScanner(BuildContext context) {
    return GestureDetector(
      onTap: () => _aller(2, context),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: CouleursApp.vertElectrique,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: CouleursApp.bleuNuit, width: 2),
          boxShadow: const [
            BoxShadow(
              color: CouleursApp.bleuNuit,
              offset: Offset(3, 3),
              blurRadius: 0,
              spreadRadius: 0,
            ),
          ],
        ),
        child: const Icon(
          Icons.qr_code_scanner,
          color: CouleursApp.bleuNuit,
          size: 28,
        ),
      ),
    );
  }
}