import 'package:flutter/material.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';

class EcranMonReseau extends StatelessWidget {
  const EcranMonReseau({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(EspacementsApp.pageMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: EspacementsApp.gutterLg),
              Text('CONTACTS',
                  style: TypographieApp.surTitre(CouleursApp.grisBleute)),
              const SizedBox(height: EspacementsApp.gutterSm),
              Text('Mon Réseau',
                  style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
              const SizedBox(height: EspacementsApp.gutterXs),
              Text('Écran complet au Module 4.',
                  style: TypographieApp.bodyMd(CouleursApp.muted)),
            ],
          ),
        ),
      ),
    );
  }
}