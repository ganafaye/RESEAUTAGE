import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../donnees/base_donnees.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../controleurs/controleur_profil.dart';

class EcranProfil extends ConsumerWidget {
  const EcranProfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profilAsync = ref.watch(profilActuelProvider);
    final ressourcesAsync = ref.watch(ressourcesProfilProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: profilAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Erreur : $e')),
          data: (profil) {
            if (profil == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.only(
                left: EspacementsApp.pageMargin,
                right: EspacementsApp.pageMargin,
                top: 16,
                bottom: EspacementsApp.navClearance,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _entete(context),
                  const SizedBox(height: 16),
                  _carteIdentite(context, profil),
                  const SizedBox(height: 24),
                  ressourcesAsync.when(
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => Text('Erreur ressources : $e'),
                    data: (ressources) {
                      final competences = ressources
                          .where((r) => r.type == 'competence')
                          .toList();
                      final liens =
                          ressources.where((r) => r.type == 'lien').toList();
                      final pro = ressources
                          .where((r) =>
                              r.type != 'competence' && r.type != 'lien')
                          .toList();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _sectionCompetences(context, competences),
                          const SizedBox(height: 24),
                          _sectionLiens(context, liens),
                          const SizedBox(height: 24),
                          _sectionRessources(context, pro),
                        ],
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _entete(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('IDENTITÉ PROFESSIONNELLE',
                  style: TypographieApp.surTitre(CouleursApp.muted)
                      .copyWith(fontSize: 10, letterSpacing: 1.8)),
              const SizedBox(height: 4),
              Text('Mon profil',
                  style: TypographieApp.headlineLg(CouleursApp.bleuNuit)),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: CouleursApp.surfaceCard,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            border: Border.all(color: CouleursApp.bleuNuit, width: 1),
          ),
          child: Text('Aperçu public',
              style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                  .copyWith(fontSize: 11)),
        ),
        const SizedBox(width: 8),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: CouleursApp.surfaceCard,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            border: Border.all(color: CouleursApp.outline),
          ),
          child: const Icon(Icons.settings_outlined,
              size: 18, color: CouleursApp.bleuNuit),
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // CARTE IDENTITÉ (fond bleu nuit)
  // ───────────────────────────────────────────────
  Widget _carteIdentite(BuildContext context, Profil profil) {
    return Container(
      padding: const EdgeInsets.all(EspacementsApp.gutterLg),
      decoration: BoxDecoration(
        color: CouleursApp.bleuNuit,
        borderRadius: BorderRadius.circular(EspacementsApp.rMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar carré avec initiales
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: CouleursApp.primaryContainer,
                  borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                  border: Border.all(color: CouleursApp.ivoire, width: 1.5),
                ),
                alignment: Alignment.center,
                child: Text(
                  _initiales(profil.nomComplet),
                  style: TypographieApp.headlineMd(CouleursApp.ivoire),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: CouleursApp.accent,
                        borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                      ),
                      child: Text('MASTER 2 SI',
                          style: TypographieApp.labelSm(CouleursApp.onAccent)
                              .copyWith(fontSize: 10, letterSpacing: 0.5)),
                    ),
                    const SizedBox(height: 6),
                    Text(profil.nomComplet,
                        style: TypographieApp.headlineMd(CouleursApp.ivoire)),
                    const SizedBox(height: 2),
                    Text(profil.titre,
                        style: TypographieApp.bodySm(
                            CouleursApp.ivoire.withValues(alpha: 0.85)),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text(profil.organisation,
                        style: TypographieApp.bodySm(
                            CouleursApp.vertElectrique)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(profil.bio,
              style: TypographieApp.bodySm(
                  CouleursApp.ivoire.withValues(alpha: 0.75))
                  .copyWith(height: 1.5)),
          const SizedBox(height: 16),
          SizedBox(
            height: 44,
            child: ElevatedButton(
              onPressed: () => context.go(RouteurApp.profilQr),
              style: ElevatedButton.styleFrom(
                backgroundColor: CouleursApp.accent,
                foregroundColor: CouleursApp.onAccent,
                minimumSize: const Size(0, 44),
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  side: const BorderSide(color: CouleursApp.bleuNuit, width: 1.5),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.qr_code_2, size: 18),
                  const SizedBox(width: 8),
                  Text('Partager mon QR Code',
                      style: TypographieApp.labelLg(CouleursApp.onAccent)
                          .copyWith(fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // COMPÉTENCES
  // ───────────────────────────────────────────────
  Widget _sectionCompetences(BuildContext context, List<Ressource> competences) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titreSection(context, 'Compétences clés', 'Modifier'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: competences.map((c) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: CouleursApp.surfaceCard,
                borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                border: Border.all(color: CouleursApp.outline),
              ),
              child: Text(c.titre,
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                      .copyWith(fontSize: 11)),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // LIENS
  // ───────────────────────────────────────────────
  Widget _sectionLiens(BuildContext context, List<Ressource> liens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titreSection(context, 'Réseaux & liens', '+ Ajouter'),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: CouleursApp.surfaceCard,
            borderRadius: BorderRadius.circular(EspacementsApp.rSm),
            border: Border.all(color: CouleursApp.outline),
          ),
          child: Column(
            children: [
              for (int i = 0; i < liens.length; i++) ...[
                _ligneLien(liens[i]),
                if (i < liens.length - 1)
                  const Divider(height: 1, color: CouleursApp.outline),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _ligneLien(Ressource lien) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Icon(_iconeLien(lien.titre),
              size: 16, color: CouleursApp.grisBleute),
          const SizedBox(width: 10),
          Expanded(
            child: Text(lien.titre,
                style: TypographieApp.labelMd(CouleursApp.bleuNuit)),
          ),
          Flexible(
            flex: 2,
            child: Text(lien.description,
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TypographieApp.labelSm(CouleursApp.muted)
                    .copyWith(fontSize: 10)),
          ),
        ],
      ),
    );
  }

  IconData _iconeLien(String titre) {
    final t = titre.toLowerCase();
    if (t.contains('linkedin')) return Icons.business_center_outlined;
    if (t.contains('github')) return Icons.code;
    if (t.contains('x') || t.contains('instagram')) return Icons.public;
    return Icons.link;
  }

  // ───────────────────────────────────────────────
  // RESSOURCES PRO
  // ───────────────────────────────────────────────
  Widget _sectionRessources(BuildContext context, List<Ressource> ressources) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titreSection(context, 'Ressources professionnelles', '+ Ajouter'),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.7,
          ),
          itemCount: ressources.length,
          itemBuilder: (context, i) => _carteRessource(ressources[i]),
        ),
      ],
    );
  }

  Widget _carteRessource(Ressource r) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceCard,
        borderRadius: BorderRadius.circular(EspacementsApp.rSm),
        border: Border.all(color: CouleursApp.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(_iconeRessource(r.type),
              size: 18, color: CouleursApp.bleuNuit),
          const SizedBox(height: 6),
          Text(r.titre,
              style: TypographieApp.labelMd(CouleursApp.bleuNuit)
                  .copyWith(fontWeight: FontWeight.w700),
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text(r.description,
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(fontSize: 10),
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  IconData _iconeRessource(String type) {
    switch (type) {
      case 'cv':
        return Icons.description_outlined;
      case 'portfolio':
        return Icons.folder_outlined;
      case 'projet':
        return Icons.science_outlined;
      case 'certification':
        return Icons.workspace_premium_outlined;
      default:
        return Icons.insert_drive_file_outlined;
    }
  }

  // ───────────────────────────────────────────────
  // HELPERS
  // ───────────────────────────────────────────────
  Widget _titreSection(BuildContext context, String titre, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(titre, style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
        TextButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Édition à venir au Module 2+')),
            );
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            foregroundColor: CouleursApp.muted,
          ),
          child: Text(action,
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(fontSize: 11, decoration: TextDecoration.underline)),
        ),
      ],
    );
  }

  String _initiales(String nom) {
    final parties = nom.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parties.isEmpty) return '?';
    if (parties.length == 1) return parties[0][0].toUpperCase();
    return (parties[0][0] + parties[1][0]).toUpperCase();
  }
}