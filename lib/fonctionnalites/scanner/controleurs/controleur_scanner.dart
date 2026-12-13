import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Données contenues dans un QR RESEAUTAGE, après décodage.
class ResultatScan {
  final String nomComplet;
  final String titre;
  final String organisation;
  final String email;
  final String telephone;
  final String mode;

  ResultatScan({
    required this.nomComplet,
    required this.titre,
    required this.organisation,
    required this.email,
    required this.telephone,
    required this.mode,
  });

  bool get estValide => nomComplet.isNotEmpty;
}

/// Parse le contenu d'un QR. Retourne null si ce n'est pas un QR RESEAUTAGE.
ResultatScan? parserQr(String contenu) {
  try {
    final data = jsonDecode(contenu) as Map<String, dynamic>;
    if (data['app'] != 'RESEAUTAGE') return null;
    return ResultatScan(
      nomComplet: (data['n'] ?? '').toString(),
      titre: (data['t'] ?? '').toString(),
      organisation: (data['o'] ?? '').toString(),
      email: (data['e'] ?? '').toString(),
      telephone: (data['p'] ?? '').toString(),
      mode: (data['mode'] ?? 'local').toString(),
    );
  } catch (_) {
    return null;
  }
}

/// Résultat du dernier scan (null si aucun).
final resultatScanProvider = StateProvider<ResultatScan?>((ref) => null);