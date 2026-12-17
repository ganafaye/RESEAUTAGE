import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Données contenues dans un QR RESEAUTAGE, après décodage.
class ResultatScan {
  final String nomComplet;
  final String titre;
  final String organisation;
  final String localisation;
  final String bio;
  final String email;
  final String telephone;
  final String linkedin;
  final String github;
  final String portfolio;
  final String mode;

  ResultatScan({
    required this.nomComplet,
    required this.titre,
    required this.organisation,
    this.localisation = '',
    this.bio = '',
    required this.email,
    required this.telephone,
    this.linkedin = '',
    this.github = '',
    this.portfolio = '',
    required this.mode,
  });

  bool get estValide => nomComplet.isNotEmpty;
}

/// Parse le contenu d'un QR. Retourne null si ce n'est pas un QR RESEAUTAGE.
ResultatScan? parserQr(String contenu) {
  final texte = contenu.trim();
  if (texte.toUpperCase().startsWith('BEGIN:VCARD')) {
    return _parserVcard(texte);
  }

  try {
    final data = jsonDecode(contenu) as Map<String, dynamic>;
    if (data['app'] != 'RESEAUTAGE') return null;
    final links = data['links'] is Map
        ? Map<String, dynamic>.from(data['links'] as Map)
        : <String, dynamic>{};
    return ResultatScan(
      nomComplet: (data['n'] ?? '').toString(),
      titre: (data['t'] ?? '').toString(),
      organisation: (data['o'] ?? '').toString(),
      localisation: (data['l'] ?? '').toString(),
      bio: (data['b'] ?? '').toString(),
      email: (data['e'] ?? '').toString(),
      telephone: (data['p'] ?? '').toString(),
      linkedin: (links['linkedin'] ?? '').toString(),
      github: (links['github'] ?? '').toString(),
      portfolio: (links['portfolio'] ?? '').toString(),
      mode: (data['mode'] ?? 'local').toString(),
    );
  } catch (_) {
    return null;
  }
}

/// Résultat du dernier scan (null si aucun).
ResultatScan _parserVcard(String contenu) {
  String lireChamp(String nom) {
    final ligne = RegExp(
      '^$nom(?:;[^:]*)?:',
      caseSensitive: false,
      multiLine: true,
    ).firstMatch(contenu);
    if (ligne == null) return '';
    final fin = contenu.indexOf('\n', ligne.start);
    final chaine = fin == -1
        ? contenu.substring(ligne.start)
        : contenu.substring(ligne.start, fin);
    final colonne = chaine.indexOf(':');
    if (colonne == -1) return '';
    return chaine
        .substring(colonne + 1)
        .trim()
        .replaceAll('\\n', '\n')
        .replaceAll('\\,', ',')
        .replaceAll('\\;', ';')
        .replaceAll('\\\\', '\\');
  }

  String lireUrl(String type) {
    final ligne = RegExp(
      '^URL;TYPE=$type:',
      caseSensitive: false,
      multiLine: true,
    ).firstMatch(contenu);
    if (ligne == null) return '';
    final fin = contenu.indexOf('\n', ligne.start);
    final chaine = fin == -1
        ? contenu.substring(ligne.start)
        : contenu.substring(ligne.start, fin);
    final colonne = chaine.indexOf(':');
    return colonne == -1 ? '' : chaine.substring(colonne + 1).trim();
  }

  var nom = lireChamp('FN');
  if (nom.isEmpty) {
    final n = lireChamp('N');
    final parties = n.split(';');
    nom = parties.length > 1
        ? '${parties[1]} ${parties.first}'.trim()
        : n;
  }
  String premiereUrl(String nomChamp) {
    for (final ligne in RegExp(
      '^URL(?:;[^:]*)?:',
      caseSensitive: false,
      multiLine: true,
    ).allMatches(contenu)) {
      final fin = contenu.indexOf('\n', ligne.start);
      final chaine = fin == -1
          ? contenu.substring(ligne.start)
          : contenu.substring(ligne.start, fin);
      if (chaine.toLowerCase().contains(nomChamp.toLowerCase())) {
        final colonne = chaine.indexOf(':');
        return colonne == -1 ? '' : chaine.substring(colonne + 1).trim();
      }
    }
    return '';
  }

  return ResultatScan(
    nomComplet: nom,
    titre: lireChamp('TITLE'),
    organisation: lireChamp('ORG'),
    localisation: lireChamp('ADR'),
    bio: lireChamp('NOTE'),
    email: lireChamp('EMAIL'),
    telephone: lireChamp('TEL'),
    linkedin: lireUrl('LinkedIn').isNotEmpty
        ? lireUrl('LinkedIn')
        : premiereUrl('linkedin'),
    github: lireUrl('GitHub').isNotEmpty
        ? lireUrl('GitHub')
        : premiereUrl('github'),
    portfolio: lireUrl('Portfolio').isNotEmpty
        ? lireUrl('Portfolio')
        : premiereUrl('portfolio'),
    mode: 'vcard',
  );
}

final resultatScanProvider = StateProvider<ResultatScan?>((ref) => null);