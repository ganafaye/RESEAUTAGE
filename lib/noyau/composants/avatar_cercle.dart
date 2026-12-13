import 'dart:io';

import 'package:flutter/material.dart';
import '../theme/couleurs_app.dart';
import '../theme/typographie_app.dart';

class AvatarCercle extends StatelessWidget {
  final String nom;
  final String? imagePath;
  final double taille;
  final bool avecBordure;
  final Color fond;
  final Color couleurTexte;

  const AvatarCercle({
    super.key,
    required this.nom,
    this.imagePath,
    this.taille = 44,
    this.avecBordure = true,
    this.fond = CouleursApp.bleuNuit,
    this.couleurTexte = CouleursApp.blanc,
  });

  String get _initiales {
    final parties = nom
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parties.isEmpty) return '?';
    if (parties.length == 1) return parties[0][0].toUpperCase();
    return (parties[0][0] + parties[1][0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final bordure = avecBordure
        ? Border.all(color: CouleursApp.blanc, width: 2)
        : null;

    final initiales = Text(
      _initiales,
      style: TypographieApp.titleMd(couleurTexte).copyWith(
        fontSize: taille * 0.36,
        fontWeight: FontWeight.w700,
      ),
    );

    final contenu = imagePath != null
        ? ClipOval(
            child: Image.file(
              File(imagePath!),
              width: taille,
              height: taille,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Center(child: initiales),
            ),
          )
        : Center(child: initiales);

    return Container(
      width: taille,
      height: taille,
      decoration: BoxDecoration(
        color: fond,
        shape: BoxShape.circle,
        border: bordure,
      ),
      clipBehavior: Clip.antiAlias,
      child: contenu,
    );
  }
}