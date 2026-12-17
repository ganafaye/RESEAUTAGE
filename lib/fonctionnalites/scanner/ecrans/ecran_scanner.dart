import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../donnees/base_donnees.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../contacts/controleurs/controleur_contacts.dart';
import '../controleurs/controleur_scanner.dart';

class EcranScanner extends ConsumerStatefulWidget {
  const EcranScanner({super.key});

  @override
  ConsumerState<EcranScanner> createState() => _EcranScannerState();
}

class _EcranScannerState extends ConsumerState<EcranScanner> {
  int _onglet = 0; // 0 = QR Code, 1 = Carte de visite
  bool _cameraActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context),
            _onglets(),
            Expanded(
              child: _onglet == 0 ? _vueQr(context) : _vueCarteVisite(),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        EspacementsApp.pageMargin,
        16,
        EspacementsApp.pageMargin,
        8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SIMULATION CAMÉRA',
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(letterSpacing: 1.8, fontSize: 10),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text('Scanner',
                  style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
              const Spacer(),
              GestureDetector(
                onTap: () => context.go(RouteurApp.profilQr),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: CouleursApp.surfaceCard,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    border: Border.all(color: CouleursApp.bleuNuit, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.qr_code_2,
                          size: 16, color: CouleursApp.bleuNuit),
                      const SizedBox(width: 6),
                      Text('Mon QR',
                          style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                              .copyWith(fontSize: 11)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ONGLETS
  // ───────────────────────────────────────────────
  Widget _onglets() {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceSubtle,
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
        ),
        child: Row(
          children: [
            Expanded(child: _btnOnglet('QR Code', Icons.qr_code_scanner, 0)),
            Expanded(child: _btnOnglet('Carte de visite', Icons.badge_outlined, 1)),
          ],
        ),
      ),
    );
  }

  Widget _btnOnglet(String libelle, IconData icone, int index) {
    final actif = _onglet == index;
    return GestureDetector(
      onTap: () => setState(() {
        _onglet = index;
        _cameraActive = false;
      }),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: actif ? CouleursApp.bleuNuit : Colors.transparent,
          borderRadius: BorderRadius.circular(EspacementsApp.rXs),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone,
                size: 14,
                color: actif ? CouleursApp.ivoire : CouleursApp.muted),
            const SizedBox(width: 6),
            Text(
              libelle,
              style: TypographieApp.labelSm(
                actif ? CouleursApp.ivoire : CouleursApp.muted,
              ).copyWith(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // VUE QR CODE
  // ───────────────────────────────────────────────
  Widget _vueQr(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: EspacementsApp.navClearance),
      child: Column(
        children: [
          const SizedBox(height: 16),
          // Zone caméra
          Container(
            margin: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
            height: 360,
            decoration: BoxDecoration(
              color: CouleursApp.bleuNuit,
              borderRadius: BorderRadius.circular(EspacementsApp.rLg),
              border: Border.all(color: CouleursApp.vertElectrique, width: 2),
            ),
            child: Stack(
              children: [
                // Caméra réelle si activée
                if (_cameraActive)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(EspacementsApp.rLg),
                    child: MobileScanner(
                      onDetect: (capture) => _onQrDetecte(capture),
                    ),
                  )
                else
                  const Center(
                    child: Icon(
                      Icons.qr_code_scanner,
                      size: 120,
                      color: CouleursApp.vertElectrique,
                    ),
                  ),
                // Coins du cadre
                const _CoinsCadre(),
                // Ligne de scan (décorative)
                if (!_cameraActive)
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 60),
                      height: 2,
                      color: CouleursApp.vertElectrique,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
            child: Text(
              'Placez un QR code RESEAUTAGE dans le cadre pour importer localement sans Internet.',
              textAlign: TextAlign.center,
              style: TypographieApp.bodyMd(CouleursApp.muted),
            ),
          ),
          const SizedBox(height: 20),
          // Bouton Simuler
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
            child: SizedBox(
              height: 52,
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _simulerScan(context),
                icon: const Icon(Icons.qr_code_scanner, size: 20),
                label: const Text('Simuler la détection d\'un QR Code'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CouleursApp.vertElectrique,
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
          const SizedBox(height: 12),
          // Bouton caméra réelle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
            child: SizedBox(
              height: 52,
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  setState(() => _cameraActive = !_cameraActive);
                },
                icon: Icon(_cameraActive ? Icons.stop_circle_outlined : Icons.camera_alt_outlined, size: 20),
                label: Text(_cameraActive ? 'Arrêter la caméra' : 'Activer la caméra'),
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

  // ───────────────────────────────────────────────
  // VUE CARTE DE VISITE
  // ───────────────────────────────────────────────
  Widget _vueCarteVisite() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(EspacementsApp.pageMargin),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: CouleursApp.accentSoft,
                borderRadius: BorderRadius.circular(EspacementsApp.rLg),
                border: Border.all(color: CouleursApp.vertElectrique, width: 2),
              ),
              child: const Icon(Icons.badge_outlined,
                  size: 48, color: CouleursApp.bleuNuit),
            ),
            const SizedBox(height: 20),
            Text('Numérisation de carte de visite',
                style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
                textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              'Photographiez une carte de visite pour extraire automatiquement ses informations (OCR). Cette fonctionnalité sera disponible prochainement.',
              textAlign: TextAlign.center,
              style: TypographieApp.bodyMd(CouleursApp.muted),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 48,
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('OCR en cours d\'intégration (Module futur)'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                icon: const Icon(Icons.camera_alt_outlined, size: 18),
                label: const Text('Prendre une photo'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: CouleursApp.bleuNuit,
                  side: const BorderSide(color: CouleursApp.bleuNuit),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // LOGIQUE DE SCAN
  // ───────────────────────────────────────────────
  void _onQrDetecte(BarcodeCapture capture) {
    final code = capture.barcodes.firstOrNull;
    if (code?.rawValue == null) return;
    final resultat = parserQr(code!.rawValue!);
    if (resultat == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ce QR code ne vient pas de RESEAUTAGE'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() => _cameraActive = false);
    _afficherValidation(resultat);
  }

  void _simulerScan(BuildContext context) {
    // Données fictives pour la démo
    const simulation = '''{"app":"RESEAUTAGE","v":2,"mode":"local","n":"Moussa Sow","t":"Architecte Logiciel","o":"Dakar Innovation Hub","l":"Dakar, Sénégal","b":"Conception de plateformes numériques utiles.","e":"moussa.sow@dih.sn","p":"+221 77 123 45 67","links":{"linkedin":"https://linkedin.com/in/moussa-sow","github":"https://github.com/moussa-sow","portfolio":"https://moussa.dev"}}''';
    final resultat = parserQr(simulation);
    if (resultat != null) {
      _afficherValidation(resultat);
    }
  }

  void _afficherValidation(ResultatScan resultat) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _feuilleValidation(resultat),
    );
  }

  // ───────────────────────────────────────────────
  // FEUILLE DE VALIDATION
  // ───────────────────────────────────────────────
  Widget _feuilleValidation(ResultatScan resultat) {
    return Container(
      padding: const EdgeInsets.only(
        left: EspacementsApp.pageMargin,
        right: EspacementsApp.pageMargin,
        top: 12,
        bottom: 24,
      ),
      decoration: const BoxDecoration(
        color: CouleursApp.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: CouleursApp.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Profil détecté',
                style: TypographieApp.headlineMd(CouleursApp.bleuNuit)),
            const SizedBox(height: 4),
            Text('Vérifiez et validez les informations avant de créer le contact.',
                style: TypographieApp.bodySm(CouleursApp.muted)),
            const SizedBox(height: 20),
            _ligneInfo('Nom', resultat.nomComplet),
            if (resultat.titre.isNotEmpty) _ligneInfo('Titre', resultat.titre),
            if (resultat.organisation.isNotEmpty) _ligneInfo('Organisation', resultat.organisation),
            if (resultat.localisation.isNotEmpty) _ligneInfo('Localisation', resultat.localisation),
            if (resultat.email.isNotEmpty) _ligneInfo('Email', resultat.email),
            if (resultat.telephone.isNotEmpty) _ligneInfo('Téléphone', resultat.telephone),
            if (resultat.bio.isNotEmpty) _ligneInfo('Bio', resultat.bio),
            if (resultat.linkedin.isNotEmpty ||
                resultat.github.isNotEmpty ||
                resultat.portfolio.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (resultat.linkedin.isNotEmpty)
                    _boutonLienScanner(
                      'LinkedIn',
                      Icons.business_center_outlined,
                      resultat.linkedin,
                    ),
                  if (resultat.github.isNotEmpty)
                    _boutonLienScanner(
                      'GitHub',
                      Icons.code,
                      resultat.github,
                    ),
                  if (resultat.portfolio.isNotEmpty)
                    _boutonLienScanner(
                      'Portfolio',
                      Icons.public,
                      resultat.portfolio,
                    ),
                ],
              ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: () async {
                  await _importerContact(resultat);
                  if (mounted) Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: CouleursApp.accent,
                  foregroundColor: CouleursApp.onAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                    side: const BorderSide(color: CouleursApp.bleuNuit, width: 1.5),
                  ),
                ),
                child: Text('Importer comme contact',
                    style: TypographieApp.labelLg(CouleursApp.onAccent)
                        .copyWith(fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Annuler',
                  style: TypographieApp.labelMd(CouleursApp.muted)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _boutonLienScanner(
    String label,
    IconData icone,
    String url,
  ) {
    return OutlinedButton.icon(
      onPressed: () async {
        final uri = Uri.tryParse(url);
        if (uri != null && await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      icon: Icon(icone, size: 16),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: CouleursApp.bleuNuit,
        side: const BorderSide(color: CouleursApp.outline),
        visualDensity: VisualDensity.compact,
      ),
    );
  }

  Widget _ligneInfo(String label, String valeur) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(label,
                style: TypographieApp.labelSm(CouleursApp.muted)
                    .copyWith(fontSize: 11)),
          ),
          Expanded(
            child: Text(valeur,
                style: TypographieApp.bodyMd(CouleursApp.bleuNuit)),
          ),
        ],
      ),
    );
  }

  Future<void> _importerContact(ResultatScan resultat) async {
    final depot = ref.read(depotContactProvider);

    // Vérifier doublon
    final doublons = await depot.chercherDoublons(
      email: resultat.email,
      telephone: resultat.telephone,
    );
    if (doublons.isNotEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Contact déjà présent : ${doublons.first.nomComplet}'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
      return;
    }

    // Créer le contact
    final id = await depot.ajouterContact(ContactsCompanion.insert(
      nomComplet: resultat.nomComplet,
      profession: drift.Value(resultat.titre),
      organisation: drift.Value(resultat.organisation),
      domaine: drift.Value(resultat.localisation),
      email: drift.Value(resultat.email),
      telephone: drift.Value(resultat.telephone),
      linkedin: drift.Value(resultat.linkedin),
      github: drift.Value(resultat.github),
      siteWeb: drift.Value(resultat.portfolio),
      notes: drift.Value(resultat.bio),
      origine: const drift.Value('qr'),
    ));

    if (mounted) {
      // Naviguer vers le détail
      context.go('${RouteurApp.detailContact}/$id');
    }
  }
}

// ───────────────────────────────────────────────
// COINS DU CADRE DE SCAN
// ───────────────────────────────────────────────
class _CoinsCadre extends StatelessWidget {
  const _CoinsCadre();

  @override
  Widget build(BuildContext context) {
    const taille = 40.0;
    const epaisseur = 3.0;
    const couleur = CouleursApp.vertElectrique;

    return Stack(
      children: [
        // Coins haut-gauche
        Positioned(
          top: 40, left: 40,
          child: Container(width: taille, height: taille,
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: couleur, width: epaisseur),
                left: BorderSide(color: couleur, width: epaisseur),
              ),
            ),
          ),
        ),
        // Coins haut-droit
        Positioned(
          top: 40, right: 40,
          child: Container(width: taille, height: taille,
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: couleur, width: epaisseur),
                right: BorderSide(color: couleur, width: epaisseur),
              ),
            ),
          ),
        ),
        // Coins bas-gauche
        Positioned(
          bottom: 40, left: 40,
          child: Container(width: taille, height: taille,
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: couleur, width: epaisseur),
                left: BorderSide(color: couleur, width: epaisseur),
              ),
            ),
          ),
        ),
        // Coins bas-droit
        Positioned(
          bottom: 40, right: 40,
          child: Container(width: taille, height: taille,
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: couleur, width: epaisseur),
                right: BorderSide(color: couleur, width: epaisseur),
              ),
            ),
          ),
        ),
      ],
    );
  }
}