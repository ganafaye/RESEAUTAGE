import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:gal/gal.dart';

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
  final ScreenshotController _captureController = ScreenshotController();

  /// Construit la chaîne encodée dans le QR.
  String _echapperVcard(String value) {
    return value
        .replaceAll('\\', '\\\\')
        .replaceAll('\n', '\\n')
        .replaceAll(',', '\\,')
        .replaceAll(';', '\\;');
  }

  String _contenuQr(Profil profil, List<Ressource> ressources) {
    if (_mode == ModeQr.profilPublic) {
      // Placeholder : sera une vraie URL publique au Module final
      return 'https://reseautage.app/p/${profil.id}';
    }
    final liens = ressources
        .where((r) => r.type == 'lien')
        .map((r) {
          final url = r.url?.trim();
          final value =
              url?.isNotEmpty == true ? url! : r.description.trim();
          if (value.isEmpty) return null;
          final label = r.titre.trim();
          return 'URL;TYPE=${_echapperVcard(label)}:$value';
        })
        .whereType<String>()
        .toList();

    final nom = _echapperVcard(profil.nomComplet.trim());
    final parties = profil.nomComplet.trim().split(RegExp(r'\s+'));
    final prenom = parties.isNotEmpty ? parties.first : '';
    final famille = parties.length > 1 ? parties.sublist(1).join(' ') : '';
    final lignes = <String>[
      'BEGIN:VCARD',
      'VERSION:3.0',
      'FN:$nom',
      'N:${_echapperVcard(famille)};${_echapperVcard(prenom)};;;',
      if (profil.titre.isNotEmpty)
        'TITLE:${_echapperVcard(profil.titre)}',
      if (profil.organisation.isNotEmpty)
        'ORG:${_echapperVcard(profil.organisation)}',
      if (profil.email.isNotEmpty)
        'EMAIL;TYPE=INTERNET:${_echapperVcard(profil.email)}',
      if (profil.telephone.isNotEmpty)
        'TEL;TYPE=CELL:${_echapperVcard(profil.telephone)}',
      if (profil.localisation.isNotEmpty)
        'ADR;TYPE=HOME:;;;${_echapperVcard(profil.localisation)};;;;',
      if (profil.bio.isNotEmpty)
        'NOTE:${_echapperVcard(profil.bio)}',
      ...liens,
      'END:VCARD',
    ];
    return lignes.join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final profilAsync = ref.watch(profilActuelProvider);
    final ressourcesAsync = ref.watch(ressourcesProfilProvider);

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
            final ressources = ressourcesAsync.value ?? const <Ressource>[];
            final contenu = _contenuQr(profil, ressources);
            return Column(
              children: [
                _entete(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: EspacementsApp.pageMargin,
                      vertical: 8,
                    ),
                    child: Screenshot(
                      controller: _captureController,
                      child: _carteQr(profil, contenu, ressources),
                    ),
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
  Widget _carteQr(
    Profil profil,
    String contenu,
    List<Ressource> ressources,
  ) {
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
                    clipBehavior: Clip.antiAlias,
                    child: profil.avatarPath != null &&
                            File(profil.avatarPath!).existsSync()
                        ? Image.file(
                            File(profil.avatarPath!),
                            fit: BoxFit.cover,
                          )
                        : Text(
                            _initiales(profil.nomComplet),
                            style:
                                TypographieApp.labelLg(CouleursApp.ivoire),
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
                if (profil.localisation.isNotEmpty)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: CouleursApp.muted,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        profil.localisation,
                        style: TypographieApp.labelSm(CouleursApp.muted)
                            .copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                if (ressources
                    .where((r) => r.type == 'lien')
                    .isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 6,
                    runSpacing: 6,
                    children: ressources
                        .where((r) => r.type == 'lien')
                        .take(4)
                        .map(
                          (r) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: CouleursApp.surfaceSubtle,
                              borderRadius:
                                  BorderRadius.circular(EspacementsApp.rFull),
                            ),
                            child: Text(
                              r.titre,
                              style: TypographieApp.labelSm(
                                CouleursApp.bleuNuit,
                              ).copyWith(fontSize: 9),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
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
                    ? 'Format universel vCard. Compatible avec les téléphones et applications de scan.'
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

  Future<Uint8List?> _capturerCarte() async {
    return _captureController.capture(pixelRatio: 3);
  }

  Future<void> _partager(BuildContext context, String contenu) async {
    final bytes = await _capturerCarte();
    if (bytes == null) return;
    await SharePlus.instance.share(
      ShareParams(
        text: 'Carte professionnelle RESEAUTAGE',
        files: [
          XFile.fromData(
            bytes,
            name: 'reseautage-carte.png',
            mimeType: 'image/png',
          ),
        ],
      ),
    );
  }

  Future<void> _telecharger(BuildContext context) async {
    final bytes = await _capturerCarte();
    if (bytes == null) return;
    try {
      await Gal.putImageBytes(
        bytes,
        name: 'reseautage-carte',
        album: 'RESEAUTAGE',
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Carte professionnelle enregistrée dans la galerie'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Impossible d’enregistrer l’image : $e'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  String _initiales(String nom) {
    final parties = nom.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parties.isEmpty) return '?';
    if (parties.length == 1) return parties[0][0].toUpperCase();
    return (parties[0][0] + parties[1][0]).toUpperCase();
  }
}