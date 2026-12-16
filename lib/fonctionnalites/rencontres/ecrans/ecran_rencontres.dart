import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../donnees/base_donnees.dart';
import '../../../donnees/depots/depot_rencontre.dart';
import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/composants/badge_statut.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../contacts/controleurs/controleur_contacts.dart';
import '../controleurs/controleur_rencontres.dart';

class EcranRencontres extends ConsumerStatefulWidget {
  const EcranRencontres({super.key});

  @override
  ConsumerState<EcranRencontres> createState() => _EcranRencontresState();
}

class _EcranRencontresState extends ConsumerState<EcranRencontres> {
  @override
  Widget build(BuildContext context) {
    final rencontresAsync = ref.watch(listeRencontresProvider);
    final recherche = ref.watch(rechercheRencontresProvider);
    final filtre = ref.watch(filtreRencontresProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context, rencontresAsync.value?.length ?? 0),
            const _BarreRechercheRencontres(), // ✨ NOUVEAU widget amélioré
            _filtres(),
            Expanded(
              child: rencontresAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Erreur : $e')),
                data: (rencontres) {
                  final filtrees =
                      _appliquerFiltres(rencontres, recherche, filtre);
                  if (filtrees.isEmpty) {
                    return _etatVide(recherche.isNotEmpty);
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.only(
                      left: EspacementsApp.pageMargin,
                      right: EspacementsApp.pageMargin,
                      top: 16,
                      bottom: EspacementsApp.navClearance,
                    ),
                    itemCount: filtrees.length,
                    itemBuilder: (context, index) {
                      return _itemTimeline(
                        context,
                        filtrees[index],
                        index == filtrees.length - 1,
                      );
                    },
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
  // FILTRAGE
  // ───────────────────────────────────────────────
  List<RencontreAvecContact> _appliquerFiltres(
    List<RencontreAvecContact> rencontres,
    String recherche,
    int filtre,
  ) {
    var result = rencontres;

    if (recherche.trim().isNotEmpty) {
      final q = recherche.toLowerCase();
      result = result.where((r) {
        return r.contact.nomComplet.toLowerCase().contains(q) ||
            r.contact.organisation.toLowerCase().contains(q) ||
            r.rencontre.sujets.toLowerCase().contains(q) ||
            r.rencontre.contexte.toLowerCase().contains(q) ||
            r.rencontre.lieu.toLowerCase().contains(q) ||
            r.rencontre.prochaineAction.toLowerCase().contains(q) ||
            r.suivis.any((s) => s.libelle.toLowerCase().contains(q));
      }).toList();
    }

    switch (filtre) {
      case 1:
        result = result.where((r) => r.contact.favori).toList();
        break;
      case 2:
        result = result
            .where((r) =>
                r.suivisEnAttente.isNotEmpty ||
                r.rencontre.prochaineAction.trim().isNotEmpty)
            .toList();
        break;
      case 3:
        final now = DateTime.now();
        result = result
            .where((r) =>
                r.rencontre.dateHeure.month == now.month &&
                r.rencontre.dateHeure.year == now.year)
            .toList();
        break;
    }

    return result;
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context, int count) {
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
          GestureDetector(
            onTap: () => context.go(RouteurApp.accueil),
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
          const SizedBox(height: 12),
          Text('MÉMOIRE RELATIONNELLE',
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(letterSpacing: 1.5, fontSize: 10)),
          const SizedBox(height: 4),
          Row(
            children: [
              Text('Rencontres',
                  style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () => context.go(RouteurApp.nouvelleRencontre),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Nouvelle'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CouleursApp.accentSoft,
                  foregroundColor: CouleursApp.onAccentSoft,
                  elevation: 0,
                  side: const BorderSide(
                      color: CouleursApp.vertElectrique, width: 1),
                  shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(EspacementsApp.rXs)),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  minimumSize: const Size(0, 32),
                  textStyle: TypographieApp.labelSm(CouleursApp.onAccentSoft),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // FILTRES
  // ───────────────────────────────────────────────
  Widget _filtres() {
    final actif = ref.watch(filtreRencontresProvider);
    final filtres = [
      ('Toutes', 0),
      ('Favoris', 1),
      ('Avec suivi', 2),
      ('Ce mois', 3),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin, vertical: 8),
      child: Row(
        children: filtres.map((f) {
          final estActif = actif == f.$2;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () =>
                  ref.read(filtreRencontresProvider.notifier).state = f.$2,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: estActif
                      ? CouleursApp.bleuNuit
                      : CouleursApp.surfaceSubtle,
                  borderRadius: BorderRadius.circular(EspacementsApp.rFull),
                ),
                child: Text(
                  f.$1,
                  style: TypographieApp.labelSm(
                    estActif ? CouleursApp.ivoire : CouleursApp.muted,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ÉTAT VIDE
  // ───────────────────────────────────────────────
  Widget _etatVide(bool estRecherche) {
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
              child: Icon(
                estRecherche ? Icons.search_off : Icons.handshake_outlined,
                size: 32,
                color: CouleursApp.bleuNuit,
              ),
            ),
            const SizedBox(height: EspacementsApp.gutterLg),
            Text(
              estRecherche ? 'Aucun résultat' : 'Aucune rencontre',
              style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
            ),
            const SizedBox(height: 4),
            Text(
              estRecherche
                  ? 'Essayez un autre mot-clé ou changez de filtre.'
                  : 'Enregistrez votre première rencontre.',
              textAlign: TextAlign.center,
              style: TypographieApp.bodySm(CouleursApp.muted),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ITEM TIMELINE
  // ───────────────────────────────────────────────
  Widget _itemTimeline(
    BuildContext context,
    RencontreAvecContact r,
    bool estDernier,
  ) {
    final dateStr = DateFormat('dd MMM · HH:mm', 'fr_FR')
        .format(r.rencontre.dateHeure)
        .toUpperCase();

    Color couleurPoint;
    if (r.contact.favori) {
      couleurPoint = CouleursApp.vertElectrique;
    } else if (r.aSuiviEnRetard) {
      couleurPoint = CouleursApp.corail;
    } else if (r.suivisEnAttente.isNotEmpty ||
        r.rencontre.prochaineAction.trim().isNotEmpty) {
      couleurPoint = CouleursApp.corail.withValues(alpha: 0.5);
    } else {
      couleurPoint = CouleursApp.bleuNuit;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 16,
            child: Column(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(top: 20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: couleurPoint,
                    border:
                        Border.all(color: CouleursApp.bleuNuit, width: 1),
                  ),
                ),
                if (!estDernier)
                  Expanded(
                    child: Center(
                      child: Container(
                        width: 2,
                        color: CouleursApp.bleuNuit.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () => context
                  .go('${RouteurApp.detailContact}/${r.contact.id}'),
              // ✨ Long press → menu (Voir / Modifier / Supprimer)
              onLongPress: () => _menuRencontre(context, ref, r),
              child: Container(
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CouleursApp.surfaceCard,
                  borderRadius: BorderRadius.circular(EspacementsApp.rMd),
                  border: Border.all(color: CouleursApp.outline),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          dateStr,
                          style: TypographieApp.monoSm(CouleursApp.muted)
                              .copyWith(fontSize: 10),
                        ),
                        const Spacer(),
                        if (r.rencontre.contexte.isNotEmpty)
                          BadgeStatut(
                            texte: r.rencontre.contexte,
                            type: TypeBadge.accent,
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        AvatarCercle(
                          nom: r.contact.nomComplet,
                          taille: 32,
                          avecBordure: false,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                r.contact.nomComplet,
                                style: TypographieApp.titleMd(
                                    CouleursApp.bleuNuit),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                r.contact.organisation,
                                style: TypographieApp.labelSm(
                                        CouleursApp.muted)
                                    .copyWith(fontSize: 10),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        // ✨ NOUVEAU : bouton ✏️ Éditer
                        GestureDetector(
                          onTap: () => context.go(
                              '${RouteurApp.editionRencontre}/${r.rencontre.id}/edition'),
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              Icons.edit_outlined,
                              size: 18,
                              color: CouleursApp.grisBleute,
                            ),
                          ),
                        ),
                        // ⭐ Favori
                        GestureDetector(
                          onTap: () async {
                            await toggleFavori(ref, r.contact);
                          },
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              r.contact.favori
                                  ? Icons.star
                                  : Icons.star_border,
                              size: 22,
                              color: r.contact.favori
                                  ? CouleursApp.corail
                                  : CouleursApp.grisBleute,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Sujets : ${r.rencontre.sujets}',
                      style: TypographieApp.bodySm(CouleursApp.bleuNuit),
                    ),
                    ..._sectionSuivis(context, r),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // SECTION SUIVIS
  // ───────────────────────────────────────────────
  List<Widget> _sectionSuivis(BuildContext context, RencontreAvecContact r) {
    if (r.suivisEnAttente.isNotEmpty) {
      return [
        const SizedBox(height: 12),
        const Divider(color: CouleursApp.outline, height: 1),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              r.aSuiviEnRetard
                  ? Icons.warning_amber_rounded
                  : Icons.schedule_send,
              size: 14,
              color: r.aSuiviEnRetard
                  ? CouleursApp.corail
                  : CouleursApp.bleuNuit,
            ),
            const SizedBox(width: 6),
            Text(
              r.suivisEnAttente.length > 1
                  ? '${r.suivisEnAttente.length} suivis en attente'
                  : 'Suivi en attente',
              style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                  .copyWith(fontSize: 11, fontWeight: FontWeight.w700),
            ),
            const Spacer(),
            if (r.aSuiviEnRetard)
              const BadgeStatut(texte: 'En retard', type: TypeBadge.corail),
          ],
        ),
        const SizedBox(height: 6),
        ...r.suivisEnAttente.take(2).map((s) => _ligneSuivi(s)),
        if (r.suivisEnAttente.length > 2)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              '+ ${r.suivisEnAttente.length - 2} autre${r.suivisEnAttente.length - 2 > 1 ? 's' : ''}',
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(fontSize: 10),
            ),
          ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: () => _ouvrirBottomSheetRelance(context, r.contact),
            child: Text(
              'Relancer',
              style: TypographieApp.labelSm(CouleursApp.bleuNuit).copyWith(
                fontSize: 11,
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ];
    }

    if (r.rencontre.prochaineAction.trim().isNotEmpty) {
      return [
        const SizedBox(height: 12),
        const Divider(color: CouleursApp.outline, height: 1),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(
              'Suivi : ',
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(fontSize: 11),
            ),
            Expanded(
              child: Text(
                r.rencontre.prochaineAction,
                style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                    .copyWith(fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            GestureDetector(
              onTap: () => _ouvrirBottomSheetRelance(context, r.contact),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  'Relancer',
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                      .copyWith(
                    fontSize: 11,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ];
    }

    return [];
  }

  Widget _ligneSuivi(Suivi s) {
    final enRetard =
        s.echeance != null && s.echeance!.isBefore(DateTime.now());
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            enRetard ? Icons.warning_amber_rounded : Icons.schedule,
            size: 14,
            color: enRetard ? CouleursApp.corail : CouleursApp.bleuNuit,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.libelle,
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                      .copyWith(fontSize: 11, fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (s.echeance != null)
                  Text(
                    enRetard
                        ? 'Échéance passée : ${DateFormat('dd MMM.', 'fr_FR').format(s.echeance!).toLowerCase()}'
                        : 'Prévu : ${DateFormat('dd MMM. HH:mm', 'fr_FR').format(s.echeance!)}',
                    style: TypographieApp.labelSm(
                      enRetard ? CouleursApp.corail : CouleursApp.muted,
                    ).copyWith(fontSize: 10),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // MENU RENCONTRE (long press)
  // ───────────────────────────────────────────────
  void _menuRencontre(
      BuildContext context, WidgetRef ref, RencontreAvecContact r) {
    showModalBottomSheet(
      context: context,
      backgroundColor: CouleursApp.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(EspacementsApp.pageMargin),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: CouleursApp.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(r.contact.nomComplet,
                  style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text(
                '${DateFormat('dd MMM yyyy · HH:mm', 'fr_FR').format(r.rencontre.dateHeure)}${r.rencontre.contexte.isNotEmpty ? ' · ${r.rencontre.contexte}' : ''}',
                style: TypographieApp.bodySm(CouleursApp.muted),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),
              _optionMenu(
                ctx,
                Icons.person_outline,
                'Voir le contact',
                () {
                  Navigator.pop(ctx);
                  context.go('${RouteurApp.detailContact}/${r.contact.id}');
                },
              ),
              _optionMenu(
                ctx,
                Icons.edit_outlined,
                'Modifier la rencontre',
                () {
                  Navigator.pop(ctx);
                  context.go(
                      '${RouteurApp.editionRencontre}/${r.rencontre.id}/edition');
                },
              ),
              _optionMenu(
                ctx,
                Icons.delete_outline,
                'Supprimer',
                () {
                  Navigator.pop(ctx);
                  _confirmerSuppressionRencontre(context, ref, r);
                },
                couleur: CouleursApp.corail,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _optionMenu(
    BuildContext ctx,
    IconData icone,
    String label,
    VoidCallback onTap, {
    Color? couleur,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
          side: BorderSide(
            color: couleur != null
                ? couleur.withValues(alpha: 0.5)
                : CouleursApp.outline,
          ),
        ),
        tileColor:
            couleur != null ? CouleursApp.coralSoft : CouleursApp.surfaceCard,
        leading: Icon(icone, color: couleur ?? CouleursApp.bleuNuit),
        title: Text(label,
            style: TypographieApp.labelLg(couleur ?? CouleursApp.bleuNuit)),
        trailing: Icon(Icons.arrow_forward_ios,
            size: 14, color: couleur ?? CouleursApp.muted),
        onTap: onTap,
      ),
    );
  }

  void _confirmerSuppressionRencontre(
      BuildContext context, WidgetRef ref, RencontreAvecContact r) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Supprimer cette rencontre ?'),
        content: Text(
          'La rencontre avec ${r.contact.nomComplet} du ${DateFormat('dd MMM yyyy', 'fr_FR').format(r.rencontre.dateHeure)} sera définitivement supprimée.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () async {
              await ref
                  .read(depotRencontreProvider)
                  .supprimerRencontre(r.rencontre.id);
              if (context.mounted) Navigator.pop(ctx);
            },
            child: const Text('Supprimer',
                style: TextStyle(color: CouleursApp.corail)),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // BOTTOM SHEET RELANCE
  // ───────────────────────────────────────────────
  void _ouvrirBottomSheetRelance(BuildContext context, Contact contact) {
    showModalBottomSheet(
      context: context,
      backgroundColor: CouleursApp.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(EspacementsApp.pageMargin),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: CouleursApp.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Relancer ${contact.nomComplet}',
                  style: TypographieApp.headlineMd(CouleursApp.bleuNuit)),
              const SizedBox(height: 4),
              Text('Choisissez un canal de communication',
                  style: TypographieApp.bodySm(CouleursApp.muted)),
              const SizedBox(height: 20),
              if (contact.telephone.isNotEmpty)
                _optionRelance(
                  ctx,
                  Icons.phone,
                  'Appeler',
                  'tel:${contact.telephone}',
                ),
              if (contact.telephone.isNotEmpty)
                _optionRelance(
                  ctx,
                  Icons.message,
                  'SMS',
                  'sms:${contact.telephone}',
                ),
              if (contact.telephone.isNotEmpty)
                _optionRelance(
                  ctx,
                  Icons.chat,
                  'WhatsApp',
                  'https://wa.me/${contact.telephone.replaceAll(RegExp(r'[^\d]'), '')}',
                ),
              if (contact.email.isNotEmpty)
                _optionRelance(
                  ctx,
                  Icons.email,
                  'Email',
                  'mailto:${contact.email}',
                ),
              if (contact.telephone.isEmpty && contact.email.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Aucun moyen de contact renseigné pour ce contact.',
                    textAlign: TextAlign.center,
                    style: TypographieApp.bodySm(CouleursApp.muted),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _optionRelance(
    BuildContext ctx,
    IconData icone,
    String libelle,
    String url,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
          side: const BorderSide(color: CouleursApp.outline),
        ),
        tileColor: CouleursApp.surfaceCard,
        leading: Icon(icone, color: CouleursApp.bleuNuit),
        title: Text(libelle,
            style: TypographieApp.labelLg(CouleursApp.bleuNuit)),
        trailing: const Icon(Icons.arrow_forward_ios,
            size: 14, color: CouleursApp.muted),
        onTap: () async {
          Navigator.pop(ctx);
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
      ),
    );
  }
}

// ───────────────────────────────────────────────
// ✨ BARRE DE RECHERCHE AMÉLIORÉE
// ───────────────────────────────────────────────
class _BarreRechercheRencontres extends ConsumerStatefulWidget {
  const _BarreRechercheRencontres();

  @override
  ConsumerState<_BarreRechercheRencontres> createState() =>
      _BarreRechercheRencontresState();
}

class _BarreRechercheRencontresState
    extends ConsumerState<_BarreRechercheRencontres> {
  final _ctrl = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;
  bool _aFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final actuel = ref.read(rechercheRencontresProvider);
      if (actuel.isNotEmpty && _ctrl.text.isEmpty) {
        _ctrl.text = actuel;
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() => _aFocus = _focusNode.hasFocus);
  }

  void _onChanged(String value) {
    setState(() {});

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      ref.read(rechercheRencontresProvider.notifier).state = value;
    });
  }

  void _effacer() {
    _ctrl.clear();
    _debounce?.cancel();
    ref.read(rechercheRencontresProvider.notifier).state = '';
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin, vertical: 8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        height: 48,
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
          border: Border.all(
            color: _aFocus ? CouleursApp.bleuNuit : CouleursApp.outline,
            width: _aFocus ? 1.5 : 1,
          ),
          boxShadow: _aFocus
              ? [
                  BoxShadow(
                    color: CouleursApp.bleuNuit.withValues(alpha: 0.08),
                    offset: const Offset(0, 2),
                    blurRadius: 6,
                  ),
                ]
              : null,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Icon(
              Icons.search,
              size: 20,
              color: _aFocus ? CouleursApp.bleuNuit : CouleursApp.grisBleute,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _ctrl,
                focusNode: _focusNode,
                onChanged: _onChanged,
                textInputAction: TextInputAction.search,
                style: TypographieApp.bodyMd(CouleursApp.bleuNuit),
                decoration: InputDecoration(
                  hintText: 'Rechercher une personne, un sujet...',
                  hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  isCollapsed: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            if (_ctrl.text.isNotEmpty)
              GestureDetector(
                onTap: _effacer,
                behavior: HitTestBehavior.opaque,
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(
                    Icons.close,
                    size: 18,
                    color: CouleursApp.muted,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}