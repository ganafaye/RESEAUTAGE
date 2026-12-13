import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'noyau/navigation/routeur_app.dart';
import 'noyau/theme/theme_app.dart';

class ReseautageApp extends ConsumerWidget {
  const ReseautageApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'RESEAUTAGE',
      debugShowCheckedModeBanner: false,
      theme: ThemeApp.clair(),
      routerConfig: RouteurApp.routeur,
    );
  }
}