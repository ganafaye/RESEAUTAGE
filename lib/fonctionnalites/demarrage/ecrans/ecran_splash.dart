import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';

class EcranSplash extends StatefulWidget {
  const EcranSplash({super.key});

  @override
  State<EcranSplash> createState() => _EcranSplashState();
}

class _EcranSplashState extends State<EcranSplash> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1600), () {
      if (!mounted) return;
      // ✅ CORRIGÉ : redirige vers Bienvenue (début de l'onboarding)
      context.go(RouteurApp.bienvenue);
    });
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
              const SizedBox(height: EspacementsApp.gutterLg),
              Text(
                'INITIALISATION LOCALE',
                style: TypographieApp.surTitre(CouleursApp.ivoire)
                    .copyWith(color: CouleursApp.ivoire.withValues(alpha: 0.6)),
              ),
              const Spacer(),
              // Logo tri-nœud stylisé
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
              ),
              const SizedBox(height: EspacementsApp.gutterLg),
              Text(
                'RESEAUTAGE',
                style: TypographieApp.displayLgMobile(CouleursApp.blanc)
                    .copyWith(letterSpacing: -0.5),
              ),
              const SizedBox(height: EspacementsApp.gutterXs),
              Text(
                'Chaque rencontre compte.',
                style: TypographieApp.bodyMd(CouleursApp.vertElectrique),
              ),
              const Spacer(),
              // Indicateur fin
              Container(
                width: 40,
                height: 3,
                decoration: BoxDecoration(
                  color: CouleursApp.vertElectrique,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: EspacementsApp.gutterSm),
              Text(
                'OFFLINE-FIRST · FLUTTER',
                style: TypographieApp.labelSm(CouleursApp.ivoire).copyWith(
                  color: CouleursApp.ivoire.withValues(alpha: 0.5),
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: EspacementsApp.gutterLg),
            ],
          ),
        ),
      ),
    );
  }
}