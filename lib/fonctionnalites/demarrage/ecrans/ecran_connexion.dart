import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../profil/controleurs/controleur_profil.dart';

class EcranConnexion extends ConsumerStatefulWidget {
  const EcranConnexion({super.key});

  @override
  ConsumerState<EcranConnexion> createState() => _EcranConnexionState();
}

class _EcranConnexionState extends ConsumerState<EcranConnexion> {
  bool _chargement = false;
  String? _erreur;

  Future<void> _seConnecter() async {
    setState(() => _chargement = true);
    try {
      final depot = ref.read(depotProfilProvider);
      await depot.obtenirOuCreerProfil();
      await ref.read(preferencesAppProvider).marquerOnboardingVu();
      if (mounted) context.go(RouteurApp.profil);
    } catch (e) {
      if (mounted) {
        setState(() {
          _erreur = 'Erreur : $e';
          _chargement = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _titre(),
                      const SizedBox(height: 8),
                      _sousTitre(),
                      const SizedBox(height: 24),
                      _carteFormulaire(context),
                      const SizedBox(height: 16),
                      _blocModeLocal(context),
                    ],
                  ),
                ),
              ),
              _lienInscription(context),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.go(RouteurApp.onboardingCommencer),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              shape: BoxShape.circle,
              border: Border.all(color: CouleursApp.outline),
            ),
            child: const Icon(Icons.arrow_back,
                size: 16, color: CouleursApp.bleuNuit),
          ),
        ),
        const Spacer(),
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: CouleursApp.bleuNuit,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
          ),
          child: const Icon(Icons.hub_outlined,
              size: 16, color: CouleursApp.vertElectrique),
        ),
        const SizedBox(width: 8),
        Text(
          'RESEAUTAGE',
          style: TypographieApp.labelSm(CouleursApp.bleuNuit).copyWith(
            letterSpacing: 1.8,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: CouleursApp.accentSoft,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
          ),
          child: Text('Mode local',
              style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                  .copyWith(fontSize: 10)),
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // CONTENU
  // ───────────────────────────────────────────────
  Widget _titre() {
    return Text(
      'Bienvenue sur\nRESEAUTAGE.',
      style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)
          .copyWith(height: 1.1),
    );
  }

  Widget _sousTitre() {
    return Text(
      'Retrouvez votre profil, vos contacts et votre mémoire relationnelle en toute confidentialité.',
      style: TypographieApp.bodyLg(CouleursApp.muted).copyWith(height: 1.4),
    );
  }

  // ───────────────────────────────────────────────
  // FORMULAIRE
  // ───────────────────────────────────────────────
  Widget _carteFormulaire(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 4, bottom: 4),
      child: Container(
        padding: const EdgeInsets.all(EspacementsApp.gutterLg),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'ACCÈS LOCAL',
              style: TypographieApp.surTitre(CouleursApp.muted)
                  .copyWith(letterSpacing: 1.5, fontSize: 10),
            ),
            const SizedBox(height: 16),
            if (_erreur != null) ...[
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: CouleursApp.coralSoft,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  border: Border.all(color: CouleursApp.corail),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline,
                        size: 14, color: CouleursApp.corail),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(_erreur!,
                          style: TypographieApp.labelSm(CouleursApp.onCoralSoft)
                              .copyWith(fontSize: 11)),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            _boutonSeConnecter(context),
          ],
        ),
      ),
    );
  }

  Widget _boutonSeConnecter(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(EspacementsApp.rXs),
        boxShadow: const [
          BoxShadow(
            color: CouleursApp.bleuNuit,
            offset: Offset(3, 3),
            blurRadius: 0,
            spreadRadius: 0,
          ),
        ],
      ),
      child: SizedBox(
        height: 44,
        child: ElevatedButton(
          onPressed: _chargement ? null : _seConnecter,
          style: ElevatedButton.styleFrom(
            backgroundColor: CouleursApp.accent,
            foregroundColor: CouleursApp.onAccent,
            minimumSize: const Size(0, 44),
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
              side: BorderSide(color: CouleursApp.bleuNuit, width: 1.5),
            ),
          ),
          child: _chargement
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: CouleursApp.bleuNuit),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Ouvrir mon profil',
                        style: TypographieApp.labelLg(CouleursApp.onAccent)
                            .copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(width: 6),
                    const Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // MODE LOCAL
  // ───────────────────────────────────────────────
  Widget _blocModeLocal(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceSubtle,
        borderRadius: BorderRadius.circular(EspacementsApp.rXs),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 16, color: CouleursApp.muted),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Pas de connexion ? Utilisez l\'application localement sans compte.',
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(fontSize: 11, height: 1.4),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: () => context.go(RouteurApp.accueil),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: CouleursApp.bleuNuit,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: CouleursApp.blanc,
                borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                border: Border.all(color: CouleursApp.bleuNuit, width: 1),
              ),
              child: Text('Ouvrir',
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                      .copyWith(fontSize: 11)),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // LIEN INSCRIPTION
  // ───────────────────────────────────────────────
  Widget _lienInscription(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Profil pas encore configuré ?',
              style: TypographieApp.labelMd(CouleursApp.muted)),
          const SizedBox(width: 4),
          TextButton(
            onPressed: () => context.go(RouteurApp.inscription),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: CouleursApp.bleuNuit,
            ),
            child: Text('Configurer',
                style: TypographieApp.labelMd(CouleursApp.bleuNuit).copyWith(
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.underline,
                )),
          ),
        ],
      ),
    );
  }
}