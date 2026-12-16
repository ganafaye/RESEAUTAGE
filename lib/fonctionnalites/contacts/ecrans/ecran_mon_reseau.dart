import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../donnees/base_donnees.dart';
import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/composants/badge_statut.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../controleurs/controleur_contacts.dart';

class EcranMonReseau extends ConsumerWidget {
  const EcranMonReseau({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contactsAsync = ref.watch(listeContactsProvider);
    final recherche = ref.watch(filtreRechercheContactsProvider);
    final ongletActif = ref.watch(filtreOngletContactsProvider);
    final aRelancerIds = ref.watch(contactsARelancerProvider).value ?? <int>{};

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context, contactsAsync.value?.length ?? 0),
            const _BarreRechercheContacts(), // ✨ NOUVEAU widget amélioré
            _onglets(ref, ongletActif, contactsAsync.value?.length ?? 0),
            Expanded(
              child: contactsAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Erreur : $e')),
                data: (contacts) {
                  final filtres = _appliquerFiltres(
                      contacts, recherche, ongletActif, aRelancerIds);
                  if (filtres.isEmpty) return _etatVide();
                  return ListView.separated(
                    padding: const EdgeInsets.only(
                      left: EspacementsApp.pageMargin,
                      right: EspacementsApp.pageMargin,
                      top: 8,
                      bottom: EspacementsApp.navClearance,
                    ),
                    itemCount: filtres.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      return _carteContact(
                        context,
                        ref,
                        filtres[index],
                        aRelancerIds.contains(filtres[index].id),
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
  List<Contact> _appliquerFiltres(
    List<Contact> contacts,
    String recherche,
    int onglet,
    Set<int> aRelancerIds,
  ) {
    var result = contacts;

    if (recherche.isNotEmpty) {
      final q = recherche.toLowerCase();
      result = result.where((c) {
        return c.nomComplet.toLowerCase().contains(q) ||
            c.profession.toLowerCase().contains(q) ||
            c.organisation.toLowerCase().contains(q) ||
            c.domaine.toLowerCase().contains(q) ||
            c.competences.toLowerCase().contains(q);
      }).toList();
    }

    switch (onglet) {
      case 1:
        result = result.where((c) => c.favori).toList();
        break;
      case 2:
        final limite = DateTime.now().subtract(const Duration(days: 7));
        result = result.where((c) => c.creeLe.isAfter(limite)).toList();
        break;
      case 3:
        result = result.where((c) => aRelancerIds.contains(c.id)).toList();
        break;
    }

    return result;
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
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: CouleursApp.accentSoft,
                borderRadius: BorderRadius.circular(EspacementsApp.rLg),
              ),
              child: const Icon(Icons.people_outline,
                  size: 32, color: CouleursApp.bleuNuit),
            ),
            const SizedBox(height: EspacementsApp.gutterLg),
            Text('Aucun contact',
                style: TypographieApp.headlineMd(CouleursApp.bleuNuit)),
            const SizedBox(height: 4),
            Text('Ajoutez votre premier contact ou changez de filtre.',
                textAlign: TextAlign.center,
                style: TypographieApp.bodySm(CouleursApp.muted)),
          ],
        ),
      ),
    );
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
          Text(
            '$count CONTACTS · HORS LIGNE',
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(letterSpacing: 1.5, fontSize: 10),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text('Mon réseau',
                  style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
              const Spacer(),
              GestureDetector(
                onTap: () => context.go(RouteurApp.ajoutContact),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: CouleursApp.vertElectrique,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    border:
                        Border.all(color: CouleursApp.bleuNuit, width: 1.5),
                  ),
                  child: const Icon(Icons.person_add_alt_1,
                      size: 20, color: CouleursApp.bleuNuit),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ONGLETS + COMPTEURS
  // ───────────────────────────────────────────────
  Widget _onglets(WidgetRef ref, int actif, int count) {
    final nbRencontres = ref.watch(nombreRencontresProvider).value ?? 0;
    final nbRelances = ref.watch(nombreRelancesEnRetardProvider).value ?? 0;
    final onglets = ['Tous', 'Favoris', 'Récents', 'À recontacter'];

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(
              horizontal: EspacementsApp.pageMargin, vertical: 8),
          child: Row(
            children: List.generate(onglets.length, (index) {
              final estActif = actif == index;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => ref
                      .read(filtreOngletContactsProvider.notifier)
                      .state = index,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: estActif
                          ? CouleursApp.bleuNuit
                          : CouleursApp.surfaceSubtle,
                      borderRadius:
                          BorderRadius.circular(EspacementsApp.rFull),
                    ),
                    child: Text(
                      index == 0 ? 'Tous ($count)' : onglets[index],
                      style: TypographieApp.labelSm(
                        estActif ? CouleursApp.ivoire : CouleursApp.muted,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: EspacementsApp.pageMargin, vertical: 4),
          child: Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: CouleursApp.surfaceSubtle,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                ),
                child: Row(
                  children: [
                    Text('Rencontres ',
                        style: TypographieApp.labelSm(CouleursApp.bleuNuit)),
                    Text('$nbRencontres',
                        style: TypographieApp.labelSm(CouleursApp.muted)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => ref
                    .read(filtreOngletContactsProvider.notifier)
                    .state = 3,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: CouleursApp.coralSoft,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  ),
                  child: Row(
                    children: [
                      Text('Relances ',
                          style: TypographieApp.labelSm(CouleursApp.corail)),
                      Text('$nbRelances',
                          style: TypographieApp.labelSm(CouleursApp.corail)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // CARTE CONTACT (long press → menu Modifier/Supprimer)
  // ───────────────────────────────────────────────
  Widget _carteContact(
    BuildContext context,
    WidgetRef ref,
    Contact contact,
    bool aRelancer,
  ) {
    return GestureDetector(
      onTap: () => context.go('${RouteurApp.detailContact}/${contact.id}'),
      onLongPress: () => _menuContact(context, ref, contact), // ✨ NOUVEAU
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(
            color: aRelancer ? CouleursApp.corail : CouleursApp.outline,
            width: aRelancer ? 1.5 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AvatarCercle(
              nom: contact.nomComplet,
              taille: 48,
              avecBordure: false,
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
                          contact.nomComplet,
                          style: TypographieApp.titleMd(CouleursApp.bleuNuit),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          await toggleFavori(ref, contact);
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            contact.favori
                                ? Icons.star
                                : Icons.star_border,
                            size: 22,
                            color: contact.favori
                                ? CouleursApp.corail
                                : CouleursApp.grisBleute,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${contact.profession} · ${contact.organisation}',
                    style: TypographieApp.bodySm(CouleursApp.muted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (contact.domaine.isNotEmpty)
                        BadgeStatut(
                          texte: contact.domaine,
                          type: TypeBadge.neutre,
                        )
                      else
                        const BadgeStatut(
                          texte: 'Contact',
                          type: TypeBadge.neutre,
                        ),
                      if (aRelancer) ...[
                        const SizedBox(width: 6),
                        const BadgeStatut(
                          texte: 'À relancer',
                          type: TypeBadge.corail,
                        ),
                      ],
                      const Spacer(),
                      Text(
                        'Rencontré ${DateFormat('dd MMM.', 'fr_FR').format(contact.creeLe).toLowerCase()}',
                        style: TypographieApp.labelSm(CouleursApp.muted)
                            .copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // MENU CONTACT (long press)
  // ───────────────────────────────────────────────
  void _menuContact(BuildContext context, WidgetRef ref, Contact contact) {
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
              Text(contact.nomComplet,
                  style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text('${contact.profession} · ${contact.organisation}',
                  style: TypographieApp.bodySm(CouleursApp.muted),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 16),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                  side: const BorderSide(color: CouleursApp.outline),
                ),
                tileColor: CouleursApp.surfaceCard,
                leading:
                    const Icon(Icons.edit_outlined, color: CouleursApp.bleuNuit),
                title: Text('Modifier',
                    style: TypographieApp.labelLg(CouleursApp.bleuNuit)),
                trailing: const Icon(Icons.arrow_forward_ios,
                    size: 14, color: CouleursApp.muted),
                onTap: () {
                  Navigator.pop(ctx);
                  context
                      .go('${RouteurApp.detailContact}/${contact.id}/edition');
                },
              ),
              const SizedBox(height: 8),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                  side: BorderSide(color: CouleursApp.corail.withValues(alpha: 0.5)),
                ),
                tileColor: CouleursApp.coralSoft,
                leading: const Icon(Icons.delete_outline,
                    color: CouleursApp.corail),
                title: Text('Supprimer',
                    style: TypographieApp.labelLg(CouleursApp.corail)),
                trailing: const Icon(Icons.arrow_forward_ios,
                    size: 14, color: CouleursApp.corail),
                onTap: () {
                  Navigator.pop(ctx);
                  _confirmerSuppression(context, ref, contact);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmerSuppression(
      BuildContext context, WidgetRef ref, Contact contact) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Supprimer le contact ?'),
        content: Text(
          'Le contact "${contact.nomComplet}" sera définitivement supprimé, ainsi que ses rencontres et suivis associés. Cette action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () async {
              await ref
                  .read(depotContactProvider)
                  .supprimerContactAvecDonnees(contact.id);
              if (context.mounted) Navigator.pop(ctx);
            },
            child: const Text('Supprimer',
                style: TextStyle(color: CouleursApp.corail)),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────
// ✨ BARRE DE RECHERCHE AMÉLIORÉE
// ───────────────────────────────────────────────
class _BarreRechercheContacts extends ConsumerStatefulWidget {
  const _BarreRechercheContacts();

  @override
  ConsumerState<_BarreRechercheContacts> createState() =>
      _BarreRechercheContactsState();
}

class _BarreRechercheContactsState
    extends ConsumerState<_BarreRechercheContacts> {
  final _ctrl = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;
  bool _aFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
    // Restaure la valeur si le provider en a déjà une
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final actuel = ref.read(filtreRechercheContactsProvider);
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
    setState(() {}); // pour afficher/masquer le bouton ✕

    // Debounce 250ms
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      ref.read(filtreRechercheContactsProvider.notifier).state = value;
    });
  }

  void _effacer() {
    _ctrl.clear();
    _debounce?.cancel();
    ref.read(filtreRechercheContactsProvider.notifier).state = '';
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
                  hintText: 'Rechercher un contact...',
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