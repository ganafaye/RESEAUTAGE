import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'services/service_notifications.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr_FR', null);
  await ServiceNotifications.instance.initialiser(); // ✨ Ajouté

  runApp(const ProviderScope(child: ReseautageApp()));
}