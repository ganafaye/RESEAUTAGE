import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../donnees/base_donnees_provider.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../suivis/controleurs/controleur_suivis.dart';

class EcranSplash extends ConsumerStatefulWidget {
  const EcranSplash({super.key});

  @override
  ConsumerState<EcranSplash> createState() => _EcranSplashState();
}

class _EcranSplashState extends ConsumerState<EcranSplash> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _initialiser();
  }

  Future<void> _initialiser() async {
    try {
      ref.read(baseDonneesProvider);
      await synchroniserNotificationsSuivis(ref: ref);
      await Future.delayed(const Duration(milliseconds: 1600));
    } catch (_) {
      // Ignore les erreurs de préchauffage
    }

    if (!mounted) return;

    final prefs = ref.read(preferencesAppProvider);
    final destination = prefs.onboardingVu
        ? RouteurApp.accueil
        : RouteurApp.bienvenue;

    context.go(destination);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CouleursApp.bleuNuit,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(EspacementsApp.pageMargin),
          child: Column(
            children: [
              // ─────────────────────────────
              // HAUT : sur-titre
              // ─────────────────────────────
              const SizedBox(height: EspacementsApp.gutterLg),
              Text(
                'INITIALISATION LOCALE',
                style: TypographieApp.surTitre(CouleursApp.ivoire)
                    .copyWith(color: CouleursApp.ivoire.withValues(alpha: 0.6)),
              ).animate().fadeIn(duration: 400.ms),

              // ─────────────────────────────
              // MILIEU : parfaitement centré
              // ─────────────────────────────
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          color: CouleursApp.vertElectrique,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Icon(
                          Icons.hub_outlined,
                          size: 48,
                          color: CouleursApp.bleuNuit,
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 500.ms)
                          .scaleXY(
                            begin: 0.6,
                            end: 1.0,
                            curve: Curves.easeOutBack,
                          ),
                      const SizedBox(height: EspacementsApp.gutterLg),
                      // Titre
                      Text(
                        'RESEAUTAGE',
                        style:
                            TypographieApp.displayLgMobile(CouleursApp.blanc)
                                .copyWith(letterSpacing: -0.5),
                      ).animate(delay: 200.ms).fadeIn(duration: 500.ms),
                      const SizedBox(height: EspacementsApp.gutterSm),
                      // ✨ 8px au lieu de 4px → meilleure respiration
                      Text(
                        'Chaque rencontre compte.',
                        style:
                            TypographieApp.bodyMd(CouleursApp.vertElectrique),
                      ).animate(delay: 350.ms).fadeIn(duration: 500.ms),
                    ],
                  ),
                ),
              ),

              // ─────────────────────────────
              // BAS : indicateur + label
              // ─────────────────────────────
              Container(
                width: 40,
                height: 3,
                decoration: BoxDecoration(
                  color: CouleursApp.vertElectrique,
                  borderRadius: BorderRadius.circular(2),
                ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms)
                  .scaleX(begin: 0, end: 1, curve: Curves.easeOutCubic),
              const SizedBox(height: EspacementsApp.gutterSm),
              Text(
                'GANA-FAYE · 2026',
                style: TypographieApp.labelSm(CouleursApp.ivoire).copyWith(
                  color: CouleursApp.ivoire.withValues(alpha: 0.5),
                  letterSpacing: 2,
                ),
              ).animate(delay: 300.ms).fadeIn(duration: 600.ms),
              const SizedBox(height: EspacementsApp.gutterLg),
            ],
          ),
        ),
      ),
    );
  }
}