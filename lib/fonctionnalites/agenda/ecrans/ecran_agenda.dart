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

class EcranAgenda extends ConsumerStatefulWidget {
  const EcranAgenda({super.key});

  @override
  ConsumerState<EcranAgenda> createState() => _EcranAgendaState();
}

class _EcranAgendaState extends ConsumerState<EcranAgenda> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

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
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context, nbRappels),
            _calendrier(evenementsMoisAsync),
            _legendeCalendrier(),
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
            return Column(
              children: [
                TableCalendar<Evenement>(
                  locale: 'fr_FR',
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: _focusedDay,
                  calendarFormat: CalendarFormat.month,
                  startingDayOfWeek: StartingDayOfWeek.monday,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  onDayLongPressed: (selectedDay, focusedDay) {
                    context.go(RouteurApp.agendaNouveau);
                  },
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                    ref.read(moisSelectionneProvider.notifier).state =
                        focusedDay;
                  },
                  eventLoader: (day) {
                    return evenements.where((e) {
                      final debut = DateUtils.dateOnly(e.dateDebut);
                      final fin = DateUtils.dateOnly(e.dateFin);
                      final d = DateUtils.dateOnly(day);
                      return (d.isAfter(debut) || isSameDay(d, debut)) &&
                          (d.isBefore(fin) || isSameDay(d, fin));
                    }).toList();
                  },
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
                        evenements.isEmpty
                            ? 'Aucun événement ce mois'
                            : '${evenements.length} événement${evenements.length > 1 ? 's' : ''} · ${DateFormat('MMMM yyyy', 'fr_FR').format(_focusedDay)}',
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
  Widget _legendeCalendrier() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          EspacementsApp.pageMargin, 8, EspacementsApp.pageMargin, 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _legendeItem(CouleursApp.bleuNuit, 'Professionnel'),
          const SizedBox(width: 16),
          _legendeItem(CouleursApp.vertElectrique, 'Académique'),
          const SizedBox(width: 16),
          _legendeItem(CouleursApp.corail, 'Personnel'),
        ],
      ),
    );
  }

  Widget _legendeItem(Color couleur, String label) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: couleur, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label,
            style:
                TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 9)),
      ],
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
          Flexible(
            child: Text(
              dateStr.capitalizeFirst(),
              style: TypographieApp.titleMd(CouleursApp.bleuNuit),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(child: Divider(color: CouleursApp.outline)),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => context.go(RouteurApp.agendaNouveau),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: CouleursApp.accent,
                borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                border: Border.all(color: CouleursApp.bleuNuit, width: 1.5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.add, size: 14, color: CouleursApp.onAccent),
                  const SizedBox(width: 4),
                  Text('Événement',
                      style: TypographieApp.labelSm(CouleursApp.onAccent)
                          .copyWith(fontSize: 10, fontWeight: FontWeight.w700)),
                ],
              ),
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
        if (evenements.isEmpty) {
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
          itemCount: evenements.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            return _carteEvenement(context, ref, evenements[index]);
          },
        );
      },
    );
  }

  // ───────────────────────────────────────────────
  // CARTE ÉVÉNEMENT (avec icône ✏️ Modifier)
  // ───────────────────────────────────────────────
  Widget _carteEvenement(
      BuildContext context, WidgetRef ref, Evenement event) {
    Color fond = CouleursApp.surfaceSubtle;
    Color bordure = CouleursApp.outline;
    Color badgeFond = CouleursApp.bleuNuit;
    Color badgeTexte = CouleursApp.blanc;

    if (event.categorie.toLowerCase() == 'professionnel') {
      fond = CouleursApp.surfaceCard;
      bordure = CouleursApp.bleuNuit;
    } else if (event.categorie.toLowerCase() == 'académique') {
      fond = CouleursApp.accentSoft;
      bordure = CouleursApp.vertElectrique;
      badgeFond = CouleursApp.vertElectrique;
      badgeTexte = CouleursApp.bleuNuit;
    } else if (event.categorie.toLowerCase() == 'personnel') {
      fond = CouleursApp.coralSoft;
      bordure = CouleursApp.corail;
      badgeFond = CouleursApp.corail;
      badgeTexte = CouleursApp.blanc;
    }

    final heureDebut = DateFormat('HH:mm').format(event.dateDebut);
    final heureFin = DateFormat('HH:mm').format(event.dateFin);

    final maintenant = DateTime.now();
    final debut = event.dateDebut;
    final fin = event.dateFin;
    String statut;
    Color statutCouleur;

    if (maintenant.isAfter(fin)) {
      statut = 'Passé';
      statutCouleur = CouleursApp.grisBleute;
    } else if (maintenant.isAfter(debut) && maintenant.isBefore(fin)) {
      statut = 'En cours';
      statutCouleur = CouleursApp.vertElectrique;
    } else if (DateUtils.isSameDay(debut, maintenant)) {
      statut = 'Aujourd\'hui';
      statutCouleur = CouleursApp.corail;
    } else {
      final joursRestants = debut.difference(maintenant).inDays;
      statut = joursRestants <= 1 ? 'Demain' : 'Dans $joursRestants j';
      statutCouleur = CouleursApp.bleuNuit;
    }

    return GestureDetector(
      onTap: () => context.go('${RouteurApp.agendaDetail}/${event.id}'),
      onLongPress: () => _menuEvenement(context, ref, event),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: fond,
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
          border: Border.all(color: bordure, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: badgeFond,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  ),
                  child: Text(
                    event.categorie.toUpperCase(),
                    style:
                        TypographieApp.labelSm(badgeTexte).copyWith(fontSize: 9),
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: statutCouleur.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  ),
                  child: Text(
                    statut.toUpperCase(),
                    style: TypographieApp.labelSm(statutCouleur)
                        .copyWith(fontSize: 8),
                  ),
                ),
                const Spacer(),
                Text(
                  '$heureDebut — $heureFin',
                  style: TypographieApp.monoSm(CouleursApp.muted)
                      .copyWith(fontSize: 10),
                ),
                const SizedBox(width: 4),
                // ✨ NOUVEAU : Icône Modifier
                GestureDetector(
                  onTap: () => context.go(
                      '${RouteurApp.editionEvenement}/${event.id}/edition'),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      Icons.edit_outlined,
                      size: 14,
                      color: CouleursApp.grisBleute,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              event.titre,
              style: TypographieApp.labelLg(CouleursApp.bleuNuit)
                  .copyWith(fontWeight: FontWeight.w700),
            ),
            if (event.lieu.isNotEmpty) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      size: 12, color: CouleursApp.muted),
                  const SizedBox(width: 4),
                  Text(event.lieu,
                      style: TypographieApp.labelSm(CouleursApp.muted)
                          .copyWith(fontSize: 10)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // MENU LONG PRESS (Voir / Modifier / Supprimer)
  // ───────────────────────────────────────────────
  void _menuEvenement(BuildContext context, WidgetRef ref, Evenement event) {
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
              Text(event.titre,
                  style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.visibility_outlined),
                title: const Text('Voir les détails'),
                onTap: () {
                  Navigator.pop(ctx);
                  context.go('${RouteurApp.agendaDetail}/${event.id}');
                },
              ),
              // ✨ NOUVEAU : Modifier
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: const Text('Modifier'),
                onTap: () {
                  Navigator.pop(ctx);
                  context.go(
                      '${RouteurApp.editionEvenement}/${event.id}/edition');
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline,
                    color: CouleursApp.corail),
                title: const Text('Supprimer',
                    style: TextStyle(color: CouleursApp.corail)),
                onTap: () {
                  Navigator.pop(ctx);
                  _confirmerSuppression(context, ref, event);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // SUPPRESSION (avec annulation des rappels)
  // ───────────────────────────────────────────────
  void _confirmerSuppression(
      BuildContext context, WidgetRef ref, Evenement event) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Supprimer l\'événement ?'),
        content: const Text(
            'L\'événement et tous ses rappels seront supprimés. Les rencontres associées seront conservées (règle RG21).'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Annuler')),
          TextButton(
            onPressed: () async {
              // 1. Annuler les notifications + supprimer les rappels en base
              await synchroniserRappelsEvenement(
                ref: ref,
                evenementId: event.id,
                dateDebut: event.dateDebut,
                titre: event.titre,
                lieu: event.lieu,
                description: event.description, // ✨ AJOUT
                actifs: false, // désactivé = annule tout
              );

              // 2. Supprimer l'événement
              await ref
                  .read(depotEvenementProvider)
                  .supprimerEvenement(event.id);

              if (context.mounted) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('✅ Événement supprimé'),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: CouleursApp.bleuNuit,
                  ),
                );
              }
            },
            child: const Text('Supprimer',
                style: TextStyle(color: CouleursApp.corail)),
          ),
        ],
      ),
    );
  }
}

extension StringCasingExtension on String {
  String capitalizeFirst() =>
      isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
}