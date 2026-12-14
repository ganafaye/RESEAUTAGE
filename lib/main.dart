import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'noyau/services/preferences_app.dart';
import 'services/service_notifications.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr_FR', null);
  await ServiceNotifications.instance.initialiser();

  final prefs = await SharedPreferences.getInstance();
  final preferencesApp = PreferencesApp(prefs);

  runApp(
    ProviderScope(
      overrides: [
        preferencesAppProvider.overrideWithValue(preferencesApp),
      ],
      child: const ReseautageApp(),
    ),
  );
}