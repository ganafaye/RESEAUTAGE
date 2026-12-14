import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../donnees/base_donnees_provider.dart';
import '../../../donnees/depots/depot_notifications.dart';

final depotNotificationsProvider = Provider<DepotNotifications>((ref) {
  return DepotNotifications(ref.watch(baseDonneesProvider));
});

final notificationsProvider =
    FutureProvider<List<NotificationApp>>((ref) async {
  return ref.watch(depotNotificationsProvider).charger();
});

/// Nombre de notifications urgentes (pour le badge sur l'accueil).
final nombreNotifsUrgentesProvider = FutureProvider<int>((ref) async {
  final notifs = await ref.watch(notificationsProvider.future);
  return notifs.where((n) => n.priorite == 'urgent').length;
});

/// Filtre actif : 'tout' | 'urgent'
final filtreNotifsProvider = StateProvider<String>((ref) => 'tout');