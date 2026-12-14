import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import '../base_donnees.dart';

/// Modèle unifié pour l'écran Notifications.
class NotificationApp {
  final String id;
  final String titre;
  final String message;
  final String type; // 'suivi', 'evenement', 'contact'
  final String priorite; // 'urgent', 'normal', 'info'
  final DateTime date;
  final int cibleId;

  NotificationApp({
    required this.id,
    required this.titre,
    required this.message,
    required this.type,
    required this.priorite,
    required this.date,
    required this.cibleId,
  });
}

class DepotNotifications {
  final BaseDonnees _base;
  DepotNotifications(this._base);

  Future<List<NotificationApp>> charger() async {
    final now = DateTime.now();
    final dans3Jours = now.add(const Duration(days: 3));
    final dans7Jours = now.add(const Duration(days: 7));
    final ilYa7Jours = now.subtract(const Duration(days: 7));

    final notifs = <NotificationApp>[];

    // 1. Suivis en retard (urgent)
    final suivisRetard = await (_base.select(_base.suivis).join([
      innerJoin(
          _base.contacts, _base.contacts.id.equalsExp(_base.suivis.contactId)),
    ])..where(
        _base.suivis.statut.equals('en_attente') &
        _base.suivis.echeance.isSmallerThanValue(now)))
        .get();

    for (final row in suivisRetard) {
      final s = row.readTable(_base.suivis);
      final c = row.readTable(_base.contacts);
      notifs.add(NotificationApp(
        id: 'suivi-${s.id}',
        titre: 'Relance en retard',
        message: '${c.nomComplet} · ${s.libelle}',
        type: 'suivi',
        priorite: 'urgent',
        date: s.echeance ?? now,
        cibleId: c.id,
      ));
    }

    // 2. Événements dans les 3 jours (urgent)
    final eventsProches = await (_base.select(_base.evenements)
          ..where((t) =>
              t.dateDebut.isBiggerOrEqualValue(now) &
              t.dateDebut.isSmallerThanValue(dans3Jours))
          ..orderBy([(t) => OrderingTerm.asc(t.dateDebut)]))
        .get();

    for (final e in eventsProches) {
      notifs.add(NotificationApp(
        id: 'event-urgent-${e.id}',
        titre: 'Événement imminent',
        message:
            '${e.titre} · ${DateFormat('dd MMM', 'fr_FR').format(e.dateDebut)}',
        type: 'evenement',
        priorite: 'urgent',
        date: e.dateDebut,
        cibleId: e.id,
      ));
    }

    // 3. Événements dans la semaine (normal)
    final eventsSemaine = await (_base.select(_base.evenements)
          ..where((t) =>
              t.dateDebut.isBiggerOrEqualValue(dans3Jours) &
              t.dateDebut.isSmallerThanValue(dans7Jours))
          ..orderBy([(t) => OrderingTerm.asc(t.dateDebut)]))
        .get();

    for (final e in eventsSemaine) {
      notifs.add(NotificationApp(
        id: 'event-normal-${e.id}',
        titre: 'À venir cette semaine',
        message: e.titre,
        type: 'evenement',
        priorite: 'normal',
        date: e.dateDebut,
        cibleId: e.id,
      ));
    }

    // 4. Suivis à venir dans les 7 jours (normal)
    final suivisProches = await (_base.select(_base.suivis).join([
      innerJoin(
          _base.contacts, _base.contacts.id.equalsExp(_base.suivis.contactId)),
    ])..where(
        _base.suivis.statut.equals('en_attente') &
        _base.suivis.echeance.isBiggerOrEqualValue(now) &
        _base.suivis.echeance.isSmallerThanValue(dans7Jours)))
        .get();

    for (final row in suivisProches) {
      final s = row.readTable(_base.suivis);
      final c = row.readTable(_base.contacts);
      notifs.add(NotificationApp(
        id: 'suivi-${s.id}',
        titre: 'Suivi à venir',
        message: '${c.nomComplet} · ${s.libelle}',
        type: 'suivi',
        priorite: 'normal',
        date: s.echeance ?? now,
        cibleId: c.id,
      ));
    }

    // 5. Nouveaux contacts récents (info)
    final contactsRecents = await (_base.select(_base.contacts)
          ..where((t) => t.creeLe.isBiggerOrEqualValue(ilYa7Jours))
          ..orderBy([(t) => OrderingTerm.desc(t.creeLe)]))
        .get();

    for (final c in contactsRecents) {
      notifs.add(NotificationApp(
        id: 'contact-${c.id}',
        titre: 'Nouveau contact',
        message: '${c.nomComplet} · ${c.profession}',
        type: 'contact',
        priorite: 'info',
        date: c.creeLe,
        cibleId: c.id,
      ));
    }

    // Tri : urgent d'abord, puis par date décroissante
    notifs.sort((a, b) {
      const ordre = {'urgent': 0, 'normal': 1, 'info': 2};
      final diff = ordre[a.priorite]!.compareTo(ordre[b.priorite]!);
      if (diff != 0) return diff;
      return b.date.compareTo(a.date);
    });

    return notifs;
  }
}