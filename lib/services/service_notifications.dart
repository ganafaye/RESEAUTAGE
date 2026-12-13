import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class ServiceNotifications {
  ServiceNotifications._();
  static final ServiceNotifications instance = ServiceNotifications._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialise = false;

  Future<void> initialiser() async {
    if (_initialise) return;

    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Africa/Dakar'));

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    // Demander la permission Android 13+
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    _initialise = true;
  }

  Future<void> planifier({
    required int id,
    required String titre,
    required String corps,
    required DateTime quand,
  }) async {
    await initialiser();
    if (quand.isBefore(DateTime.now())) return; // ne pas planifier dans le passé

    await _plugin.zonedSchedule(
      id,
      titre,
      corps,
      tz.TZDateTime.from(quand, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'reseautage_rappels',
          'Rappels RESEAUTAGE',
          channelDescription: 'Rappels d\'événements et de rencontres',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      // ✨ CORRECTION : paramètre requis ajouté
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      // ✨ CORRECTION : androidScheduleMode est parfois requis, il est déjà là
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  Future<void> annuler(int id) async {
    await initialiser();
    await _plugin.cancel(id);
  }
}