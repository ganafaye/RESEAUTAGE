import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../donnees/base_donnees.dart';
import '../../../donnees/depots/depot_evenement.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../controleurs/controleur_agenda.dart';

enum VueAgenda { mois, semaine, jour }
enum PeriodeAgenda { tous, avenir, passes }

class EcranAgenda extends ConsumerStatefulWidget {
  const EcranAgenda({super.key});

  @override
  ConsumerState<EcranAgenda> createState() => _EcranAgendaState();
}

Widget _carteTimeline(
  BuildContext context,
  WidgetRef ref,
  Evenement event,
  int index,
  int total,
) {
  final cat = event.categorie.toLowerCase();
  final couleur = cat == 'académique'
      ? CouleursApp.vertElectrique
      : cat == 'personnel'
          ? CouleursApp.corail
          : CouleursApp.bleuNuit;
  final fond = cat == 'personnel'
      ? CouleursApp.coralSoft
      : cat == 'académique'
          ? CouleursApp.accentSoft
          : CouleursApp.surfaceCard;
  final heureDebut = DateFormat('HH:mm').format(event.dateDebut);
  final heureFin = DateFormat('HH:mm').format(event.dateFin);

  String statut;
  Color statutCouleur;
  final maintenant = DateTime.now();
  if (maintenant.isAfter(event.dateFin)) {
    statut = 'Passé';
    statutCouleur = CouleursApp.grisBleute;
  } else if (maintenant.isAfter(event.dateDebut) &&
      maintenant.isBefore(event.dateFin)) {
    statut = 'En cours';
    statutCouleur = CouleursApp.success;
  } else {
    statut = 'À venir';
    statutCouleur = CouleursApp.bleuNuit;
  }

  return IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 48,
          child: Column(
            children: [
              Text(
                heureDebut,
                style: TypographieApp.monoSm(CouleursApp.bleuNuit)
                    .copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: couleur,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CouleursApp.surface,
                    width: 2,
                  ),
                ),
              ),
              if (index < total - 1)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.only(top: 4),
                    color: CouleursApp.outline,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () =>
                context.go('${RouteurApp.agendaDetail}/${event.id}'),
            child: Container(
              margin: const EdgeInsets.only(bottom: 2),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: fond,
                borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                border: Border.all(
                  color: couleur.withValues(alpha: 0.42),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 28,
                        decoration: BoxDecoration(
                          color: couleur,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          event.titre,
                          style: TypographieApp.labelLg(CouleursApp.bleuNuit)
                              .copyWith(fontWeight: FontWeight.w800),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _ouvrirMenuEvenement(
                          context,
                          ref,
                          event,
                        ),
                        behavior: HitTestBehavior.opaque,
                        child: const Padding(
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.more_horiz,
                            size: 18,
                            color: CouleursApp.muted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule,
                        size: 13,
                        color: CouleursApp.muted,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '$heureDebut — $heureFin',
                        style: TypographieApp.labelSm(CouleursApp.muted)
                            .copyWith(fontSize: 10),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: statutCouleur.withValues(alpha: 0.12),
                          borderRadius:
                              BorderRadius.circular(EspacementsApp.rFull),
                        ),
                        child: Text(
                          statut,
                          style: TypographieApp.labelSm(statutCouleur)
                              .copyWith(
                            fontSize: 8,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (event.lieu.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 13,
                          color: CouleursApp.muted,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            event.lieu,
                            style: TypographieApp.labelSm(CouleursApp.muted)
                                .copyWith(fontSize: 10),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

void _ouvrirMenuEvenement(
  BuildContext context,
  WidgetRef ref,
  Evenement event,
) {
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
            Text(
              event.titre,
              style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.visibility_outlined),
              title: const Text('Voir les détails'),
              onTap: () {
                Navigator.pop(ctx);
                context.go('${RouteurApp.agendaDetail}/${event.id}');
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Modifier'),
              onTap: () {
                Navigator.pop(ctx);
                context.go(
                  '${RouteurApp.editionEvenement}/${event.id}/edition',
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.delete_outline,
                color: CouleursApp.corail,
              ),
              title: const Text(
                'Supprimer',
                style: TextStyle(color: CouleursApp.corail),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _confirmerSuppressionEvenement(context, ref, event);
              },
            ),
          ],
        ),
      ),
    ),
  );
}

void _confirmerSuppressionEvenement(
  BuildContext context,
  WidgetRef ref,
  Evenement event,
) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(EspacementsApp.rMd),
      ),
      title: const Text("Supprimer l'événement ?"),
      content: const Text(
        'L’événement et tous ses rappels seront supprimés. '
        'Les rencontres associées seront conservées.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Annuler'),
        ),
        TextButton(
          onPressed: () async {
            await synchroniserRappelsEvenement(
              ref: ref,
              evenementId: event.id,
              dateDebut: event.dateDebut,
              titre: event.titre,
              lieu: event.lieu,
              description: event.description,
              actifs: false,
            );
            await ref
                .read(depotEvenementProvider)
                .dissocierRencontres(event.id);
            await ref
                .read(depotEvenementProvider)
                .supprimerEvenement(event.id);

            if (context.mounted) {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Événement supprimé'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: CouleursApp.bleuNuit,
                ),
              );
            }
          },
          child: const Text(
            'Supprimer',
            style: TextStyle(color: CouleursApp.corail),
          ),
        ),
      ],
    ),
  );
}

