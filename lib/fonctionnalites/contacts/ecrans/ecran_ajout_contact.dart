import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../donnees/base_donnees.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../rencontres/controleurs/controleur_rencontres.dart';
import '../controleurs/controleur_contacts.dart';

class EcranAjoutContact extends ConsumerStatefulWidget {
  const EcranAjoutContact({super.key});

  @override
  ConsumerState<EcranAjoutContact> createState() => _EcranAjoutContactState();
}

class _EcranAjoutContactState extends ConsumerState<EcranAjoutContact> {
  final _nomCtrl = TextEditingController();
  final _prenomCtrl = TextEditingController();
  final _fonctionCtrl = TextEditingController();
  final _orgaCtrl = TextEditingController();
  final _domaineCtrl = TextEditingController();
  final _telCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _whatsappCtrl = TextEditingController();
  final _telegramCtrl = TextEditingController();
  final _linkedinCtrl = TextEditingController();
  final _githubCtrl = TextEditingController();
  final _siteCtrl = TextEditingController();
  final _competencesCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _lieuCtrl = TextEditingController();

  bool _favori = false;
  Contact? _doublon;
  bool _chargement = false;

  @override
  void dispose() {
    _nomCtrl.dispose();
    _prenomCtrl.dispose();
    _fonctionCtrl.dispose();
    _orgaCtrl.dispose();
    _domaineCtrl.dispose();
    _telCtrl.dispose();
    _emailCtrl.dispose();
    _whatsappCtrl.dispose();
    _telegramCtrl.dispose();
    _linkedinCtrl.dispose();
    _githubCtrl.dispose();
    _siteCtrl.dispose();
    _competencesCtrl.dispose();
    _notesCtrl.dispose();
    _lieuCtrl.dispose();
    super.dispose();
  }

  Future<void> _chercherDoublon() async {
    final email = _emailCtrl.text.trim();
    final tel = _telCtrl.text.trim();
    if (email.isEmpty && tel.isEmpty) {
      if (_doublon != null) setState(() => _doublon = null);
      return;
    }
    final depot = ref.read(depotContactProvider);
    final doublons = await depot.chercherDoublons(email: email, telephone: tel);
    if (mounted) {
      setState(() => _doublon = doublons.isNotEmpty ? doublons.first : null);
    }
  }

  Future<void> _enregistrer() async {
    if (_prenomCtrl.text.trim().isEmpty && _nomCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Le nom est obligatoire')),
      );
      return;
    }

    setState(() => _chargement = true);

    final nomComplet =
        '${_prenomCtrl.text.trim()} ${_nomCtrl.text.trim()}'.trim();
    final depot = ref.read(depotContactProvider);

    // 1. Créer le contact
    final contactId = await depot.ajouterContact(ContactsCompanion.insert(
      nomComplet: nomComplet,
      profession: drift.Value(_fonctionCtrl.text.trim()),
      organisation: drift.Value(_orgaCtrl.text.trim()),
      domaine: drift.Value(_domaineCtrl.text.trim()),
      email: drift.Value(_emailCtrl.text.trim()),
      telephone: drift.Value(_telCtrl.text.trim()),
      whatsapp: drift.Value(_whatsappCtrl.text.trim()),
      telegram: drift.Value(_telegramCtrl.text.trim()),
      linkedin: drift.Value(_linkedinCtrl.text.trim()),
      github: drift.Value(_githubCtrl.text.trim()),
      siteWeb: drift.Value(_siteCtrl.text.trim()),
      competences: drift.Value(_competencesCtrl.text.trim()),
      notes: drift.Value(_notesCtrl.text.trim()),
      favori: drift.Value(_favori),
      origine: const drift.Value('manuel'),
    ));

    // 2. Si un lieu de rencontre a été renseigné, créer une rencontre liée
    final lieu = _lieuCtrl.text.trim();
    if (lieu.isNotEmpty) {
      final depotRencontre = ref.read(depotRencontreProvider);
      await depotRencontre.ajouterRencontre(RencontresCompanion.insert(
        contactId: contactId,
        dateHeure: DateTime.now(),
        lieu: drift.Value(lieu),
        contexte: drift.Value('Première rencontre'),
      ));
    }

