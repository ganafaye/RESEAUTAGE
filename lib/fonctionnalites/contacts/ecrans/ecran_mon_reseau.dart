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

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context, contactsAsync.value?.length ?? 0),
            _barreRecherche(ref, recherche),
            _onglets(ref, ongletActif, contactsAsync.value?.length ?? 0),
            Expanded(
              child: contactsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Erreur : $e')),
                data: (contacts) {
                  final filtres = _appliquerFiltres(contacts, recherche, ongletActif);
                  if (filtres.isEmpty) {
                    return const Center(child: Text('Aucun contact trouvé.'));
                  }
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
                      return _carteContact(context, filtres[index]);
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

  List<Contact> _appliquerFiltres(List<Contact> contacts, String recherche, int onglet) {
    var result = contacts;

    // 1. Filtrer par texte
    if (recherche.isNotEmpty) {
      final q = recherche.toLowerCase();
      result = result.where((c) {
        return c.nomComplet.toLowerCase().contains(q) ||
            c.profession.toLowerCase().contains(q) ||
            c.organisation.toLowerCase().contains(q);
      }).toList();
    }

    // 2. Filtrer par onglet
    if (onglet == 1) {
      // Favoris (on simule avec l'ID pour l'instant)
      result = result.where((c) => c.id == 1 || c.id == 3).toList();
    } else if (onglet == 2) {
      // Récents
      final limite = DateTime.now().subtract(const Duration(days: 3));
      result = result.where((c) => c.creeLe.isAfter(limite)).toList();
    } else if (onglet == 3) {
      // À recontacter (simulation)
      result = result.where((c) => c.id == 2 || c.id == 4).toList();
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
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: CouleursApp.surfaceSubtle,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                ),
                child: const Icon(Icons.grid_view, size: 20, color: CouleursApp.bleuNuit),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => context.go(RouteurApp.ajoutContact),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: CouleursApp.vertElectrique,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    border: Border.all(color: CouleursApp.bleuNuit, width: 1.5),
                  ),
                  child: const Icon(Icons.person_add_alt_1, size: 20, color: CouleursApp.bleuNuit),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // BARRE DE RECHERCHE
  // ───────────────────────────────────────────────
  Widget _barreRecherche(WidgetRef ref, String recherche) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin, vertical: 8),
      child: Row(
        children: [
          Expanded(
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
                      onChanged: (val) => ref.read(filtreRechercheContactsProvider.notifier).state = val,
                      style: TypographieApp.bodyMd(CouleursApp.bleuNuit),
                      decoration: InputDecoration(
                        hintText: 'Nom, fonction, organisation...',
                        hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              borderRadius: BorderRadius.circular(EspacementsApp.rSm),
              border: Border.all(color: CouleursApp.outline),
            ),
            child: const Icon(Icons.tune, size: 20, color: CouleursApp.bleuNuit),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ONGLETS & FILTRES
  // ───────────────────────────────────────────────
  Widget _onglets(WidgetRef ref, int actif, int count) {
    final onglets = ['Tous', 'Favoris', 'Récents', 'À recontacter'];
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin, vertical: 8),
          child: Row(
            children: List.generate(onglets.length, (index) {
              final estActif = actif == index;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => ref.read(filtreOngletContactsProvider.notifier).state = index,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: estActif ? CouleursApp.bleuNuit : CouleursApp.surfaceSubtle,
                      borderRadius: BorderRadius.circular(EspacementsApp.rFull),
                    ),
                    child: Text(
                      index == 0 ? 'Tous ($count)' : onglets[index], // ✨ Compteur dynamique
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
          padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin, vertical: 8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: CouleursApp.surfaceSubtle,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                ),
                child: Row(
                  children: [
                    Text('Rencontres ', style: TypographieApp.labelSm(CouleursApp.bleuNuit)),
                    Text('14', style: TypographieApp.labelSm(CouleursApp.muted)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: CouleursApp.coralSoft,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                ),
                child: Row(
                  children: [
                    Text('Relances ', style: TypographieApp.labelSm(CouleursApp.corail)),
                    Text('2', style: TypographieApp.labelSm(CouleursApp.corail)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // CARTE CONTACT
  // ───────────────────────────────────────────────
  Widget _carteContact(BuildContext context, Contact contact) {
    final estFavori = contact.id == 1 || contact.id == 3;
    final aRelancer = contact.id == 2 || contact.id == 4;

    return GestureDetector(
      // ✨ CORRECTION : on passe l'ID du contact dans l'URL
      onTap: () => context.go('${RouteurApp.detailContact}/${contact.id}'),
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
                      Icon(
                        estFavori ? Icons.star : Icons.star_border,
                        size: 20,
                        color: estFavori ? CouleursApp.corail : CouleursApp.outline,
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
                      const BadgeStatut(
                        texte: 'Tech & Dev',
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
                        style: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 10),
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
}