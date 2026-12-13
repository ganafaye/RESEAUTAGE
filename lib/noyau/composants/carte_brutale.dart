import 'package:flutter/material.dart';
import '../theme/couleurs_app.dart';
import '../theme/espacements_app.dart';

/// Carte signature RESEAUTAGE : bordure nette + ombre dure décalée.
/// À utiliser pour les surfaces clés (carte d'événement, contact mis en avant,
/// carte d'identité, bloc Scanner). Pour les cartes neutres, préférer `Card`.
class CarteBrutale extends StatelessWidget {
  final Widget child;
  final Color fond;
  final Color bordure;
  final Color ombre;
  final double decalage;
  final double rayon;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  const CarteBrutale({
    super.key,
    required this.child,
    this.fond = CouleursApp.surfaceCard,
    this.bordure = CouleursApp.outlineStrong,
    this.ombre = CouleursApp.bleuNuit,
    this.decalage = 3,
    this.rayon = EspacementsApp.rDefault,
    this.padding = const EdgeInsets.all(EspacementsApp.gutterLg),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final carte = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: fond,
        borderRadius: BorderRadius.circular(rayon),
        border: Border.all(color: bordure, width: 1.5),
      ),
      child: child,
    );

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.only(right: decalage, bottom: decalage),
        child: Stack(
          children: [
            Positioned.fill(
              child: Transform.translate(
                offset: Offset(decalage, decalage),
                child: Container(
                  decoration: BoxDecoration(
                    color: ombre,
                    borderRadius: BorderRadius.circular(rayon),
                  ),
                ),
              ),
            ),
            carte,
          ],
        ),
      ),
    );
  }
}