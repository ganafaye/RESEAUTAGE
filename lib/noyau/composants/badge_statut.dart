import 'package:flutter/material.dart';
import '../theme/couleurs_app.dart';
import '../theme/espacements_app.dart';
import '../theme/typographie_app.dart';

enum TypeBadge { neutre, accent, corail, fonce, doux }

class BadgeStatut extends StatelessWidget {
  final String texte;
  final TypeBadge type;
  final IconData? icone;

  const BadgeStatut({
    super.key,
    required this.texte,
    this.type = TypeBadge.neutre,
    this.icone,
  });

  @override
  Widget build(BuildContext context) {
    final (fond, texteColor, bordure) = switch (type) {
      TypeBadge.neutre => (
          CouleursApp.surfaceSubtle,
          CouleursApp.onSurfaceSubtle,
          CouleursApp.outline,
        ),
      TypeBadge.accent => (
          CouleursApp.accent,
          CouleursApp.onAccent,
          CouleursApp.outlineStrong,
        ),
      TypeBadge.corail => (
          CouleursApp.coralSoft,
          CouleursApp.onCoralSoft,
          CouleursApp.coral,
        ),
      TypeBadge.fonce => (
          CouleursApp.surfaceDark,
          CouleursApp.onSurfaceDark,
          CouleursApp.outlineStrong,
        ),
      TypeBadge.doux => (
          CouleursApp.accentSoft,
          CouleursApp.onAccentSoft,
          CouleursApp.accent,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: fond,
        borderRadius: BorderRadius.circular(EspacementsApp.rFull),
        border: Border.all(color: bordure, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icone != null) ...[
            Icon(icone, size: 12, color: texteColor),
            const SizedBox(width: 4),
          ],
          Text(texte, style: TypographieApp.labelSm(texteColor)),
        ],
      ),
    );
  }
}