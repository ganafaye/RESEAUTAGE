import 'package:flutter/material.dart';
import '../theme/couleurs_app.dart';
import '../theme/espacements_app.dart';
import '../theme/typographie_app.dart';

class EtatVide extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String? sousTitre;
  final Widget? action;

  const EtatVide({
    super.key,
    required this.icone,
    required this.titre,
    this.sousTitre,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(EspacementsApp.gutterXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: CouleursApp.accentSoft,
                borderRadius: BorderRadius.circular(EspacementsApp.rLg),
                border: Border.all(color: CouleursApp.accent, width: 1.5),
              ),
              child: Icon(icone, size: 32, color: CouleursApp.onAccentSoft),
            ),
            const SizedBox(height: EspacementsApp.gutterLg),
            Text(
              titre,
              textAlign: TextAlign.center,
              style: TypographieApp.headlineMd(CouleursApp.onSurface),
            ),
            if (sousTitre != null) ...[
              const SizedBox(height: EspacementsApp.gutterSm),
              Text(
                sousTitre!,
                textAlign: TextAlign.center,
                style: TypographieApp.bodyMd(CouleursApp.muted),
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: EspacementsApp.gutterLg),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}