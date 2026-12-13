import 'package:flutter/material.dart';
import '../theme/couleurs_app.dart';
import '../theme/espacements_app.dart';
import '../theme/typographie_app.dart';

class ChampRecherche extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final Widget? suffixe;

  const ChampRecherche({
    super.key,
    this.hint = 'Rechercher…',
    this.onChanged,
    this.controller,
    this.suffixe,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: CouleursApp.surfaceCard,
        borderRadius: BorderRadius.circular(EspacementsApp.rFull),
        border: Border.all(color: CouleursApp.outline, width: 1),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Icon(Icons.search, size: 18, color: CouleursApp.grisBleute),
          const SizedBox(width: EspacementsApp.gutterSm),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: TypographieApp.bodyMd(CouleursApp.onSurface),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (suffixe != null) suffixe!,
        ],
      ),
    );
  }
}