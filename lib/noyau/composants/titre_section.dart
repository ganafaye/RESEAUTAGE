import 'package:flutter/material.dart';
import '../theme/couleurs_app.dart';
import '../theme/espacements_app.dart';
import '../theme/typographie_app.dart';

class TitreSection extends StatelessWidget {
  final String titre;
  final String? action;
  final VoidCallback? onAction;

  const TitreSection({
    super.key,
    required this.titre,
    this.action,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: EspacementsApp.gutterMd),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titre, style: TypographieApp.titleMd(CouleursApp.onSurface)),
          if (action != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                foregroundColor: CouleursApp.muted,
              ),
              child: Text(action!, style: TypographieApp.labelMd(CouleursApp.muted)),
            ),
        ],
      ),
    );
  }
}