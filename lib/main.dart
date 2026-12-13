import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart'; // ← Import ajouté
import 'app.dart';

void main() async {
  // 1. Obligatoire quand on fait de l'asynchrone dans main()
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialisation de la langue française pour le formatage des dates
  await initializeDateFormatting('fr_FR', null);

  runApp(
    const ProviderScope(
      child: ReseautageApp(),
    ),
  );
}