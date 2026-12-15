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
  final _rechercheCtrl = TextEditingController();

  @override
  void dispose() {
    _rechercheCtrl.dispose();
    super.dispose();
  }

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
            _barreRecherche(),
            _filtres(),
            Expanded(
              child: rencontresAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Erreur : $e')),
                data: (rencontres) {
                  final filtrees = _appliquerFiltres(rencontres, recherche, filtre);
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

    // 1. Filtre texte
    if (recherche.trim().isNotEmpty) {
      final q = recherche.toLowerCase();
      result = result.where((r) {
        return r.contact.nomComplet.toLowerCase().contains(q) ||
            r.contact.organisation.toLowerCase().contains(q) ||
            r.rencontre.sujets.toLowerCase().contains(q) ||
            r.rencontre.contexte.toLowerCase().contains(q) ||
            r.rencontre.lieu.toLowerCase().contains(q) ||
            r.rencontre.prochaineAction.toLowerCase().contains(q) ||
            // ✨ NEW : recherche aussi dans les libellés de suivi
            r.suivis.any((s) => s.libelle.toLowerCase().contains(q));
      }).toList();
    }

    // 2. Filtre par onglet
    switch (filtre) {
      case 1:
        // Favoris : contact favori
        result = result.where((r) => r.contact.favori).toList();
        break;
      case 2:
        // ✨ NEW : Avec suivi → suivi en attente OU prochaineAction définie
        result = result
            .where((r) =>
                r.suivisEnAttente.isNotEmpty ||
                r.rencontre.prochaineAction.trim().isNotEmpty)
            .toList();
        break;
      case 3:
        // Ce mois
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
  // RECHERCHE
  // ───────────────────────────────────────────────
  Widget _barreRecherche() {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin, vertical: 8),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
          border: Border.all(color: CouleursApp.outline),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const Icon(Icons.search, size: 18, color: CouleursApp.grisBleute),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _rechercheCtrl,
                onChanged: (val) =>
                    ref.read(rechercheRencontresProvider.notifier).state = val,
                style: TypographieApp.bodyMd(CouleursApp.bleuNuit),
                decoration: InputDecoration(
                  hintText: 'Rechercher une personne, un sujet...',
                  hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            if (_rechercheCtrl.text.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _rechercheCtrl.clear();
                  ref.read(rechercheRencontresProvider.notifier).state = '';
                },
                child:
                    const Icon(Icons.close, size: 16, color: CouleursApp.muted),
              ),
          ],
        ),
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

    // ✨ NEW : point coloré basé sur le VRAI statut des suivis
    //  - Vert électrique : contact favori
    //  - Corail : au moins un suivi en retard
    //  - Corail doux/atténué : suivi en attente (pas encore en retard)
    //  - Bleu nuit : rien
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
          // Ligne verticale + point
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
                    border: Border.all(
                        color: CouleursApp.bleuNuit, width: 1),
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
          // Carte
          Expanded(
            child: GestureDetector(
              onTap: () => context
                  .go('${RouteurApp.detailContact}/${r.contact.id}'),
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
                    // ✨ NEW : section Suivi(s) — vraie source Suivi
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
  // ✨ SECTION SUIVIS (vraie source : table Suivi)
  // ───────────────────────────────────────────────
  List<Widget> _sectionSuivis(BuildContext context, RencontreAvecContact r) {
    // Cas 1 : Le contact a des suivis en attente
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

    // Cas 2 : Pas de suivi mais prochaineAction définie (fallback)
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

    // Cas 3 : Rien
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
        trailing:
            const Icon(Icons.arrow_forward_ios, size: 14, color: CouleursApp.muted),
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