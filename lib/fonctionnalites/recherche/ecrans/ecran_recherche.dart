import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../donnees/depots/depot_recherche.dart';
import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/composants/badge_statut.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../controleurs/controleur_recherche.dart';

class EcranRecherche extends ConsumerStatefulWidget {
  const EcranRecherche({super.key});

  @override
  ConsumerState<EcranRecherche> createState() => _EcranRechercheState();
}

class _EcranRechercheState extends ConsumerState<EcranRecherche> {
  final _ctrl = TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    // Auto-focus à l'ouverture
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resultatsAsync = ref.watch(resultatsRechercheProvider);
    final query = ref.watch(queryRechercheProvider);
    final filtre = ref.watch(filtreRechercheProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context),
            _barreRecherche(),
            if (query.isNotEmpty) _filtres(ref, filtre),
            Expanded(
              child: query.isEmpty
                  ? _etatInitial()
                  : resultatsAsync.when(
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (e, _) => Center(child: Text('Erreur : $e')),
                      data: (resultats) {
                        final filtres = _filtrer(resultats, filtre);
                        if (filtres.isEmpty) return _etatVide();
                        return _listeResultats(filtres);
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
      child: Row(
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
              child: const Icon(Icons.arrow_back, size: 16, color: CouleursApp.bleuNuit),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Recherche',
            style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // BARRE DE RECHERCHE
  // ───────────────────────────────────────────────
  Widget _barreRecherche() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: EspacementsApp.pageMargin,
        vertical: 8,
      ),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
          border: Border.all(color: CouleursApp.bleuNuit, width: 1.5),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            const Icon(Icons.search, size: 20, color: CouleursApp.bleuNuit),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _ctrl,
                focusNode: _focus,
                onChanged: (val) =>
                    ref.read(queryRechercheProvider.notifier).state = val,
                style: TypographieApp.bodyMd(CouleursApp.bleuNuit),
                decoration: InputDecoration(
                  hintText: 'Nom, sujet, événement, mot-clé...',
                  hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            if (_ctrl.text.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _ctrl.clear();
                  ref.read(queryRechercheProvider.notifier).state = '';
                },
                child: const Icon(Icons.close, size: 18, color: CouleursApp.muted),
              ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // FILTRES PAR TYPE
  // ───────────────────────────────────────────────
  Widget _filtres(WidgetRef ref, String actif) {
    final types = [
      ('tout', 'Tout'),
      ('contact', 'Contacts'),
      ('rencontre', 'Rencontres'),
      ('evenement', 'Événements'),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: EspacementsApp.pageMargin,
        vertical: 8,
      ),
      child: Row(
        children: types.map((t) {
          final estActif = actif == t.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () =>
                  ref.read(filtreRechercheProvider.notifier).state = t.$1,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: estActif ? CouleursApp.bleuNuit : CouleursApp.surfaceSubtle,
                  borderRadius: BorderRadius.circular(EspacementsApp.rFull),
                ),
                child: Text(
                  t.$2,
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
  // FILTRAGE
  // ───────────────────────────────────────────────
  List<ResultatRecherche> _filtrer(List<ResultatRecherche> resultats, String filtre) {
    if (filtre == 'tout') return resultats;
    return resultats.where((r) => r.type == filtre).toList();
  }

  // ───────────────────────────────────────────────
  // ÉTAT INITIAL (avant de taper)
  // ───────────────────────────────────────────────
  Widget _etatInitial() {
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
                border: Border.all(color: CouleursApp.vertElectrique, width: 1.5),
              ),
              child: const Icon(Icons.search, size: 32, color: CouleursApp.bleuNuit),
            ),
            const SizedBox(height: EspacementsApp.gutterLg),
            Text(
              'Que cherchez-vous ?',
              style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
            ),
            const SizedBox(height: EspacementsApp.gutterSm),
            Text(
              'Recherchez dans vos contacts, rencontres et événements. Ex : "SIPEN", "Flutter", "Data Engineer".',
              textAlign: TextAlign.center,
              style: TypographieApp.bodyMd(CouleursApp.muted),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ÉTAT VIDE
  // ───────────────────────────────────────────────
  Widget _etatVide() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(EspacementsApp.gutterXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 48, color: CouleursApp.grisBleute),
            const SizedBox(height: EspacementsApp.gutterMd),
            Text(
              'Aucun résultat',
              style: TypographieApp.titleMd(CouleursApp.bleuNuit),
            ),
            const SizedBox(height: EspacementsApp.gutterXs),
            Text(
              'Essayez un autre mot-clé ou changez de filtre.',
              textAlign: TextAlign.center,
              style: TypographieApp.bodySm(CouleursApp.muted),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // LISTE DES RÉSULTATS
  // ───────────────────────────────────────────────
  Widget _listeResultats(List<ResultatRecherche> resultats) {
    return ListView.separated(
      padding: const EdgeInsets.only(
        left: EspacementsApp.pageMargin,
        right: EspacementsApp.pageMargin,
        top: 8,
        bottom: EspacementsApp.navClearance,
      ),
      itemCount: resultats.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) => _carteResultat(resultats[index]),
    );
  }

  Widget _carteResultat(ResultatRecherche r) {
    final (icone, couleur, libelle) = switch (r.type) {
      'contact' => (Icons.person, CouleursApp.bleuNuit, 'Contact'),
      'rencontre' => (Icons.handshake_outlined, CouleursApp.vertElectrique, 'Rencontre'),
      'evenement' => (Icons.event, CouleursApp.corail, 'Événement'),
      _ => (Icons.circle, CouleursApp.muted, '?'),
    };

    return GestureDetector(
      onTap: () {
        if (r.type == 'contact') {
          context.go('${RouteurApp.detailContact}/${r.id}');
        } else if (r.type == 'evenement') {
          context.go('${RouteurApp.agendaDetail}/${r.id}');
        } else if (r.type == 'rencontre') {
          context.go(RouteurApp.rencontres);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(color: CouleursApp.outline),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icône ou avatar
            r.type == 'contact'
                ? AvatarCercle(nom: r.titre, taille: 44, avecBordure: false)
                : Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: couleur.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                    ),
                    child: Icon(icone, size: 22, color: couleur),
                  ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          r.titre,
                          style: TypographieApp.titleMd(CouleursApp.bleuNuit),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      BadgeStatut(
                        texte: libelle,
                        type: r.type == 'contact'
                            ? TypeBadge.fonce
                            : r.type == 'rencontre'
                                ? TypeBadge.doux
                                : TypeBadge.corail,
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    r.sousTitre,
                    style: TypographieApp.bodySm(CouleursApp.muted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (r.extrait != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      r.extrait!,
                      style: TypographieApp.labelSm(CouleursApp.grisBleute).copyWith(fontSize: 10),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (r.date != null) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined, size: 10, color: CouleursApp.muted),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('dd MMM yyyy', 'fr_FR').format(r.date!),
                          style: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 10),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}