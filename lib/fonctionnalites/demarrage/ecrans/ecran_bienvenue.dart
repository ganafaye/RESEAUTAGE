import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/composants/bouton_principal.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';

class EcranBienvenue extends ConsumerWidget {
  const EcranBienvenue({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: EspacementsApp.pageMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _enTete(context, ref),
              const Spacer(flex: 2),
              const _CarteReseau(),
              const Spacer(flex: 3),
              _titre(),
              const SizedBox(height: EspacementsApp.gutterMd),
              _sousTitre(),
              const SizedBox(height: EspacementsApp.gutterXl),
              BoutonPrincipal(
                libelle: 'Découvrir RESEAUTAGE',
                icone: Icons.arrow_forward,
                onPressed: () => context.go(RouteurApp.onboardingIdentite),
              ),
              const SizedBox(height: EspacementsApp.gutterLg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _enTete(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(top: EspacementsApp.gutterLg),
      child: Row(
        children: [
          // Logo Y
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: CouleursApp.bleuNuit,
              borderRadius: BorderRadius.circular(EspacementsApp.rSm),
            ),
            child: const Icon(
              Icons.hub_outlined,
              size: 20,
              color: CouleursApp.vertElectrique,
            ),
          ),
          const SizedBox(width: EspacementsApp.gutterSm),
          Text(
            'RESEAUTAGE',
            style: TypographieApp.labelSm(CouleursApp.bleuNuit).copyWith(
              letterSpacing: 2,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: () async {
              // ✨ Marquer l'onboarding comme vu avant de rediriger
              await ref.read(preferencesAppProvider).marquerOnboardingVu();
              if (context.mounted) context.go(RouteurApp.accueil);
            },
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: CouleursApp.muted,
            ),
            child: Text(
              'Passer',
              style: TypographieApp.labelMd(CouleursApp.muted),
            ),
          ),
        ],
      ),
    );
  }

  Widget _titre() {
    return Text(
      'Votre réseau professionnel mérite mieux qu\'une simple liste de contacts.',
      style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit).copyWith(
        height: 1.15,
      ),
    );
  }

  Widget _sousTitre() {
    return Text(
      'Organisez vos rencontres, partagez votre identité professionnelle et construisez des relations qui comptent.',
      style: TypographieApp.bodyLg(CouleursApp.muted).copyWith(height: 1.4),
    );
  }
}

/// Carte signature bleu nuit avec 3 avatars et contexte
class _CarteReseau extends StatelessWidget {
  const _CarteReseau();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(EspacementsApp.gutterLg),
      decoration: BoxDecoration(
        color: CouleursApp.bleuNuit,
        borderRadius: BorderRadius.circular(EspacementsApp.rLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'RÉSEAU CONNECTÉ',
                style: TypographieApp.labelSm(CouleursApp.vertElectrique)
                    .copyWith(letterSpacing: 1.5, fontSize: 10),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: CouleursApp.blanc.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(EspacementsApp.rFull),
                ),
                child: Text(
                  'Hors ligne',
                  style: TypographieApp.labelSm(CouleursApp.ivoire).copyWith(
                    fontSize: 10,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: EspacementsApp.gutterXl),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AvatarItem(nom: 'Aïssatou', role: 'Full Stack'),
              _AvatarItem(nom: 'Gana FAYE', role: 'Master 2 SI', actif: true),
              _AvatarItem(nom: 'Mamadou', role: 'Fondateur'),
            ],
          ),
          const SizedBox(height: EspacementsApp.gutterXl),
          Container(
            padding: const EdgeInsets.only(top: EspacementsApp.gutterMd),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: CouleursApp.blanc.withValues(alpha: 0.12),
                ),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: CouleursApp.blanc.withValues(alpha: 0.2),
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    size: 13,
                    color: CouleursApp.ivoire,
                  ),
                ),
                const SizedBox(width: EspacementsApp.gutterSm),
                Expanded(
                  child: Text(
                    'Forum UADB · SIPEN 2026',
                    style: TypographieApp.labelSm(CouleursApp.ivoire).copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Icon(
                  Icons.auto_awesome,
                  size: 16,
                  color: CouleursApp.vertElectrique,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarItem extends StatelessWidget {
  final String nom;
  final String role;
  final bool actif;

  const _AvatarItem({
    required this.nom,
    required this.role,
    this.actif = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: actif ? const EdgeInsets.all(3) : EdgeInsets.zero,
          decoration: actif
              ? BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: CouleursApp.vertElectrique, width: 2),
                )
              : null,
          child: AvatarCercle(
            nom: nom,
            taille: 56,
            avecBordure: false,
            fond: CouleursApp.primaryContainer,
            couleurTexte: CouleursApp.ivoire,
          ),
        ),
        const SizedBox(height: EspacementsApp.gutterSm),
        Text(
          nom,
          textAlign: TextAlign.center,
          style: TypographieApp.labelSm(CouleursApp.ivoire).copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          role,
          textAlign: TextAlign.center,
          style: TypographieApp.labelSm(CouleursApp.ivoire).copyWith(
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: CouleursApp.ivoire.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}