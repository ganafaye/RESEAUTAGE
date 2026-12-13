import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/composants/badge_statut.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../../donnees/depots/depot_rencontre.dart';
import '../controleurs/controleur_rencontres.dart';

class EcranRencontres extends ConsumerWidget {
  const EcranRencontres({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rencontresAsync = ref.watch(listeRencontresProvider);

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
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Erreur : $e')),
                data: (rencontres) {
                  if (rencontres.isEmpty) {
                    return const Center(child: Text('Aucune rencontre enregistrée.'));
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.only(
                      left: EspacementsApp.pageMargin,
                      right: EspacementsApp.pageMargin,
                      top: 16,
                      bottom: EspacementsApp.navClearance,
                    ),
                    itemCount: rencontres.length,
                    itemBuilder: (context, index) {
                      return _itemTimeline(context, rencontres[index], index == rencontres.length - 1);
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
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context, int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(EspacementsApp.pageMargin, 16, EspacementsApp.pageMargin, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => context.go(RouteurApp.accueil),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: CouleursApp.surfaceCard, shape: BoxShape.circle, border: Border.all(color: CouleursApp.outline)),
              child: const Icon(Icons.arrow_back, size: 16, color: CouleursApp.bleuNuit),
            ),
          ),
          const SizedBox(height: 12),
          Text('MÉMOIRE RELATIONNELLE', style: TypographieApp.labelSm(CouleursApp.muted).copyWith(letterSpacing: 1.5, fontSize: 10)),
          const SizedBox(height: 4),
          Row(
            children: [
              Text('Rencontres', style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () => context.go(RouteurApp.nouvelleRencontre), // ✨ CORRIGÉ
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Nouvelle'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CouleursApp.accentSoft,
                  foregroundColor: CouleursApp.onAccentSoft,
                  elevation: 0,
                  side: const BorderSide(color: CouleursApp.vertElectrique, width: 1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EspacementsApp.rXs)),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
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
  // RECHERCHE & FILTRES
  // ───────────────────────────────────────────────
  Widget _barreRecherche() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin, vertical: 8),
      child: Container(
        height: 44,
        decoration: BoxDecoration(color: CouleursApp.surfaceCard, borderRadius: BorderRadius.circular(EspacementsApp.rSm), border: Border.all(color: CouleursApp.outline)),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const Icon(Icons.search, size: 18, color: CouleursApp.grisBleute),
            const SizedBox(width: 8),
            Text('Filtrer par personne, événement, sujet...', style: TypographieApp.bodyMd(CouleursApp.grisBleute)),
          ],
        ),
      ),
    );
  }

  Widget _filtres() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin, vertical: 8),
      child: Row(
        children: [
          _puceFiltre('Toutes', actif: true),
          _puceFiltre('Par événement'),
          _puceFiltre('Par personne'),
          _puceFiltre('Décembre 2026'),
        ],
      ),
    );
  }

  Widget _puceFiltre(String texte, {bool actif = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: actif ? CouleursApp.bleuNuit : CouleursApp.surfaceSubtle,
        borderRadius: BorderRadius.circular(EspacementsApp.rFull),
      ),
      child: Text(texte, style: TypographieApp.labelSm(actif ? CouleursApp.ivoire : CouleursApp.muted)),
    );
  }

  // ───────────────────────────────────────────────
  // TIMELINE
  // ───────────────────────────────────────────────
  Widget _itemTimeline(BuildContext context, RencontreAvecContact r, bool estDernier) {
    final dateStr = DateFormat('dd MMM · HH:mm', 'fr_FR').format(r.rencontre.dateHeure).toUpperCase();
    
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
                  width: 10, height: 10,
                  margin: const EdgeInsets.only(top: 20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: r.rencontre.dateHeure.day % 2 == 0 ? CouleursApp.vertElectrique : CouleursApp.bleuNuit,
                    border: Border.all(color: CouleursApp.bleuNuit, width: 1),
                  ),
                ),
                if (!estDernier)
                  Expanded(child: Center(child: Container(width: 2, color: CouleursApp.bleuNuit.withOpacity(0.2)))),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Carte
          Expanded(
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
                      Text(dateStr, style: TypographieApp.monoSm(CouleursApp.muted).copyWith(fontSize: 10)),
                      const Spacer(),
                      if (r.rencontre.contexte.isNotEmpty)
                        BadgeStatut(texte: r.rencontre.contexte, type: TypeBadge.accent),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      AvatarCercle(nom: r.contact.nomComplet, taille: 32, avecBordure: false),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(r.contact.nomComplet, style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
                          Text(r.contact.organisation, style: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 10)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Sujets : ${r.rencontre.sujets}', style: TypographieApp.bodySm(CouleursApp.bleuNuit)),
                  const SizedBox(height: 12),
                  const Divider(color: CouleursApp.outline, height: 1),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('Suivi : ', style: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 11)),
                      Expanded(
                        child: Text(
                          r.rencontre.prochaineAction.isEmpty ? 'Aucune action' : r.rencontre.prochaineAction,
                          style: TypographieApp.labelSm(CouleursApp.bleuNuit).copyWith(fontSize: 11),
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text('Relancer', style: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 11, decoration: TextDecoration.underline)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}