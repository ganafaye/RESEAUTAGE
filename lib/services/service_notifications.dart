import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class ServiceNotifications {
  ServiceNotifications._();
  static final ServiceNotifications instance = ServiceNotifications._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialise = false;

  /// Canal Android (créé explicitement pour éviter les échecs silencieux)
  static const String _canalId = 'reseautage_rappels';
  static const String _canalNom = 'Rappels RESEAUTAGE';
  static const String _canalDescription =
      'Rappels d\'événements et de suivis';

  /// Initialise le plugin + permissions + canal Android.
  Future<void> initialiser() async {
    if (_initialise) return;

    // 1. Timezone
    tz.initializeTimeZones();
    try {
      tz.setLocalLocation(tz.getLocation('Africa/Dakar'));
    } catch (e) {
      // Fallback UTC si le fuseau n'est pas trouvé
      debugPrint('⚠️ Timezone Africa/Dakar introuvable : $e');
      tz.setLocalLocation(tz.UTC);
    }

    // 2. Config initiale
    const android =
        AndroidInitializationSettings('@drawable/ic_launcher_foreground');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    // 3. Demander les permissions Android
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      // 3a. Notifications (Android 13+)
      await androidPlugin.requestNotificationsPermission();

      // 3b. Alarmes exactes (Android 12+) — CRUCIAL
      await androidPlugin.requestExactAlarmsPermission();

      // 3c. Créer le canal explicitement
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          _canalId,
          _canalNom,
          description: _canalDescription,
          importance: Importance.max,
          playSound: true,
          enableVibration: true,
        ),
      );
    }

    _initialise = true;
  }

  /// Vérifie si les notifications sont autorisées ET les alarmes exactes aussi.
  Future<bool> notificationsAutorisees() async {
    await initialiser();
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin == null) return true;

    final notifsOk = await androidPlugin.areNotificationsEnabled() ?? false;
    final exactOk = await androidPlugin.canScheduleExactNotifications() ?? false;
    return notifsOk && exactOk;
  }

  /// Planifie une notification. Retourne true si succès, false si échec.
  Future<bool> planifier({
    required int id,
    required String titre,
    required String corps,
    required DateTime quand,
  }) async {
    await initialiser();

    if (quand.isBefore(DateTime.now())) {
      debugPrint('⚠️ Notification #$id ignorée : date passée');
      return false;
    }

    try {
      // Tente d'abord avec exactAllowWhileIdle (Android 12+ : permission requise)
      await _plugin.zonedSchedule(
        id,
        titre,
        corps,
        tz.TZDateTime.from(quand, tz.local),
        NotificationDetails(
          android: AndroidNotificationDetails(
            _canalId,
            _canalNom,
            icon: '@drawable/ic_launcher_foreground',
            channelDescription: _canalDescription,
            importance: Importance.max,
            priority: Priority.high,
            styleInformation: BigTextStyleInformation(
              corps,
              contentTitle: titre,
              summaryText: 'RESEAUTAGE',
            ),
            category: AndroidNotificationCategory.reminder,
            visibility: NotificationVisibility.public,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );
      debugPrint('✅ Notification #$id planifiée pour $quand');
      return true;
    } catch (e) {
      // Si exact échoue (permission refusée) → fallback inexact
      debugPrint(
          '⚠️ Exact alarm refusé pour #$id ($e) → fallback inexact');
      try {
        await _plugin.zonedSchedule(
          id,
          titre,
          corps,
          tz.TZDateTime.from(quand, tz.local),
          NotificationDetails(
            android: AndroidNotificationDetails(
              _canalId,
              _canalNom,
              icon: '@drawable/ic_launcher_foreground',
              channelDescription: _canalDescription,
              importance: Importance.max,
              priority: Priority.high,
              styleInformation: BigTextStyleInformation(
                corps,
                contentTitle: titre,
                summaryText: 'RESEAUTAGE',
              ),
            ),
            iOS: const DarwinNotificationDetails(),
          ),
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
        debugPrint('✅ Notification #$id planifiée (inexact) pour $quand');
        return true;
      } catch (e2) {
        debugPrint('❌ Échec planification #$id : $e2');
        return false;
      }
    }
  }

  /// Annule une notification.
  Future<void> annuler(int id) async {
    await initialiser();
    await _plugin.cancel(id);
  }

  /// Annule plusieurs notifications par leurs ids.
  Future<void> annulerPlusieurs(List<int> ids) async {
    await initialiser();
    for (final id in ids) {
      await _plugin.cancel(id);
    }
  }

  /// Envoie une notification IMMÉDIATE (pour tester).
  Future<void> envoyerTest({
    required int id,
    required String titre,
    required String corps,
  }) async {
    await initialiser();
    try {
      await _plugin.show(
        id,
        titre,
        corps,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _canalId,
            _canalNom,
            icon: '@drawable/ic_launcher_foreground',
            channelDescription: _canalDescription,
            importance: Importance.max,
            priority: Priority.high,
            styleInformation: BigTextStyleInformation(
              corps,
              contentTitle: titre,
              summaryText: 'RESEAUTAGE',
            ),
          ),
          iOS: const DarwinNotificationDetails(),
        ),
      );
      debugPrint('✅ Notification test #$id envoyée');
    } catch (e) {
      debugPrint('❌ Échec test #$id : $e');
    }
  }
}