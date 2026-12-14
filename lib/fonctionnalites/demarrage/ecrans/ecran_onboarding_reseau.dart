import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';

class EcranOnboardingReseau extends ConsumerWidget {
  const EcranOnboardingReseau({super.key});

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
                        const _CarteContactDemo(),
                        const SizedBox(height: 24),
                        _titre(),
                        const SizedBox(height: 12),
                        _sousTitre(),
                      ],
                    ),
                  ),
                ),
              ),
              _actions(context),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE : progression + compteur + ignorer
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Expanded(child: _segmentProgression(actif: true)),
              const SizedBox(width: 6),
              Expanded(child: _segmentProgression(actif: true)),
              const SizedBox(width: 6),
              Expanded(child: _segmentProgression(actif: false)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text('2/3', style: TypographieApp.monoSm(CouleursApp.muted)),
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
      'Ne perdez plus jamais le fil d\'une rencontre.',
      style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)
          .copyWith(height: 1.15),
    );
  }

  Widget _sousTitre() {
    return Text(
      'Enregistrez vos contacts, conservez le contexte de vos échanges et retrouvez facilement les personnes rencontrées.',
      style: TypographieApp.bodyLg(CouleursApp.muted).copyWith(height: 1.4),
    );
  }

  // ───────────────────────────────────────────────
  // ACTIONS : Retour (1/3) + Continuer (2/3)
  // ───────────────────────────────────────────────
  Widget _actions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, right: 4, bottom: 4),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: SizedBox(
              height: 52,
              child: OutlinedButton(
                onPressed: () => context.go(RouteurApp.onboardingIdentite),
                style: OutlinedButton.styleFrom(
                  foregroundColor: CouleursApp.bleuNuit,
                  backgroundColor: CouleursApp.surfaceCard,
                  minimumSize: const Size(0, 52),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  side: const BorderSide(
                    color: CouleursApp.bleuNuit,
                    width: 1,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                  ),
                ),
                child: Text(
                  'Retour',
                  style: TypographieApp.labelLg(CouleursApp.bleuNuit)
                      .copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(flex: 2, child: _boutonContinuer(context)),
        ],
      ),
    );
  }

  Widget _boutonContinuer(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(EspacementsApp.rSm),
        boxShadow: const [
          BoxShadow(
            color: CouleursApp.bleuNuit,
            offset: Offset(4, 4),
            blurRadius: 0,
            spreadRadius: 0,
          ),
        ],
      ),
      child: SizedBox(
        height: 52,
        child: ElevatedButton(
          onPressed: () => context.go(RouteurApp.onboardingAgenda),
          style: ElevatedButton.styleFrom(
            backgroundColor: CouleursApp.accent,
            foregroundColor: CouleursApp.onAccent,
            minimumSize: const Size(0, 52),
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(EspacementsApp.rSm),
              side: const BorderSide(color: CouleursApp.bleuNuit, width: 2),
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
    );
  }
}

// ───────────────────────────────────────────────
// CARTE CONTACT + TIMELINE
// ───────────────────────────────────────────────
class _CarteContactDemo extends StatelessWidget {
  const _CarteContactDemo();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 5, bottom: 5),
      child: Container(
        padding: const EdgeInsets.all(EspacementsApp.gutterLg),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rXl),
          border: Border.all(color: CouleursApp.bleuNuit, width: 2),
          boxShadow: const [
            BoxShadow(
              color: CouleursApp.bleuNuit,
              offset: Offset(5, 5),
              blurRadius: 0,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTeteCarte(),
            const SizedBox(height: 12),
            _timeline(),
            const SizedBox(height: 8),
            _piedCarte(),
          ],
        ),
      ),
    );
  }

  Widget _enTeteCarte() {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: CouleursApp.outline)),
      ),
      child: Row(
        children: [
          const AvatarCercle(nom: 'Aïssatou Ndiaye', taille: 44),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aïssatou Ndiaye',
                  style: TypographieApp.titleMd(CouleursApp.bleuNuit),
                ),
                const SizedBox(height: 2),
                Text(
                  'Développeuse Full Stack · Teranga Tech',
                  style: TypographieApp.bodySm(CouleursApp.muted),
                ),
              ],
            ),
          ),
          const Icon(Icons.star, color: CouleursApp.corail, size: 20),
        ],
      ),
    );
  }

  Widget _timeline() {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _elementTimeline(
            dotColor: CouleursApp.bleuNuit,
            dotBorder: null,
            dateLabel: '12 DÉC · FORUM UADB',
            texte: 'Première rencontre · Sujets : Flutter & IA',
            estPremier: true,
            estDernier: false,
          ),
          _elementTimeline(
            dotColor: CouleursApp.vertElectrique,
            dotBorder: CouleursApp.bleuNuit,
            dateLabel: 'NOTES & SUIVI',
            texte: 'Prochaine action : envoyer portfolio avant le SIPEN.',
            estPremier: false,
            estDernier: true,
          ),
        ],
      ),
    );
  }

  Widget _elementTimeline({
    required Color dotColor,
    required Color? dotBorder,
    required String dateLabel,
    required String texte,
    required bool estPremier,
    required bool estDernier,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 12,
            child: Column(
              children: [
                // Segment au-dessus du point
                Container(
                  width: 2,
                  height: 4,
                  color:
                      estPremier ? Colors.transparent : CouleursApp.bleuNuit,
                ),
                // Point
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: dotColor,
                    border: dotBorder != null
                        ? Border.all(color: dotBorder, width: 1)
                        : null,
                  ),
                ),
                // Segment en-dessous (sauf dernier)
                if (!estDernier)
                  Expanded(
                    child: Center(
                      child: Container(width: 2, color: CouleursApp.bleuNuit),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: estDernier ? 0 : 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(dateLabel,
                      style: TypographieApp.monoSm(CouleursApp.muted)),
                  const SizedBox(height: 2),
                  Text(texte,
                      style: TypographieApp.bodySm(CouleursApp.bleuNuit)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _piedCarte() {
    return Container(
      padding: const EdgeInsets.only(top: 10),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: CouleursApp.outline)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: CouleursApp.coralSoft,
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            ),
            child: Text(
              'Relance : 16 déc.',
              style: TypographieApp.labelSm(CouleursApp.onCoralSoft)
                  .copyWith(fontSize: 10),
            ),
          ),
          Text(
            'Mémoire conservée',
            style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                .copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }
}