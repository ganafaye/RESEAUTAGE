import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../donnees/depots/depot_suivi.dart';
import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/composants/badge_statut.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../controleurs/controleur_suivis.dart';

class EcranSuivis extends ConsumerWidget {
  const EcranSuivis({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final suivisAsync = ref.watch(listeSuivisProvider);
    final filtre = ref.watch(filtreSuivisProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context),
            _ongletsFiltre(ref, filtre),
            Expanded(
              child: suivisAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Erreur : $e')),
                data: (suivis) {
                  final filtres = _filtrer(suivis, filtre);
                  if (filtres.isEmpty) return _etatVide(filtre);
                  return ListView.separated(
                    padding: const EdgeInsets.only(
                      left: EspacementsApp.pageMargin,
                      right: EspacementsApp.pageMargin,
                      top: 16,
                      bottom: EspacementsApp.navClearance + 20,
                    ),
                    itemCount: filtres.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) =>
                        _carteSuivi(context, ref, filtres[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        EspacementsApp.pageMargin,
        16,
        EspacementsApp.pageMargin,
        8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'RELATIONS',
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(letterSpacing: 1.5, fontSize: 10),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text('Suivis & relances',
                    style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit),
                    overflow: TextOverflow.ellipsis),
              ),
              // ✨ Bouton "+ Nouveau" (remplace le FAB)
              GestureDetector(
                onTap: () => context.go(RouteurApp.nouveauSuivi),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: CouleursApp.accent,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    border:
                        Border.all(color: CouleursApp.bleuNuit, width: 1.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.add,
                          size: 16, color: CouleursApp.onAccent),
                      const SizedBox(width: 4),
                      Text('Nouveau',
                          style: TypographieApp.labelSm(CouleursApp.onAccent)
                              .copyWith(
                                  fontSize: 11, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ONGLETS FILTRES
  // ───────────────────────────────────────────────
  Widget _ongletsFiltre(WidgetRef ref, int actif) {
    final onglets = ['En retard', 'À venir', 'Fait'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: EspacementsApp.pageMargin,
        vertical: 8,
      ),
      child: Row(
        children: List.generate(onglets.length, (index) {
          final estActif = actif == index;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () =>
                  ref.read(filtreSuivisProvider.notifier).state = index,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: estActif
                      ? CouleursApp.bleuNuit
                      : CouleursApp.surfaceSubtle,
                  borderRadius: BorderRadius.circular(EspacementsApp.rFull),
                ),
                child: Text(
                  onglets[index],
                  style: TypographieApp.labelSm(
                    estActif ? CouleursApp.ivoire : CouleursApp.muted,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // FILTRAGE
  // ───────────────────────────────────────────────
  List<SuiviAvecContact> _filtrer(List<SuiviAvecContact> suivis, int filtre) {
    final now = DateTime.now();
    switch (filtre) {
      case 0:
        return suivis
            .where((s) =>
                s.suivi.statut == 'en_attente' &&
                s.suivi.echeance != null &&
                s.suivi.echeance!.isBefore(now))
            .toList();
      case 1:
        return suivis
            .where((s) =>
                s.suivi.statut == 'en_attente' &&
                (s.suivi.echeance == null || s.suivi.echeance!.isAfter(now)))
            .toList();
      default:
        return suivis.where((s) => s.suivi.statut == 'fait').toList();
    }
  }

  // ───────────────────────────────────────────────
  // ÉTAT VIDE
  // ───────────────────────────────────────────────
  Widget _etatVide(int filtre) {
    final messages = [
      'Aucune relance en retard. 🎉',
      'Aucun suivi à venir.',
      'Aucun suivi effectué pour l\'instant.',
    ];
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(EspacementsApp.gutterXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: CouleursApp.accentSoft,
                borderRadius: BorderRadius.circular(EspacementsApp.rLg),
              ),
              child: const Icon(Icons.check_circle_outline,
                  size: 32, color: CouleursApp.bleuNuit),
            ),
            const SizedBox(height: EspacementsApp.gutterLg),
            Text(
              messages[filtre],
              textAlign: TextAlign.center,
              style: TypographieApp.bodyLg(CouleursApp.muted),
            ),
            const SizedBox(height: EspacementsApp.gutterSm),
            Text(
              'Appuyez sur "+ Nouveau" en haut à droite pour en créer un.',
              textAlign: TextAlign.center,
              style: TypographieApp.labelSm(CouleursApp.grisBleute)
                  .copyWith(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // CARTE SUIVI
  // ───────────────────────────────────────────────
  Widget _carteSuivi(
      BuildContext context, WidgetRef ref, SuiviAvecContact item) {
    final estFait = item.suivi.statut == 'fait';
    final echeance = item.suivi.echeance;
    final estEnRetard = !estFait &&
        echeance != null &&
        echeance.isBefore(DateTime.now());

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceCard,
        borderRadius: BorderRadius.circular(EspacementsApp.rMd),
        border: Border.all(
          color: estEnRetard ? CouleursApp.corail : CouleursApp.outline,
          width: estEnRetard ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AvatarCercle(
                nom: item.contact.nomComplet,
                taille: 40,
                avecBordure: false,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () => context.go(
                      '${RouteurApp.detailContact}/${item.contact.id}'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.contact.nomComplet,
                        style: TypographieApp.titleMd(CouleursApp.bleuNuit),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${item.contact.profession} · ${item.contact.organisation}',
                        style: TypographieApp.labelSm(CouleursApp.muted)
                            .copyWith(fontSize: 10),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              if (estEnRetard)
                const BadgeStatut(
                    texte: 'En retard', type: TypeBadge.corail)
              else if (estFait)
                const BadgeStatut(texte: 'Fait', type: TypeBadge.doux)
              else
                const BadgeStatut(texte: 'À venir', type: TypeBadge.neutre),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.suivi.libelle,
            style: TypographieApp.bodyMd(
              estFait ? CouleursApp.muted : CouleursApp.bleuNuit,
            ).copyWith(
              decoration: estFait ? TextDecoration.lineThrough : null,
            ),
          ),
          if (item.suivi.notes.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              item.suivi.notes,
              style: TypographieApp.labelSm(CouleursApp.grisBleute)
                  .copyWith(fontSize: 10),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          if (echeance != null) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.schedule,
                  size: 12,
                  color: estEnRetard ? CouleursApp.corail : CouleursApp.muted,
                ),
                const SizedBox(width: 4),
                Text(
                  estEnRetard
                      ? 'Échéance passée : ${DateFormat('dd MMM.', 'fr_FR').format(echeance).toLowerCase()}'
                      : 'Prévu : ${DateFormat('dd MMM. HH:mm', 'fr_FR').format(echeance)}',
                  style: TypographieApp.labelSm(
                    estEnRetard ? CouleursApp.corail : CouleursApp.muted,
                  ).copyWith(fontSize: 10),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          const Divider(height: 1, color: CouleursApp.outline),
          const SizedBox(height: 8),
          Row(
            children: [
              if (!estFait)
                Expanded(
                  child: TextButton.icon(
                    onPressed: () async {
                      await ref
                          .read(depotSuiviProvider)
                          .changerStatut(item.suivi.id, 'fait');
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Suivi marqué comme fait ✅'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.check, size: 16),
                    label: const Text('Marquer fait'),
                    style: TextButton.styleFrom(
                      foregroundColor: CouleursApp.bleuNuit,
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                )
              else
                Expanded(
                  child: TextButton.icon(
                    onPressed: () async {
                      await ref
                          .read(depotSuiviProvider)
                          .changerStatut(item.suivi.id, 'en_attente');
                    },
                    icon: const Icon(Icons.undo, size: 16),
                    label: const Text('Remettre en attente'),
                    style: TextButton.styleFrom(
                      foregroundColor: CouleursApp.muted,
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ),
              IconButton(
                onPressed: () async {
                  await ref
                      .read(depotSuiviProvider)
                      .supprimerSuivi(item.suivi.id);
                },
                icon: const Icon(Icons.delete_outline, size: 18),
                color: CouleursApp.muted,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}