void _ouvrirHistorique(BuildContext context, WidgetRef ref) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: CouleursApp.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) => SafeArea(
      top: false,
      child: Consumer(
        builder: (context, ref, _) {
          final evenementsAsync = ref.watch(listeEvenementsProvider);
          return Padding(
            padding: const EdgeInsets.all(EspacementsApp.pageMargin),
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.68,
              child: Column(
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
                  Text(
                    'Historique des événements',
                    style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Événements passés et anciens mois',
                    style: TypographieApp.bodySm(CouleursApp.muted),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: evenementsAsync.when(
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (e, _) => Center(child: Text('Erreur : $e')),
                      data: (evenements) {
                        final maintenant = DateTime.now();
                        final passes = evenements
                            .where((e) => e.dateFin.isBefore(maintenant))
                            .toList()
                          ..sort(
                            (a, b) => b.dateDebut.compareTo(a.dateDebut),
                          );
                        if (passes.isEmpty) {
                          return Center(
                            child: Text(
                              'Aucun événement passé',
                              style:
                                  TypographieApp.bodyMd(CouleursApp.muted),
                            ),
                          );
                        }
                        return ListView.separated(
                          itemCount: passes.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final event = passes[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.pop(ctx);
                                context.go(
                                  '${RouteurApp.agendaDetail}/${event.id}',
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: CouleursApp.surfaceCard,
                                  borderRadius: BorderRadius.circular(
                                    EspacementsApp.rSm,
                                  ),
                                  border: Border.all(
                                    color: CouleursApp.outline,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 44,
                                      alignment: Alignment.center,
                                      child: Text(
                                        DateFormat('dd\nMMM', 'fr_FR')
                                            .format(event.dateDebut),
                                        textAlign: TextAlign.center,
                                        style: TypographieApp.labelSm(
                                          CouleursApp.bleuNuit,
                                        ).copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            event.titre,
                                            style: TypographieApp.labelMd(
                                              CouleursApp.bleuNuit,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          if (event.lieu.isNotEmpty)
                                            Text(
                                              event.lieu,
                                              style: TypographieApp.labelSm(
                                                CouleursApp.muted,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right,
                                      size: 16,
                                      color: CouleursApp.muted,
                                    ),
                                  ],
                                ),
                              ),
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
        },
      ),
    ),
  );
}

class _EcranAgendaState extends ConsumerState<EcranAgenda> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  VueAgenda _vue = VueAgenda.mois;
  PeriodeAgenda _periode = PeriodeAgenda.tous;
  final Set<String> _categoriesVisibles = {
    'Professionnel',
    'Académique',
    'Personnel',
  };

  @override
  Widget build(BuildContext context) {
    final evenementsMoisAsync = ref.watch(evenementsDuMoisProvider);
    final evenementsJourAsync =
        ref.watch(evenementsDuJourProvider(_selectedDay));
    // ✨ Force l'écoute du stream des rappels (maintenir actif pour rebuild)
    ref.watch(rappelsFutursProvider);
    final nbRappels = ref.watch(nombreRappelsProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go(
          RouteurApp.agendaNouveau,
          extra: _selectedDay,
        ),
        backgroundColor: CouleursApp.vertElectrique,
        foregroundColor: CouleursApp.bleuNuit,
        elevation: 2,
        icon: const Icon(Icons.add, size: 19),
        label: const Text(
          'Événement',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context, nbRappels),
            _calendrier(evenementsMoisAsync),
            _barreVueEtFiltres(),
            const SizedBox(height: 4),
            _separateurJour(),
            Expanded(
              child: _listeEvenementsJour(evenementsJourAsync),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context, int nbRappels) {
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
            'ÉVÉNEMENTS',
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(letterSpacing: 1.5, fontSize: 10),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                'Mon agenda',
                style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  final now = DateTime.now();
                  setState(() {
                    _selectedDay = now;
                    _focusedDay = now;
                  });
                  ref.read(moisSelectionneProvider.notifier).state = now;
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: CouleursApp.surfaceCard,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    border: Border.all(color: CouleursApp.outline),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.today,
                          size: 12, color: CouleursApp.bleuNuit),
                      const SizedBox(width: 4),
                      Text('Auj.',
                          style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                              .copyWith(fontSize: 11)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => _ouvrirHistorique(context, ref),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: CouleursApp.surfaceCard,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    border: Border.all(color: CouleursApp.outline),
                  ),
                  child: const Icon(
                    Icons.history,
                    size: 13,
                    color: CouleursApp.bleuNuit,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => _ouvrirBottomSheetRappels(context, ref),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: nbRappels > 0
                        ? CouleursApp.accentSoft
                        : CouleursApp.surfaceCard,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    border: Border.all(
                      color: nbRappels > 0
                          ? CouleursApp.vertElectrique
                          : CouleursApp.outline,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        nbRappels > 0
                            ? Icons.notifications_active
                            : Icons.notifications_none,
                        size: 12,
                        color: CouleursApp.bleuNuit,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        nbRappels > 0 ? '$nbRappels' : '0',
                        style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                            .copyWith(fontSize: 11, fontWeight: FontWeight.w700),
                      ),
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
  // BOTTOM SHEET RAPPELS
  // ───────────────────────────────────────────────
  void _ouvrirBottomSheetRappels(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: CouleursApp.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => Consumer(
          builder: (context, ref, _) {
            final rappels = ref.watch(rappelsActifsProvider);
            return Padding(
              padding: const EdgeInsets.all(EspacementsApp.pageMargin),
              child: Column(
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
                  Text('Rappels programmés',
                      style:
                          TypographieApp.headlineMd(CouleursApp.bleuNuit)),
                  const SizedBox(height: 4),
                  Text('Notifications planifiées automatiquement',
                      style: TypographieApp.bodySm(CouleursApp.muted)),
                  const SizedBox(height: 16),
                  Expanded(
                    child: rappels.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.notifications_off_outlined,
                                      size: 48,
                                      color: CouleursApp.grisBleute),
                                  const SizedBox(height: 12),
                                  Text('Aucun rappel programmé',
                                      style: TypographieApp.titleMd(
                                          CouleursApp.bleuNuit)),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Les rappels sont créés automatiquement lors de la création d\'un événement.',
                                    textAlign: TextAlign.center,
                                    style: TypographieApp.bodySm(
                                        CouleursApp.muted),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : ListView.separated(
                            controller: scrollController,
                            itemCount: rappels.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) =>
                                _carteRappel(ctx, ref, rappels[index]),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _carteRappel(
      BuildContext ctx, WidgetRef ref, RappelAvecEvenement item) {
    final dansXJours =
        item.rappel.planifieA.difference(DateTime.now()).inDays;
    final dansXHeures =
        item.rappel.planifieA.difference(DateTime.now()).inHours;

    String delai;
    if (dansXHeures < 24) {
      delai = 'Dans $dansXHeures h';
    } else if (dansXJours < 7) {
      delai = 'Dans $dansXJours j';
    } else {
      delai = DateFormat('dd MMM', 'fr_FR').format(item.rappel.planifieA);
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceCard,
        borderRadius: BorderRadius.circular(EspacementsApp.rSm),
        border: Border.all(color: CouleursApp.outline),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: CouleursApp.accentSoft,
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            ),
            child: const Icon(Icons.notifications_active,
                size: 20, color: CouleursApp.bleuNuit),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.evenement.titre,
                    style: TypographieApp.labelMd(CouleursApp.bleuNuit)
                        .copyWith(fontWeight: FontWeight.w700),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(
                    DateFormat('dd MMM · HH:mm', 'fr_FR')
                        .format(item.rappel.planifieA),
                    style: TypographieApp.labelSm(CouleursApp.muted)
                        .copyWith(fontSize: 10)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: CouleursApp.accentSoft,
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            ),
            child: Text(delai,
                style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                    .copyWith(fontSize: 9)),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: () async {
              await ref
                  .read(depotEvenementProvider)
                  .supprimerRappel(item.rappel.id);
            },
            icon: const Icon(Icons.close, size: 16),
            color: CouleursApp.muted,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            tooltip: 'Supprimer le rappel',
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // PÉRIODE ET MOIS / ANNÉE
  bool _correspondPeriode(Evenement event) {
    final maintenant = DateTime.now();
    switch (_periode) {
      case PeriodeAgenda.avenir:
        return event.dateFin.isAfter(maintenant);
      case PeriodeAgenda.passes:
        return event.dateFin.isBefore(maintenant);
      case PeriodeAgenda.tous:
        return true;
    }
  }

  Future<void> _selectionnerMoisAnnee() async {
    var mois = _focusedDay.month;
    var annee = _focusedDay.year;
    final confirme = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Choisir un mois'),
          content: SizedBox(
            width: 320,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButton<int>(
                  value: annee,
                  isExpanded: true,
                  items: List.generate(
                    11,
                    (index) => 2020 + index,
                  )
                      .map(
                        (value) => DropdownMenuItem(
                          value: value,
                          child: Text('$value'),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() => annee = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: List.generate(12, (index) {
                    final numero = index + 1;
                    final actif = mois == numero;
                    return ChoiceChip(
                      label: Text(
                        DateFormat.MMMM('fr_FR')
                            .format(DateTime(2020, numero)),
                      ),
                      selected: actif,
                      onSelected: (_) =>
                          setDialogState(() => mois = numero),
                      selectedColor: CouleursApp.vertElectrique,
                      labelStyle: TypographieApp.labelSm(
                        actif ? CouleursApp.bleuNuit : CouleursApp.muted,
                      ).copyWith(fontSize: 10),
                    );
                  }),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Afficher'),
            ),
          ],
        ),
      ),
    );

    if (confirme == true) {
      final cible = DateTime(annee, mois, 1);
      setState(() {
        _focusedDay = cible;
        _selectedDay = cible;
        _periode = PeriodeAgenda.tous;
      });
      ref.read(moisSelectionneProvider.notifier).state = cible;
    }
  }

  // ───────────────────────────────────────────────
  // CALENDRIER
  // ───────────────────────────────────────────────
  Widget _calendrier(AsyncValue<List<Evenement>> evenementsMoisAsync) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Container(
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(color: CouleursApp.outline),
        ),
        child: evenementsMoisAsync.when(
          loading: () => const SizedBox(
              height: 300, child: Center(child: CircularProgressIndicator())),
          error: (e, _) =>
              SizedBox(height: 300, child: Center(child: Text('Erreur : $e'))),
          data: (evenements) {
            final evenementsVisibles = evenements
                .where((e) =>
                    _categoriesVisibles.contains(e.categorie) &&
                    _correspondPeriode(e))
                .toList();
            if (_vue == VueAgenda.jour) {
              final evenementsJour = evenementsVisibles.where((e) {
                final debut = DateUtils.dateOnly(e.dateDebut);
                final fin = DateUtils.dateOnly(e.dateFin);
                final jour = DateUtils.dateOnly(_selectedDay);
                return _categoriesVisibles.contains(e.categorie) &&
                    (jour.isAfter(debut) || isSameDay(jour, debut)) &&
                    (jour.isBefore(fin) || isSameDay(jour, fin));
              }).length;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(() {
                        _selectedDay =
                            _selectedDay.subtract(const Duration(days: 1));
                        _focusedDay = _selectedDay;
                      }),
                      icon: const Icon(Icons.chevron_left),
                      color: CouleursApp.bleuNuit,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            DateFormat('EEEE', 'fr_FR')
                                .format(_selectedDay)
                                .capitalizeFirst(),
                            style: TypographieApp.labelSm(CouleursApp.muted),
                          ),
                          Text(
                            DateFormat('dd MMMM yyyy', 'fr_FR')
                                .format(_selectedDay),
                            style: TypographieApp.titleMd(
                                CouleursApp.bleuNuit),
                          ),
                          Text(
                            '$evenementsJour événement${evenementsJour > 1 ? 's' : ''}',
                            style: TypographieApp.labelSm(
                                CouleursApp.muted),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() {
                        _selectedDay =
                            _selectedDay.add(const Duration(days: 1));
                        _focusedDay = _selectedDay;
                      }),
                      icon: const Icon(Icons.chevron_right),
                      color: CouleursApp.bleuNuit,
                    ),
                  ],
                ),
              );
            }
            return Column(
              children: [
                TableCalendar<Evenement>(
                  locale: 'fr_FR',
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: _focusedDay,
                  calendarFormat: _vue == VueAgenda.semaine
                      ? CalendarFormat.week
                      : CalendarFormat.month,
                  startingDayOfWeek: StartingDayOfWeek.monday,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  onDayLongPressed: (selectedDay, focusedDay) {
                    context.go(
                      RouteurApp.agendaNouveau,
                      extra: selectedDay,
                    );
                  },
                  onPageChanged: (focusedDay) {
                    final jourCible = _selectedDay.day <= 28
                        ? _selectedDay.day
                        : 28;
                    final nouvelJour = DateTime(
                      focusedDay.year,
                      focusedDay.month,
                      _vue == VueAgenda.jour ? jourCible : 1,
                    );
                    setState(() {
                      _focusedDay = focusedDay;
                      _selectedDay = nouvelJour;
                    });
                    ref.read(moisSelectionneProvider.notifier).state =
                        focusedDay;
                  },
                  eventLoader: (day) {
                    return evenements.where((e) {
                      if (!_categoriesVisibles.contains(e.categorie)) {
                        return false;
                      }
                      if (!_correspondPeriode(e)) {
                        return false;
                      }
                      final debut = DateUtils.dateOnly(e.dateDebut);
                      final fin = DateUtils.dateOnly(e.dateFin);
                      final d = DateUtils.dateOnly(day);
                      return (d.isAfter(debut) || isSameDay(d, debut)) &&
                          (d.isBefore(fin) || isSameDay(d, fin));
                    }).toList();
                  },
                  calendarBuilders: CalendarBuilders<Evenement>(
                    markerBuilder: (context, day, events) {
                      if (events.isEmpty) return const SizedBox.shrink();
                      final categories = events
                          .map((e) => e.categorie.toLowerCase())
                          .toSet()
                          .take(3)
                          .toList();
                      return Positioned(
                        bottom: 1,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: categories.map((categorie) {
                            final couleur = categorie == 'académique'
                                ? CouleursApp.vertElectrique
                                : categorie == 'personnel'
                                    ? CouleursApp.corail
                                    : CouleursApp.bleuNuit;
                            return Container(
                              width: 5,
                              height: 5,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 1),
                              decoration: BoxDecoration(
                                color: couleur,
                                shape: BoxShape.circle,
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle:
                        TypographieApp.titleMd(CouleursApp.bleuNuit),
                    leftChevronIcon: const Icon(Icons.chevron_left,
                        color: CouleursApp.bleuNuit, size: 20),
                    rightChevronIcon: const Icon(Icons.chevron_right,
                        color: CouleursApp.bleuNuit, size: 20),
                  ),
                  calendarStyle: CalendarStyle(
                    outsideDaysVisible: false,
                    todayDecoration: const BoxDecoration(
                      color: CouleursApp.accentSoft,
                      shape: BoxShape.circle,
                    ),
                    todayTextStyle:
                        TypographieApp.labelLg(CouleursApp.bleuNuit),
                    selectedDecoration: const BoxDecoration(
                      color: CouleursApp.bleuNuit,
                      shape: BoxShape.circle,
                    ),
                    selectedTextStyle:
                        TypographieApp.labelLg(CouleursApp.ivoire),
                    defaultTextStyle:
                        TypographieApp.labelLg(CouleursApp.bleuNuit),
                    weekendTextStyle:
                        TypographieApp.labelLg(CouleursApp.muted),
                    markerDecoration: const BoxDecoration(
                      color: CouleursApp.vertElectrique,
                      shape: BoxShape.circle,
                    ),
                    markersMaxCount: 3,
                  ),
                  daysOfWeekStyle: DaysOfWeekStyle(
                    weekdayStyle: TypographieApp.labelSm(CouleursApp.muted)
                        .copyWith(fontSize: 10),
                    weekendStyle: TypographieApp.labelSm(CouleursApp.muted)
                        .copyWith(fontSize: 10),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: const BoxDecoration(
                    border:
                        Border(top: BorderSide(color: CouleursApp.outline)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.event_note,
                          size: 12, color: CouleursApp.muted),
                      const SizedBox(width: 6),
                      Text(
                        evenementsVisibles.isEmpty
                            ? 'Aucun événement ce mois'
                            : '${evenementsVisibles.length} événement${evenementsVisibles.length > 1 ? 's' : ''} · ${DateFormat('MMMM yyyy', 'fr_FR').format(_focusedDay)}',
                        style: TypographieApp.labelSm(CouleursApp.muted)
                            .copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // LÉGENDE
  // ───────────────────────────────────────────────
  Widget _barreVueEtFiltres() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          EspacementsApp.pageMargin, 8, EspacementsApp.pageMargin, 4),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _boutonVue(VueAgenda.mois, 'Mois')),
              const SizedBox(width: 4),
              Expanded(child: _boutonVue(VueAgenda.semaine, 'Semaine')),
              const SizedBox(width: 4),
              Expanded(child: _boutonVue(VueAgenda.jour, 'Jour')),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _selectionnerMoisAnnee,
                  child: Container(
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: CouleursApp.surfaceCard,
                      borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                      border: Border.all(color: CouleursApp.outline),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.calendar_month,
                            size: 13, color: CouleursApp.bleuNuit),
                        const SizedBox(width: 5),
                        Text(
                          DateFormat('MMMM yyyy', 'fr_FR')
                              .format(_focusedDay),
                          style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                              .copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: Container(
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: CouleursApp.surfaceCard,
                      borderRadius: BorderRadius.circular(
                        EspacementsApp.rXs,
                      ),
                      border: Border.all(color: CouleursApp.outline),
                    ),
                    child: DropdownButton<PeriodeAgenda>(
                      value: _periode,
                      isExpanded: true,
                      iconSize: 16,
                      style: TypographieApp.labelSm(CouleursApp.bleuNuit),
                      items: const [
                        DropdownMenuItem(
                          value: PeriodeAgenda.tous,
                          child: Text('Tous'),
                        ),
                        DropdownMenuItem(
                          value: PeriodeAgenda.avenir,
                          child: Text('À venir'),
                        ),
                        DropdownMenuItem(
                          value: PeriodeAgenda.passes,
                          child: Text('Passés'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _periode = value);
                        }
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _filtreCategorie(
                    'Professionnel', CouleursApp.bleuNuit),
                const SizedBox(width: 6),
                _filtreCategorie(
                    'Académique', CouleursApp.vertElectrique),
                const SizedBox(width: 6),
                _filtreCategorie('Personnel', CouleursApp.corail),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _boutonVue(VueAgenda vue, String label) {
    final actif = _vue == vue;
    return GestureDetector(
      onTap: () => setState(() => _vue = vue),
      child: Container(
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: actif ? CouleursApp.bleuNuit : CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rXs),
          border: Border.all(color: CouleursApp.outline),
        ),
        child: Text(
          label,
          style: TypographieApp.labelSm(
            actif ? CouleursApp.ivoire : CouleursApp.muted,
          ).copyWith(fontSize: 10, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _filtreCategorie(String categorie, Color couleur) {
    final actif = _categoriesVisibles.contains(categorie);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (actif) {
            if (_categoriesVisibles.length > 1) {
              _categoriesVisibles.remove(categorie);
            }
          } else {
            _categoriesVisibles.add(categorie);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: actif ? couleur.withValues(alpha: 0.16) : CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rFull),
          border: Border.all(
            color: actif ? couleur : CouleursApp.outline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: actif ? couleur : CouleursApp.grisBleute,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
            Text(
              categorie,
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(fontSize: 9),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // SÉPARATEUR JOUR + BOUTON "+ Événement"
  // ───────────────────────────────────────────────
  Widget _separateurJour() {
    final dateStr = DateFormat('EEEE dd MMMM', 'fr_FR').format(_selectedDay);
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 28,
            decoration: BoxDecoration(
              color: CouleursApp.vertElectrique,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              dateStr.capitalizeFirst(),
              style: TypographieApp.titleMd(CouleursApp.bleuNuit),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // LISTE DES ÉVÉNEMENTS DU JOUR
  // ───────────────────────────────────────────────
  Widget _listeEvenementsJour(AsyncValue<List<Evenement>> evenementsJourAsync) {
    return evenementsJourAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Erreur : $e')),
      data: (evenements) {
        final filtres = evenements
            .where((e) =>
                _categoriesVisibles.contains(e.categorie) &&
                _correspondPeriode(e))
            .toList();
        filtres.sort((a, b) => a.dateDebut.compareTo(b.dateDebut));
        if (filtres.isEmpty) {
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
                    child: const Icon(Icons.event_available,
                        size: 32, color: CouleursApp.bleuNuit),
                  ),
                  const SizedBox(height: 12),
                  Text('Aucun événement ce jour',
                      style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
                  const SizedBox(height: 4),
                  Text('Appuyez sur "+ Événement" pour en créer un.',
                      textAlign: TextAlign.center,
                      style: TypographieApp.bodySm(CouleursApp.muted)),
                ],
              ),
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.only(
            left: EspacementsApp.pageMargin,
            right: EspacementsApp.pageMargin,
            bottom: EspacementsApp.navClearance + 20,
          ),
          itemCount: filtres.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            return _carteTimeline(context, ref, filtres[index], index,
                filtres.length);
          },
        );
      },
    );
  }

}

extension StringCasingExtension on String {
  String capitalizeFirst() =>
      isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
}