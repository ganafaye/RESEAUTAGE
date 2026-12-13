import 'package:flutter/material.dart';
import '../theme/couleurs_app.dart';
import '../theme/espacements_app.dart';
import '../theme/typographie_app.dart';

enum StyleBouton { principal, secondaire, contour, danger }

class BoutonPrincipal extends StatelessWidget {
  final String libelle;
  final IconData? icone;
  final VoidCallback? onPressed;
  final StyleBouton style;
  final bool pleineLargeur;
  final bool petit;

  const BoutonPrincipal({
    super.key,
    required this.libelle,
    this.icone,
    this.onPressed,
    this.style = StyleBouton.principal,
    this.pleineLargeur = true,
    this.petit = false,
  });

  @override
  Widget build(BuildContext context) {
    final (fond, texte, bordure) = switch (style) {
      StyleBouton.principal => (
          CouleursApp.accent,
          CouleursApp.onAccent,
          CouleursApp.outlineStrong,
        ),
      StyleBouton.secondaire => (
          CouleursApp.primary,
          CouleursApp.onPrimary,
          CouleursApp.outlineStrong,
        ),
      StyleBouton.contour => (
          CouleursApp.surfaceCard,
          CouleursApp.onSurfaceCard,
          CouleursApp.outlineStrong,
        ),
      StyleBouton.danger => (
          CouleursApp.coral,
          CouleursApp.onCoral,
          CouleursApp.outlineStrong,
        ),
    };

    final styleTexte = petit
        ? TypographieApp.labelMd(texte)
        : TypographieApp.labelLg(texte).copyWith(fontWeight: FontWeight.w700);

    return SizedBox(
      width: pleineLargeur ? double.infinity : null,
      height: petit ? 40 : 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: fond,
          foregroundColor: texte,
          disabledBackgroundColor: fond.withValues(alpha: 0.4),
          disabledForegroundColor: texte.withValues(alpha: 0.6),
          padding: EdgeInsets.symmetric(horizontal: petit ? 14 : 20),
          minimumSize: Size(0, petit ? 40 : 52),   // ← ligne ajoutée
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rDefault),
            side: BorderSide(color: bordure, width: 1.5),
          ),
        ),
        child: Row(
          mainAxisSize: pleineLargeur ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icone != null) ...[
              Icon(icone, size: petit ? 16 : 18, color: texte),
              const SizedBox(width: EspacementsApp.gutterSm),
            ],
            Flexible(
              child: Text(
                libelle,
                overflow: TextOverflow.ellipsis,
                style: styleTexte,
              ),
            ),
          ],
        ),
      ),
    );
  }
}