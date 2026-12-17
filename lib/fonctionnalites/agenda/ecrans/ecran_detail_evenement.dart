import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../donnees/base_donnees.dart';
import '../../../noyau/composants/badge_statut.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../contacts/controleurs/controleur_contacts.dart';
import '../../rencontres/controleurs/controleur_rencontres.dart';
import '../controleurs/controleur_agenda.dart';

class EcranDetailEvenement extends ConsumerWidget {
  final int evenementId;
  const EcranDetailEvenement({super.key, required this.evenementId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventAsync = ref.watch(evenementSpecifiqueProvider(evenementId));

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: eventAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erreur : $e')),
        data: (event) {
          if (event == null) return const Center(child: Text('Événement introuvable'));
          return SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: EspacementsApp.navClearance),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _header(context, ref, event),
                  _infos(event),
                  const SizedBox(height: 24),
                  _rencontresLiees(context, ref),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context, WidgetRef ref, dynamic event) {
    final dateDebut = DateFormat('dd MMM. yyyy', 'fr_FR').format(event.dateDebut).toUpperCase();
    final heureDebut = DateFormat('HH:mm').format(event.dateDebut);
    final heureFin = DateFormat('HH:mm').format(event.dateFin);

    return Padding(
      padding: const EdgeInsets.fromLTRB(EspacementsApp.pageMargin, 16, EspacementsApp.pageMargin, 0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: CouleursApp.bleuNuit,
              borderRadius: BorderRadius.circular(EspacementsApp.rMd),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    BadgeStatut(texte: event.categorie.toUpperCase(), type: TypeBadge.accent),
                    const Spacer(),
                    Text(dateDebut, style: TypographieApp.monoSm(CouleursApp.vertElectrique)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(event.titre, style: TypographieApp.headlineLg(CouleursApp.ivoire)),
                const SizedBox(height: 4),
                Text('$heureDebut — $heureFin', style: TypographieApp.bodySm(CouleursApp.ivoire.withValues(alpha: 0.7))),
                if (event.lieu.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 14, color: CouleursApp.vertElectrique),
                      const SizedBox(width: 6),
                      Text(event.lieu, style: TypographieApp.bodySm(CouleursApp.ivoire)),
                    ],
                  ),
                ]
              ],
            ),
          ),
          // Boutons flottants
          Positioned(
            top: -10, left: -10,
            child: GestureDetector(
              onTap: () => context.go(RouteurApp.agenda),
              child: Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: CouleursApp.surfaceCard, shape: BoxShape.circle, border: Border.all(color: CouleursApp.outline)),
                child: const Icon(Icons.arrow_back, size: 16, color: CouleursApp.bleuNuit),
              ),
            ),
          ),
          Positioned(
            top: -10, right: -10,
            child: GestureDetector(
              onTap: () => _confirmerSuppression(context, ref),
              child: Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: CouleursApp.coralSoft, shape: BoxShape.circle, border: Border.all(color: CouleursApp.corail)),
                child: const Icon(Icons.delete_outline, size: 16, color: CouleursApp.corail),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infos(dynamic event) {
    if (event.description.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.all(EspacementsApp.pageMargin),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(color: CouleursApp.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('À propos', style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
            const SizedBox(height: 8),
            Text(event.description, style: TypographieApp.bodySm(CouleursApp.muted)),
          ],
        ),
      ),
    );
  }

  Widget _rencontresLiees(BuildContext context, WidgetRef ref) {
    final rencontresAsync = ref.watch(rencontresParEvenementProvider(evenementId));
    final contactsAsync = ref.watch(listeContactsProvider);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Rencontres liées', style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
              TextButton.icon(
                onPressed: () async {
                  final evenement = await ref
                      .read(depotEvenementProvider)
                      .obtenirEvenement(evenementId);
                  if (evenement != null) {
                    ref.read(evenementPreSelectionneProvider.notifier).state =
                        evenement;
                  }
                  if (context.mounted) {
                    context.go(RouteurApp.nouvelleRencontre);
                  }
                },
                icon: const Icon(Icons.add, size: 14),
                label: const Text('Ajouter'),
                style: TextButton.styleFrom(foregroundColor: CouleursApp.muted),
              ),
            ],
          ),
          const SizedBox(height: 8),
          rencontresAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Erreur : $e'),
            data: (rencontres) {
              if (rencontres.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: CouleursApp.surfaceSubtle, borderRadius: BorderRadius.circular(8)),
                  child: Center(child: Text('Aucune rencontre enregistrée pour cet événement.', style: TypographieApp.bodySm(CouleursApp.muted))),
                );
              }
              return Column(
                children: rencontres.map((r) {
                  final contacts = contactsAsync.value ?? const [];
                  Contact? contact;
                  for (final c in contacts) {
                    if (c.id == r.contactId) {
                      contact = c;
                      break;
                    }
                  }
                  return GestureDetector(
                    onTap: () => context.go(
                      '${RouteurApp.detailContact}/${r.contactId}',
                    ),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: CouleursApp.surfaceCard,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: CouleursApp.outline),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.person_outline,
                              size: 16, color: CouleursApp.bleuNuit),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  contact?.nomComplet ??
                                      'Contact #${r.contactId}',
                                  style: TypographieApp.bodySm(
                                      CouleursApp.bleuNuit),
                                ),
                                if (contact != null &&
                                    contact.profession.isNotEmpty)
                                  Text(
                                    contact.profession,
                                    style: TypographieApp.labelSm(
                                        CouleursApp.muted),
                                  ),
                              ],
                            ),
                          ),
                          Text(
                            DateFormat('dd/MM · HH:mm', 'fr_FR')
                                .format(r.dateHeure),
                            style: TypographieApp.labelSm(CouleursApp.muted),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  void _confirmerSuppression(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer l\'événement ?'),
        content: const Text('Les rencontres associées seront conservées (RG21).'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
          TextButton(
            onPressed: () async {
              await ref
                  .read(depotEvenementProvider)
                  .dissocierRencontres(evenementId);
              await ref.read(depotEvenementProvider).supprimerEvenement(evenementId);
              if (context.mounted) {
                Navigator.pop(ctx);
                context.go(RouteurApp.agenda);
              }
            },
            child: const Text('Supprimer', style: TextStyle(color: CouleursApp.corail)),
          ),
        ],
      ),
    );
  }
}