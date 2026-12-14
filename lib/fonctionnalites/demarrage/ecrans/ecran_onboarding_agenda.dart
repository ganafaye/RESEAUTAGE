import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';

class EcranOnboardingAgenda extends ConsumerWidget {
  const EcranOnboardingAgenda({super.key});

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
                        const _CarteAgendaDemo(),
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
  // EN-TÊTE : progression (3/3) + compteur + ignorer
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Expanded(child: _segmentProgression()),
              const SizedBox(width: 6),
              Expanded(child: _segmentProgression()),
              const SizedBox(width: 6),
              Expanded(child: _segmentProgression()),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text('3/3', style: TypographieApp.monoSm(CouleursApp.muted)),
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

  Widget _segmentProgression() {
    return Container(
      height: 8,
      decoration: BoxDecoration(
        color: CouleursApp.bleuNuit,
        borderRadius: BorderRadius.circular(EspacementsApp.rFull),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // CONTENU
  // ───────────────────────────────────────────────
  Widget _titre() {
    return Text(
      'Chaque rencontre commence par une bonne organisation.',
      style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)
          .copyWith(height: 1.15),
    );
  }

  Widget _sousTitre() {
    return Text(
      'Planifiez vos événements, gérez votre agenda et préparez vos prochains rendez-vous professionnels.',
      style: TypographieApp.bodyLg(CouleursApp.muted).copyWith(height: 1.4),
    );
  }

  // ───────────────────────────────────────────────
  // ACTIONS : Retour + Continuer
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
                onPressed: () => context.go(RouteurApp.onboardingReseau),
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
          onPressed: () => context.go(RouteurApp.onboardingCommencer),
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
// CARTE AGENDA (mini calendrier + 3 événements)
// ───────────────────────────────────────────────
class _CarteAgendaDemo extends StatelessWidget {
  const _CarteAgendaDemo();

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
            _enteteCalendrier(),
            const SizedBox(height: 14),
            _evenementIA(),
            const SizedBox(height: 8),
            _evenementCafe(),
            const SizedBox(height: 8),
            _evenementSipen(),
          ],
        ),
      ),
    );
  }

  Widget _enteteCalendrier() {
    return Row(
      children: [
        Text(
          'Décembre 2026',
          style: TypographieApp.titleMd(CouleursApp.bleuNuit).copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: CouleursApp.accentSoft,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            border: Border.all(color: CouleursApp.vertElectrique, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.notifications_active_outlined,
                size: 11,
                color: CouleursApp.bleuNuit,
              ),
              const SizedBox(width: 4),
              Text(
                'Rappels actifs',
                style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                    .copyWith(fontSize: 10),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Événement 1 : Conference sur l'IA (gris neutre)
  Widget _evenementIA() {
    return _ligneEvenement(
      fond: CouleursApp.surfaceSubtle,
      bordure: CouleursApp.outline,
      badge: 'Conférence',
      badgeFond: CouleursApp.bleuNuit,
      badgeTexte: CouleursApp.blanc,
      titre: 'Conférence sur l\'IA',
      titreCouleur: CouleursApp.bleuNuit,
      date: '15 DÉC',
      dateCouleur: CouleursApp.muted,
    );
  }

  // Événement 2 : Café avec Mamadou Diop (rose/corail doux)
  Widget _evenementCafe() {
    return _ligneEvenement(
      fond: CouleursApp.coralSoft,
      bordure: CouleursApp.corail.withValues(alpha: 0.3),
      badge: 'Rendez-vous pro',
      badgeFond: CouleursApp.corail,
      badgeTexte: CouleursApp.blanc,
      titre: 'Café avec Mamadou Diop',
      titreCouleur: CouleursApp.bleuNuit,
      date: '14 DÉC',
      dateCouleur: CouleursApp.corail,
    );
  }

  // Événement 3 : SIPEN 2026 (bleu nuit / sombre)
  Widget _evenementSipen() {
    return _ligneEvenement(
      fond: CouleursApp.bleuNuit,
      bordure: CouleursApp.bleuNuit,
      badge: 'Networking',
      badgeFond: CouleursApp.vertElectrique,
      badgeTexte: CouleursApp.bleuNuit,
      titre: 'SIPEN 2026 — CICAD Dakar',
      titreCouleur: CouleursApp.blanc,
      date: '18 DÉC',
      dateCouleur: CouleursApp.vertElectrique,
    );
  }

  Widget _ligneEvenement({
    required Color fond,
    required Color bordure,
    required String badge,
    required Color badgeFond,
    required Color badgeTexte,
    required String titre,
    required Color titreCouleur,
    required String date,
    required Color dateCouleur,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: fond,
        borderRadius: BorderRadius.circular(EspacementsApp.rSm),
        border: Border.all(color: bordure, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: badgeFond,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                ),
                child: Text(
                  badge,
                  style: TypographieApp.labelSm(badgeTexte)
                      .copyWith(fontSize: 9, letterSpacing: 0.3),
                ),
              ),
              const Spacer(),
              Text(
                date,
                style:
                    TypographieApp.monoSm(dateCouleur).copyWith(fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            titre,
            style: TypographieApp.labelMd(titreCouleur).copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}