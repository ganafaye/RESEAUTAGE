import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../donnees/base_donnees.dart';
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
    final evenementsJourAsync = ref.watch(evenementsDuJourProvider(_selectedDay));

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go(RouteurApp.agendaNouveau),
        backgroundColor: CouleursApp.vertElectrique,
        foregroundColor: CouleursApp.bleuNuit,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          side: const BorderSide(color: CouleursApp.bleuNuit, width: 2),
        ),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(),
            _calendrier(evenementsMoisAsync),
            const SizedBox(height: 8),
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
  Widget _enTete() {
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: CouleursApp.surfaceCard,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  border: Border.all(color: CouleursApp.outline),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.notifications_active_outlined, size: 12, color: CouleursApp.bleuNuit),
                    const SizedBox(width: 4),
                    Text('Rappels actifs', style: TypographieApp.labelSm(CouleursApp.bleuNuit).copyWith(fontSize: 10)),
                  ],
                ),
              ),
            ],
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
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Container(
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(color: CouleursApp.outline),
        ),
        child: evenementsMoisAsync.when(
          loading: () => const SizedBox(height: 300, child: Center(child: CircularProgressIndicator())),
          error: (e, _) => SizedBox(height: 300, child: Center(child: Text('Erreur : $e'))),
          data: (evenements) {
            return TableCalendar<Evenement>(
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
              onPageChanged: (focusedDay) {
                _focusedDay = focusedDay;
                ref.read(moisSelectionneProvider.notifier).state = focusedDay;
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
                titleTextStyle: TypographieApp.titleMd(CouleursApp.bleuNuit),
                leftChevronIcon: const Icon(Icons.chevron_left, color: CouleursApp.bleuNuit, size: 20),
                rightChevronIcon: const Icon(Icons.chevron_right, color: CouleursApp.bleuNuit, size: 20),
              ),
              calendarStyle: CalendarStyle(
                outsideDaysVisible: false,
                todayDecoration: const BoxDecoration(
                  color: CouleursApp.accentSoft,
                  shape: BoxShape.circle,
                ),
                todayTextStyle: TypographieApp.labelLg(CouleursApp.bleuNuit),
                selectedDecoration: const BoxDecoration(
                  color: CouleursApp.bleuNuit,
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: TypographieApp.labelLg(CouleursApp.ivoire),
                defaultTextStyle: TypographieApp.labelLg(CouleursApp.bleuNuit),
                weekendTextStyle: TypographieApp.labelLg(CouleursApp.muted),
                markerDecoration: const BoxDecoration(
                  color: CouleursApp.vertElectrique,
                  shape: BoxShape.circle,
                ),
                markersMaxCount: 3,
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 10),
                weekendStyle: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 10),
              ),
            );
          },
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // SÉPARATEUR JOUR SÉLECTIONNÉ
  // ───────────────────────────────────────────────
  Widget _separateurJour() {
    final dateStr = DateFormat('EEEE dd MMMM', 'fr_FR').format(_selectedDay);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin, vertical: 8),
      child: Row(
        children: [
          Text(
            dateStr.capitalizeFirst(),
            style: TypographieApp.titleMd(CouleursApp.bleuNuit),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Divider(color: CouleursApp.outline)),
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
            child: Text('Aucun événement prévu.', style: TypographieApp.bodyMd(CouleursApp.muted)),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.only(
            left: EspacementsApp.pageMargin,
            right: EspacementsApp.pageMargin,
            bottom: EspacementsApp.navClearance + 60, // +60 pour le FAB
          ),
          itemCount: evenements.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            return _carteEvenement(evenements[index]);
          },
        );
      },
    );
  }

  // ───────────────────────────────────────────────
  // CARTE ÉVÉNEMENT (Fidèle à la maquette)
  // ───────────────────────────────────────────────
  Widget _carteEvenement(Evenement event) {
    // Couleurs basées sur la catégorie
    Color fond = CouleursApp.surfaceSubtle;
    Color bordure = CouleursApp.outline;
    Color badgeFond = CouleursApp.bleuNuit;
    Color badgeTexte = CouleursApp.blanc;
    Color titreCouleur = CouleursApp.bleuNuit;

    if (event.categorie.toLowerCase() == 'professionnel') {
      fond = CouleursApp.surfaceCard;
      bordure = CouleursApp.bleuNuit;
    } else if (event.categorie.toLowerCase() == 'académique') {
      fond = CouleursApp.accentSoft; // Attention: accentSoft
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

    return GestureDetector(
      onTap: () => context.go('${RouteurApp.agendaDetail}/${event.id}'),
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
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: badgeFond,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  ),
                  child: Text(
                    event.categorie.toUpperCase(),
                    style: TypographieApp.labelSm(badgeTexte).copyWith(fontSize: 9),
                  ),
                ),
                const Spacer(),
                Text(
                  '$heureDebut — $heureFin',
                  style: TypographieApp.monoSm(CouleursApp.muted).copyWith(fontSize: 10),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              event.titre,
              style: TypographieApp.labelLg(titreCouleur).copyWith(fontWeight: FontWeight.w700),
            ),
            if (event.lieu.isNotEmpty) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 12, color: CouleursApp.muted),
                  const SizedBox(width: 4),
                  Text(event.lieu, style: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 10)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Petite extension pour mettre la première lettre en majuscule
extension StringCasingExtension on String {
  String capitalizeFirst() => isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
}