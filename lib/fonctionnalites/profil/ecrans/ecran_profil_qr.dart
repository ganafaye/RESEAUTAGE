import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../donnees/base_donnees.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../controleurs/controleur_profil.dart';

enum ModeQr { echangeLocal, profilPublic }

class EcranProfilQr extends ConsumerStatefulWidget {
  const EcranProfilQr({super.key});

  @override
  ConsumerState<EcranProfilQr> createState() => _EcranProfilQrState();
}

class _EcranProfilQrState extends ConsumerState<EcranProfilQr> {
  ModeQr _mode = ModeQr.echangeLocal;

  /// Construit la chaîne encodée dans le QR.
  String _contenuQr(Profil profil) {
    if (_mode == ModeQr.profilPublic) {
      // Placeholder : sera une vraie URL publique au Module final
      return 'https://reseautage.app/p/${profil.id}';
    }
    // Échange local : JSON compact sans données privées (pas de bio, notes, etc.)
    final data = {
      'app': 'RESEAUTAGE',
      'v': 1,
      'mode': 'local',
      'n': profil.nomComplet,
      't': profil.titre,
      'o': profil.organisation,
      'e': profil.email,
      'p': profil.telephone,
    };
    return jsonEncode(data);
  }

  @override
  Widget build(BuildContext context) {
    final profilAsync = ref.watch(profilActuelProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        child: profilAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Erreur : $e')),
          data: (profil) {
            if (profil == null) {
              return const Center(child: CircularProgressIndicator());
            }
            final contenu = _contenuQr(profil);
            return Column(
              children: [
                _entete(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: EspacementsApp.pageMargin,
                      vertical: 8,
                    ),
                    child: _carteQr(profil, contenu),
                  ),
                ),
                _actions(context, contenu),
              ],
            );
          },
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _entete(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: EspacementsApp.pageMargin,
        right: EspacementsApp.pageMargin,
        top: 16,
        bottom: 8,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.go(RouteurApp.profil),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: CouleursApp.surfaceCard,
                shape: BoxShape.circle,
                border: Border.all(color: CouleursApp.outline),
              ),
              child: const Icon(Icons.arrow_back, size: 16, color: CouleursApp.bleuNuit),
            ),
          ),
          const Spacer(),
          Text(
            'CARTE NUMÉRIQUE',
            style: TypographieApp.surTitre(CouleursApp.muted).copyWith(
              fontSize: 10,
              letterSpacing: 2,
            ),
          ),
          const Spacer(),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              shape: BoxShape.circle,
              border: Border.all(color: CouleursApp.outline),
            ),
            child: const Icon(Icons.fullscreen, size: 18, color: CouleursApp.bleuNuit),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // CARTE QR
  // ───────────────────────────────────────────────
  Widget _carteQr(Profil profil, String contenu) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          color: CouleursApp.bleuNuit,
          borderRadius: BorderRadius.circular(EspacementsApp.rXl),
        ),
        padding: const EdgeInsets.all(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: CouleursApp.blanc,
            borderRadius: BorderRadius.circular(EspacementsApp.rLg),
            border: Border.all(color: CouleursApp.vertElectrique, width: 3),
          ),
          child: Column(
            children: [
              // Header profil
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: CouleursApp.bleuNuit,
                      borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _initiales(profil.nomComplet),
                      style: TypographieApp.labelLg(CouleursApp.ivoire),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profil.nomComplet,
                          style: TypographieApp.titleMd(CouleursApp.bleuNuit),
                        ),
                        Text(
                          profil.titre,
                          style: TypographieApp.bodySm(CouleursApp.muted),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '· ${profil.organisation}',
                          style: TypographieApp.labelSm(CouleursApp.muted)
                              .copyWith(fontSize: 10),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _toggleMode(),
              const SizedBox(height: 14),
              // QR Code
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: CouleursApp.blanc,
                  borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                  border: Border.all(color: CouleursApp.bleuNuit, width: 1.5),
                ),
                child: QrImageView(
                  data: contenu,
                  version: QrVersions.auto,
                  size: 220,
                  backgroundColor: CouleursApp.blanc,
                  eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.square,
                    color: CouleursApp.bleuNuit,
                  ),
                  dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: CouleursApp.bleuNuit,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                _mode == ModeQr.echangeLocal
                    ? 'Contient votre vCard structurée. Fonctionne sans connexion Internet.'
                    : 'Lien vers votre profil public. Nécessite une connexion Internet.',
                textAlign: TextAlign.center,
                style: TypographieApp.bodySm(CouleursApp.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // TOGGLE MODE
  // ───────────────────────────────────────────────
  Widget _toggleMode() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceSubtle,
        borderRadius: BorderRadius.circular(EspacementsApp.rSm),
      ),
      child: Row(
        children: [
          Expanded(child: _boutonToggle('Échange local', ModeQr.echangeLocal)),
          Expanded(child: _boutonToggle('Profil public', ModeQr.profilPublic)),
        ],
      ),
    );
  }

  Widget _boutonToggle(String libelle, ModeQr mode) {
    final actif = _mode == mode;
    return GestureDetector(
      onTap: () => setState(() => _mode = mode),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: actif ? CouleursApp.bleuNuit : Colors.transparent,
          borderRadius: BorderRadius.circular(EspacementsApp.rXs),
        ),
        child: Text(
          libelle,
          textAlign: TextAlign.center,
          style: TypographieApp.labelSm(
            actif ? CouleursApp.ivoire : CouleursApp.muted,
          ).copyWith(fontSize: 11),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ACTIONS
  // ───────────────────────────────────────────────
  Widget _actions(BuildContext context, String contenu) {
    return Padding(
      padding: const EdgeInsets.all(EspacementsApp.pageMargin),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () => _partager(context, contenu),
                icon: const Icon(Icons.share_outlined, size: 18),
                label: const Text('Partager'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CouleursApp.accent,
                  foregroundColor: CouleursApp.onAccent,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                    side: const BorderSide(color: CouleursApp.bleuNuit, width: 1.5),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () => _telecharger(context),
                icon: const Icon(Icons.download_outlined, size: 18),
                label: const Text('Télécharger'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: CouleursApp.bleuNuit,
                  backgroundColor: CouleursApp.surfaceCard,
                  side: const BorderSide(color: CouleursApp.bleuNuit, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _partager(BuildContext context, String contenu) {
    // MVP : Snackbar pour l'instant. Partager réellement viendra au Module 10.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _mode == ModeQr.echangeLocal
              ? 'Carte prête à être présentée (échange local)'
              : 'Lien public prêt à être partagé',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _telecharger(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Téléchargement du QR en image — à venir'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String _initiales(String nom) {
    final parties = nom.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parties.isEmpty) return '?';
    if (parties.length == 1) return parties[0][0].toUpperCase();
    return (parties[0][0] + parties[1][0]).toUpperCase();
  }
}