    if (mounted) context.go(RouteurApp.reseau);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CouleursApp.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(RouteurApp.reseau),
        ),
        title: const Text('Ajouter un contact'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: GestureDetector(
                onTap: () => context.go(RouteurApp.scanner),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: CouleursApp.accent,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                        color: CouleursApp.bleuNuit, width: 1),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.qr_code_scanner,
                          size: 14, color: CouleursApp.onAccent),
                      const SizedBox(width: 4),
                      Text('Scanner',
                          style: TypographieApp.labelSm(CouleursApp.onAccent)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(EspacementsApp.pageMargin),
        child: Column(
          children: [
            if (_doublon != null) _bandeauDoublon(),
            _section('1. Identité', [
              Row(children: [
                Expanded(child: _champ('Prénom', 'Ex. Moussa', _prenomCtrl)),
                const SizedBox(width: 12),
                Expanded(child: _champ('Nom', 'Ex. Sow', _nomCtrl)),
              ]),
              const SizedBox(height: 12),
              // Toggle Favori
              InkWell(
                onTap: () => setState(() => _favori = !_favori),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: _favori
                        ? CouleursApp.coralSoft
                        : CouleursApp.surfaceSubtle,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _favori
                          ? CouleursApp.corail
                          : CouleursApp.outline,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _favori ? Icons.star : Icons.star_border,
                        size: 20,
                        color: _favori
                            ? CouleursApp.corail
                            : CouleursApp.grisBleute,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _favori
                            ? 'Contact favori'
                            : 'Marquer comme favori',
                        style: TypographieApp.labelMd(
                          _favori
                              ? CouleursApp.corail
                              : CouleursApp.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ]),
            _section('2. Profession', [
              _champ('Fonction', 'Ex. Architecte Logiciel', _fonctionCtrl),
              const SizedBox(height: 12),
              _champ('Organisation', 'Ex. Dakar Innovation Hub', _orgaCtrl),
              const SizedBox(height: 12),
              _champ('Domaine / secteur', 'Ex. Tech & Dev, Data, Design...',
                  _domaineCtrl),
              const SizedBox(height: 8),
              Text(
                '💡 Ce domaine s\'affichera en badge sur la fiche contact.',
                style: TypographieApp.labelSm(CouleursApp.grisBleute)
                    .copyWith(fontSize: 10),
              ),
            ]),
            _section('3. Coordonnées', [
              _champ('Téléphone', '+221 77 000 00 00', _telCtrl,
                  onChanged: (_) => _chercherDoublon(),
                  type: TextInputType.phone),
              const SizedBox(height: 12),
              _champ('Email', 'contact@organisation.sn', _emailCtrl,
                  onChanged: (_) => _chercherDoublon(),
                  type: TextInputType.emailAddress),
              const SizedBox(height: 12),
              _champ('WhatsApp', '+221 77 000 00 00', _whatsappCtrl,
                  type: TextInputType.phone),
              const SizedBox(height: 12),
              _champ('Telegram', 'username (sans @)', _telegramCtrl),
            ]),
            _section('4. Liens professionnels', [
              _champ('LinkedIn', 'linkedin.com/in/...', _linkedinCtrl,
                  type: TextInputType.url),
              const SizedBox(height: 12),
              _champ('GitHub', 'github.com/username', _githubCtrl,
                  type: TextInputType.url),
              const SizedBox(height: 12),
              _champ('Site web / Portfolio', 'monsite.com', _siteCtrl,
                  type: TextInputType.url),
            ]),
            _section('5. Compétences & notes', [
              _champ('Compétences (séparées par virgules)',
                  'Flutter, Python, SQL...', _competencesCtrl),
              const SizedBox(height: 12),
              _champ('Notes personnelles', 'Points à retenir...', _notesCtrl,
                  maxLines: 3),
            ]),
            _section('6. Première rencontre (optionnel)', [
              _champ('Lieu / Événement', 'SIPEN 2026 — Dakar', _lieuCtrl),
              const SizedBox(height: 8),
              Text(
                '💡 Si renseigné, une rencontre sera automatiquement créée à la date d\'aujourd\'hui.',
                style: TypographieApp.labelSm(CouleursApp.grisBleute)
                    .copyWith(fontSize: 10),
              ),
            ]),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _chargement ? null : _enregistrer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: CouleursApp.accent,
                  foregroundColor: CouleursApp.onAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(
                        color: CouleursApp.bleuNuit, width: 1.5),
                  ),
                ),
                child: _chargement
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: CouleursApp.bleuNuit),
                      )
                    : Text('Enregistrer le contact',
                        style: TypographieApp.labelLg(CouleursApp.onAccent)
                            .copyWith(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _bandeauDoublon() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: CouleursApp.coralSoft,
        borderRadius: BorderRadius.circular(EspacementsApp.rSm),
        border: Border.all(color: CouleursApp.corail),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded,
              color: CouleursApp.corail, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Une fiche « ${_doublon!.nomComplet} » existe déjà.',
              style: TypographieApp.labelSm(CouleursApp.onCoralSoft)
                  .copyWith(fontSize: 11),
            ),
          ),
          TextButton(
            onPressed: () =>
                context.go('${RouteurApp.detailContact}/${_doublon!.id}'),
            child: Text('Voir',
                style: TypographieApp.labelSm(CouleursApp.corail)
                    .copyWith(decoration: TextDecoration.underline)),
          ),
        ],
      ),
    );
  }

  Widget _section(String titre, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceCard,
        borderRadius: BorderRadius.circular(EspacementsApp.rMd),
        border: Border.all(color: CouleursApp.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titre,
              style: TypographieApp.titleMd(CouleursApp.bleuNuit)
                  .copyWith(fontSize: 14)),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _champ(
    String label,
    String hint,
    TextEditingController controller, {
    ValueChanged<String>? onChanged,
    int maxLines = 1,
    TextInputType? type,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(fontSize: 10)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          onChanged: onChanged,
          maxLines: maxLines,
          keyboardType: type,
          style: TypographieApp.bodyMd(CouleursApp.bleuNuit),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: CouleursApp.outline)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: CouleursApp.outline)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: CouleursApp.bleuNuit)),
          ),
        ),
      ],
    );
  }
}