import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';

class EcranOnboardingIdentite extends ConsumerWidget {
  const EcranOnboardingIdentite({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: EspacementsApp.pageMargin,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _enTete(context, ref),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _CarteProfilDemo(),
                        const SizedBox(height: 24),
                        _titre(),
                        const SizedBox(height: 12),
                        _sousTitre(),
                      ],
                    ),
                  ),
                ),
              ),
              _boutonContinuer(context),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE : retour + progression + compteur + ignorer
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        _boutonRetour(context),
        const SizedBox(width: 12),
        Expanded(
          child: Row(
            children: [
              Expanded(child: _segmentProgression(actif: true)),
              const SizedBox(width: 6),
              Expanded(child: _segmentProgression(actif: false)),
              const SizedBox(width: 6),
              Expanded(child: _segmentProgression(actif: false)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          '1/3',
          style: TypographieApp.monoSm(CouleursApp.muted),
        ),
        const SizedBox(width: 12),
        TextButton(
          onPressed: () async {
            // ✨ Marquer l'onboarding comme vu avant de rediriger
            await ref.read(preferencesAppProvider).marquerOnboardingVu();
            if (context.mounted) context.go(RouteurApp.accueil);
          },
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            foregroundColor: CouleursApp.muted,
          ),
          child: Text(
            'Ignorer',
            style: TypographieApp.labelMd(CouleursApp.muted).copyWith(
              decoration: TextDecoration.underline,
              decorationColor: CouleursApp.muted,
            ),
          ),
        ),
      ],
    );
  }

  Widget _boutonRetour(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(RouteurApp.bienvenue),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          shape: BoxShape.circle,
          border: Border.all(color: CouleursApp.outline),
        ),
        child: const Icon(
          Icons.arrow_back,
          size: 16,
          color: CouleursApp.bleuNuit,
        ),
      ),
    );
  }

  Widget _segmentProgression({required bool actif}) {
    return Container(
      height: 8,
      decoration: BoxDecoration(
        color: actif ? CouleursApp.bleuNuit : CouleursApp.outline,
        borderRadius: BorderRadius.circular(EspacementsApp.rFull),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // CONTENU
  // ───────────────────────────────────────────────
  Widget _titre() {
    return Text(
      'Une identité. Tous vos liens professionnels.',
      style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)
          .copyWith(height: 1.15),
    );
  }

  Widget _sousTitre() {
    return Text(
      'Rassemblez votre profil, vos compétences, vos projets, votre CV et vos réseaux sociaux dans un seul espace.',
      style: TypographieApp.bodyLg(CouleursApp.muted).copyWith(height: 1.4),
    );
  }

  // ───────────────────────────────────────────────
  // BOUTON CONTINUER (avec ombre dure)
  // ───────────────────────────────────────────────
  Widget _boutonContinuer(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, right: 4, bottom: 4),
      child: SizedBox(
        height: 52,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Ombre dure
            Positioned.fill(
              child: Transform.translate(
                offset: const Offset(4, 4),
                child: Container(
                  decoration: BoxDecoration(
                    color: CouleursApp.bleuNuit,
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                  ),
                ),
              ),
            ),
            // Bouton
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () =>
                    context.go(RouteurApp.onboardingReseau),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CouleursApp.accent,
                  foregroundColor: CouleursApp.onAccent,
                  minimumSize: const Size(0, 52),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                    side: const BorderSide(
                        color: CouleursApp.bleuNuit, width: 2),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Continuer',
                      style: TypographieApp.labelLg(CouleursApp.onAccent)
                          .copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────
// CARTE PROFIL DÉMO
// ───────────────────────────────────────────────
class _CarteProfilDemo extends StatelessWidget {
  const _CarteProfilDemo();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 5, bottom: 5),
      child: Stack(
        children: [
          Positioned.fill(
            child: Transform.translate(
              offset: const Offset(5, 5),
              child: Container(
                decoration: BoxDecoration(
                  color: CouleursApp.bleuNuit,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXl),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(EspacementsApp.gutterLg),
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              borderRadius: BorderRadius.circular(EspacementsApp.rXl),
              border: Border.all(color: CouleursApp.bleuNuit, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _enteteCarte(),
                const SizedBox(height: 14),
                _chipsCompetences(),
                const SizedBox(height: 10),
                _liensBas(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _enteteCarte() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Avatar carré avec initiales
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: CouleursApp.bleuNuit,
            borderRadius: BorderRadius.circular(EspacementsApp.rSm),
            border: Border.all(color: CouleursApp.bleuNuit, width: 2),
          ),
          alignment: Alignment.center,
          child: Text(
            'GF',
            style: TypographieApp.headlineMd(CouleursApp.ivoire),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: CouleursApp.accent,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  border: Border.all(color: CouleursApp.bleuNuit, width: 1),
                ),
                child: Text(
                  'IDENTITÉ',
                  style: TypographieApp.labelSm(CouleursApp.onAccent)
                      .copyWith(fontSize: 10),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Gana FAYE',
                style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
              ),
              const SizedBox(height: 2),
              Text(
                'Master 2 SI · UADB Bambey',
                style: TypographieApp.bodySm(CouleursApp.muted),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Mini QR
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: CouleursApp.bleuNuit,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            border: Border.all(color: CouleursApp.bleuNuit, width: 1),
          ),
          child: const Icon(
            Icons.qr_code_2,
            size: 22,
            color: CouleursApp.vertElectrique,
          ),
        ),
      ],
    );
  }

  Widget _chipsCompetences() {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        _puce('Flutter',
            fond: CouleursApp.accentSoft, bordure: CouleursApp.bleuNuit),
        _puce('Python · IA',
            fond: CouleursApp.surfaceSubtle, bordure: CouleursApp.outline),
        _puce('Systèmes d\'info',
            fond: CouleursApp.surfaceSubtle, bordure: CouleursApp.outline),
      ],
    );
  }

  Widget _puce(String texte,
      {required Color fond, required Color bordure}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: fond,
        borderRadius: BorderRadius.circular(EspacementsApp.rXs),
        border: Border.all(color: bordure, width: 1),
      ),
      child: Text(
        texte,
        style: TypographieApp.labelSm(CouleursApp.bleuNuit)
            .copyWith(fontSize: 11),
      ),
    );
  }

  Widget _liensBas() {
    return Container(
      padding: const EdgeInsets.only(top: 10),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: CouleursApp.outline)),
      ),
      child: Row(
        children: [
          Expanded(child: _miniLien('CV PDF')),
          const SizedBox(width: 8),
          Expanded(child: _miniLien('GitHub')),
          const SizedBox(width: 8),
          Expanded(child: _miniLien('LinkedIn')),
        ],
      ),
    );
  }

  Widget _miniLien(String texte) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceSubtle,
        borderRadius: BorderRadius.circular(EspacementsApp.rXs),
      ),
      alignment: Alignment.center,
      child: Text(
        texte,
        style: TypographieApp.labelSm(CouleursApp.bleuNuit)
            .copyWith(fontSize: 11),
      ),
    );
  }
}