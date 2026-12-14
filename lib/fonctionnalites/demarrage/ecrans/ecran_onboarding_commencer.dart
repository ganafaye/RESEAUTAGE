import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';

class EcranOnboardingCommencer extends ConsumerWidget {
  const EcranOnboardingCommencer({super.key});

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
              _enTete(context),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _BentoDemo(),
                        const SizedBox(height: 24),
                        _titre(),
                        const SizedBox(height: 12),
                        _sousTitre(),
                      ],
                    ),
                  ),
                ),
              ),
              _actions(context, ref),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE : retour + label "PRÊT À DÉMARRER"
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.go(RouteurApp.onboardingAgenda),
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
        ),
        const Spacer(),
        Text(
          'PRÊT À DÉMARRER',
          style: TypographieApp.surTitre(CouleursApp.muted)
              .copyWith(letterSpacing: 2, fontSize: 10),
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // CONTENU
  // ───────────────────────────────────────────────
  Widget _titre() {
    return Text(
      'Votre réseau commence ici.',
      style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)
          .copyWith(height: 1.15),
    );
  }

  Widget _sousTitre() {
    return Text(
      'Quelques étapes suffisent pour commencer à organiser votre univers professionnel. Aucune inscription ni connexion Internet requise.',
      style: TypographieApp.bodyLg(CouleursApp.muted).copyWith(height: 1.4),
    );
  }

  // ───────────────────────────────────────────────
  // ACTIONS : Créer mon profil + Explorer sans
  // ───────────────────────────────────────────────
  Widget _actions(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // CTA principal → vers Connexion (passage par l'auth)
        Container(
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
              onPressed: () async {
                // ✨ Marquer l'onboarding comme vu
                await ref.read(preferencesAppProvider).marquerOnboardingVu();
                if (context.mounted) context.go(RouteurApp.connexion);
              },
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
                    'Créer mon profil',
                    style: TypographieApp.labelLg(CouleursApp.onAccent)
                        .copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.person_add_alt_1, size: 18),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // CTA secondaire → vers Accueil (mode local, sans auth)
        SizedBox(
          height: 52,
          child: OutlinedButton(
            onPressed: () async {
              // ✨ Marquer l'onboarding comme vu
              await ref.read(preferencesAppProvider).marquerOnboardingVu();
              if (context.mounted) context.go(RouteurApp.accueil);
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: CouleursApp.bleuNuit,
              backgroundColor: CouleursApp.surfaceCard,
              minimumSize: const Size(0, 52),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              side: const BorderSide(color: CouleursApp.bleuNuit, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(EspacementsApp.rSm),
              ),
            ),
            child: Text(
              'Explorer sans créer de profil',
              style: TypographieApp.labelLg(CouleursApp.bleuNuit)
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}

// ───────────────────────────────────────────────
// BENTO 2×2 (fond bleu nuit + 4 tuiles)
// ───────────────────────────────────────────────
class _BentoDemo extends StatelessWidget {
  const _BentoDemo();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 5, bottom: 5),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: CouleursApp.bleuNuit,
          borderRadius: BorderRadius.circular(EspacementsApp.rXl),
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
          children: [
            Row(
              children: [
                Expanded(
                  child: _tuile(
                    icone: Icons.badge_outlined,
                    titre: 'Identité',
                    sousTitre: 'QR Code & CV local',
                    couleurIcone: CouleursApp.bleuNuit,
                    fondIcone: CouleursApp.surfaceSubtle,
                    fond: CouleursApp.surfaceCard,
                    surligne: false,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _tuile(
                    icone: Icons.qr_code_scanner,
                    titre: 'Scanner',
                    sousTitre: 'Cartes & QR',
                    couleurIcone: CouleursApp.bleuNuit,
                    fondIcone: CouleursApp.blanc.withValues(alpha: 0.4),
                    fond: CouleursApp.vertElectrique,
                    surligne: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _tuile(
                    icone: Icons.favorite_border,
                    titre: 'Rencontres',
                    sousTitre: 'Timeline & notes',
                    couleurIcone: CouleursApp.vertElectrique,
                    fondIcone: CouleursApp.accentSoft,
                    fond: CouleursApp.surfaceCard,
                    surligne: false,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _tuile(
                    icone: Icons.calendar_month,
                    titre: 'Agenda',
                    sousTitre: 'Événements & suivis',
                    couleurIcone: CouleursApp.corail,
                    fondIcone: CouleursApp.coralSoft,
                    fond: CouleursApp.surfaceCard,
                    surligne: false,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _tuile({
    required IconData icone,
    required String titre,
    required String sousTitre,
    required Color couleurIcone,
    required Color fondIcone,
    required Color fond,
    required bool surligne,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: fond,
        borderRadius: BorderRadius.circular(EspacementsApp.rMd),
        border: Border.all(
          color: surligne ? CouleursApp.bleuNuit : CouleursApp.outline,
          width: surligne ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: fondIcone,
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            ),
            child: Icon(icone, size: 18, color: couleurIcone),
          ),
          const SizedBox(height: 10),
          Text(
            titre,
            style: TypographieApp.titleMd(CouleursApp.bleuNuit)
                .copyWith(fontSize: 14),
          ),
          const SizedBox(height: 2),
          Text(
            sousTitre,
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}