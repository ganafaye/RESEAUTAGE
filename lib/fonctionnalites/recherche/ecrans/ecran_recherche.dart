import 'dart:async';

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

class EcranRecherche extends ConsumerWidget {
  const EcranRecherche({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resultatsAsync = ref.watch(resultatsRechercheProvider);
    final query = ref.watch(queryRechercheProvider);
    final filtre = ref.watch(filtreRechercheProvider);
    final compteurs = ref.watch(compteursRechercheProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context),
            const _BarreRechercheGlobale(), // ✨ NOUVEAU widget amélioré
            if (query.isNotEmpty) ...[
              _enteteResultats(resultatsAsync, query, filtre),
              _filtres(ref, filtre, compteurs),
            ],
            Expanded(
              child: query.isEmpty
                  ? _etatInitial()
                  : resultatsAsync.when(
                      loading: () => const Center(
                          child: CircularProgressIndicator()),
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
              child: const Icon(Icons.arrow_back,
                  size: 16, color: CouleursApp.bleuNuit),
            ),
          ),
          const SizedBox(width: 12),
          Text('Recherche',
              style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE RÉSULTATS
  // ───────────────────────────────────────────────
  Widget _enteteResultats(
    AsyncValue<List<ResultatRecherche>> async,
    String query,
    String filtre,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        EspacementsApp.pageMargin,
        8,
        EspacementsApp.pageMargin,
        0,
      ),
      child: async.when(
        loading: () => Text(
          'Recherche en cours...',
          style: TypographieApp.bodySm(CouleursApp.muted),
        ),
        error: (_, __) => const SizedBox.shrink(),
        data: (results) {
          final filtered = _filtrer(results, filtre);
          final n = filtered.length;
          final mot = n == 1 ? 'résultat' : 'résultats';
          return Text(
            '$n $mot pour « $query »',
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(fontSize: 11),
          );
        },
      ),
    );
  }

  // ───────────────────────────────────────────────
  // FILTRES PAR TYPE (avec compteurs)
  // ───────────────────────────────────────────────
  Widget _filtres(
      WidgetRef ref, String actif, Map<String, int> compteurs) {
    final types = [
      ('tout', 'Tout'),
      ('contact', 'Contacts'),
      ('rencontre', 'Rencontres'),
      ('suivi', 'Suivis'),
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
          final count = compteurs[t.$1] ?? 0;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () =>
                  ref.read(filtreRechercheProvider.notifier).state = t.$1,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: estActif
                      ? CouleursApp.bleuNuit
                      : CouleursApp.surfaceSubtle,
                  borderRadius: BorderRadius.circular(EspacementsApp.rFull),
                ),
                child: Text(
                  '${t.$2} ($count)',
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
  List<ResultatRecherche> _filtrer(
      List<ResultatRecherche> resultats, String filtre) {
    if (filtre == 'tout') return resultats;
    return resultats.where((r) => r.type == filtre).toList();
  }

  // ───────────────────────────────────────────────
  // ÉTAT INITIAL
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
              child: const Icon(Icons.search,
                  size: 32, color: CouleursApp.bleuNuit),
            ),
            const SizedBox(height: EspacementsApp.gutterLg),
            Text('Que cherchez-vous ?',
                style: TypographieApp.headlineMd(CouleursApp.bleuNuit)),
            const SizedBox(height: EspacementsApp.gutterSm),
            Text(
              'Recherchez dans vos contacts, rencontres, suivis et événements. Ex : "SIPEN", "Flutter", "Data Engineer".',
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
            const Icon(Icons.search_off,
                size: 48, color: CouleursApp.grisBleute),
            const SizedBox(height: EspacementsApp.gutterMd),
            Text('Aucun résultat',
                style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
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
      itemBuilder: (context, index) => _carteResultat(context, resultats[index]),
    );
  }

  Widget _carteResultat(BuildContext context, ResultatRecherche r) {
    final (icone, couleur, libelle, typeBadge) = switch (r.type) {
      'contact' => (Icons.person, CouleursApp.bleuNuit, 'Contact', TypeBadge.fonce),
      'rencontre' => (
          Icons.handshake_outlined,
          CouleursApp.vertElectrique,
          'Rencontre',
          TypeBadge.doux
        ),
      'suivi' => (
          Icons.schedule_send,
          CouleursApp.corail,
          'Suivi',
          TypeBadge.corail
        ),
      'evenement' => (Icons.event, CouleursApp.corail, 'Événement', TypeBadge.corail),
      _ => (Icons.circle, CouleursApp.muted, '?', TypeBadge.neutre),
    };

    return GestureDetector(
      onTap: () {
        switch (r.type) {
          case 'contact':
            context.go('${RouteurApp.detailContact}/${r.id}');
            break;
          case 'rencontre':
          case 'suivi':
            final cible = r.parentId ?? r.id;
            context.go('${RouteurApp.detailContact}/$cible');
            break;
          case 'evenement':
            context.go('${RouteurApp.agendaDetail}/${r.id}');
            break;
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
            r.type == 'contact'
                ? AvatarCercle(nom: r.titre, taille: 44, avecBordure: false)
                : Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: couleur.withValues(alpha: 0.15),
                      borderRadius:
                          BorderRadius.circular(EspacementsApp.rSm),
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
                      BadgeStatut(texte: libelle, type: typeBadge),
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
                      style: TypographieApp.labelSm(CouleursApp.grisBleute)
                          .copyWith(fontSize: 10),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (r.date != null) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined,
                            size: 10, color: CouleursApp.muted),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('dd MMM yyyy', 'fr_FR').format(r.date!),
                          style: TypographieApp.labelSm(CouleursApp.muted)
                              .copyWith(fontSize: 10),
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

// ───────────────────────────────────────────────
// ✨ BARRE DE RECHERCHE AMÉLIORÉE (focus + debounce)
// ───────────────────────────────────────────────
class _BarreRechercheGlobale extends ConsumerStatefulWidget {
  const _BarreRechercheGlobale();

  @override
  ConsumerState<_BarreRechercheGlobale> createState() =>
      _BarreRechercheGlobaleState();
}

class _BarreRechercheGlobaleState
    extends ConsumerState<_BarreRechercheGlobale> {
  final _ctrl = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;
  bool _aFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);

    // Auto-focus à l'ouverture
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
      // Restaure la valeur si on revient sur l'écran
      final actuel = ref.read(queryRechercheProvider);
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
    setState(() {}); // afficher/masquer le bouton ✕

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      ref.read(queryRechercheProvider.notifier).state = value;
    });
  }

  void _effacer() {
    _ctrl.clear();
    _debounce?.cancel();
    ref.read(queryRechercheProvider.notifier).state = '';
    setState(() {});
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: EspacementsApp.pageMargin,
        vertical: 8,
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        height: 52,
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
        padding: const EdgeInsets.symmetric(horizontal: 14),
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
                  hintText: 'Nom, sujet, événement, mot-clé...',
                  hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  isCollapsed: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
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