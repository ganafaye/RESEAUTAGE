import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../navigation/routeur_app.dart';
import '../theme/couleurs_app.dart';
import '../theme/typographie_app.dart';

class BarreNavigationApp extends StatefulWidget {
  final Widget enfant;
  const BarreNavigationApp({super.key, required this.enfant});

  @override
  State<BarreNavigationApp> createState() => _BarreNavigationAppState();
}

class _BarreNavigationAppState extends State<BarreNavigationApp> {
  bool _barVisible = true;

  /// Seuil de vitesse pour considérer un swipe (pixels/seconde)
  static const double _seuilVitesse = 200;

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
        context.go(RouteurApp.accueil);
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

  void _toggleBar() {
    setState(() => _barVisible = !_barVisible);
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final index = _indexPour(location);

    return Scaffold(
      extendBody: true,
      body: widget.enfant,
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 4),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          height: _barVisible ? 104 : 56,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // ─────────────────────────────────
              // BARRE ANIMÉE + SWIPE DOWN
              // ─────────────────────────────────
              AnimatedPositioned(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                left: 0,
                right: 0,
                bottom: _barVisible ? 0 : -108,
                child: GestureDetector(
                  // ✨ Swipe down sur la barre → la masque
                  onVerticalDragEnd: (details) {
                    final velocity = details.primaryVelocity ?? 0;
                    if (velocity > _seuilVitesse && _barVisible) {
                      _toggleBar();
                    }
                  },
                  behavior: HitTestBehavior.opaque,
                  child: _buildBar(context, index),
                ),
              ),

              // ─────────────────────────────────
              // CHEVRON TOGGLE + SWIPE UP
              // ─────────────────────────────────
              AnimatedPositioned(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                bottom: _barVisible ? 76 : 12,
                right: 12,
                child: _chevronToggle(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // BARRE PRINCIPALE
  // ───────────────────────────────────────────────
  Widget _buildBar(BuildContext context, int index) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12, top: 28),
      child: SizedBox(
        height: 64,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Pill blanche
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
    );
  }

  // ───────────────────────────────────────────────
  // CHEVRON TOGGLE (avec Tap + Swipe vertical)
  // ───────────────────────────────────────────────
  Widget _chevronToggle() {
    return GestureDetector(
      // Tap = toggle simple
      onTap: _toggleBar,
      // Swipe vertical = direction naturelle du chevron
      onVerticalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity > _seuilVitesse && _barVisible) {
          // Swipe down sur le chevron (barre visible) → masquer
          _toggleBar();
        } else if (velocity < -_seuilVitesse && !_barVisible) {
          // Swipe up sur le chevron (barre masquée) → révéler
          _toggleBar();
        }
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: CouleursApp.bleuNuit,
          shape: BoxShape.circle,
          border: Border.all(color: CouleursApp.ivoire, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: CouleursApp.bleuNuit,
              offset: Offset(2, 2),
              blurRadius: 0,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Icon(
          _barVisible ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
          size: 18,
          color: CouleursApp.ivoire,
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ONGLETS
  // ───────────────────────────────────────────────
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