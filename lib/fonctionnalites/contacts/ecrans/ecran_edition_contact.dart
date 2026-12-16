import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../donnees/base_donnees.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../controleurs/controleur_contacts.dart';

class EcranEditionContact extends ConsumerStatefulWidget {
  final int contactId;
  const EcranEditionContact({super.key, required this.contactId});

  @override
  ConsumerState<EcranEditionContact> createState() =>
      _EcranEditionContactState();
}

class _EcranEditionContactState extends ConsumerState<EcranEditionContact> {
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

  bool _favori = false;
  bool _chargement = false;
  bool _initialise = false;
  Contact? _contactOriginal;

  @override
  void initState() {
    super.initState();
    _chargerContact();
  }

  Future<void> _chargerContact() async {
    final contact =
        await ref.read(depotContactProvider).obtenirContact(widget.contactId);
    if (!mounted) return;
    if (contact == null) {
      context.go(RouteurApp.reseau);
      return;
    }

    // Split nom complet en prénom / nom
    final parties = contact.nomComplet.trim().split(RegExp(r'\s+'));
    final prenom = parties.length > 1 ? parties.first : '';
    final nom = parties.length > 1
        ? parties.sublist(1).join(' ')
        : parties.first;

    setState(() {
      _contactOriginal = contact;
      _prenomCtrl.text = prenom;
      _nomCtrl.text = nom;
      _fonctionCtrl.text = contact.profession;
      _orgaCtrl.text = contact.organisation;
      _domaineCtrl.text = contact.domaine;
      _telCtrl.text = contact.telephone;
      _emailCtrl.text = contact.email;
      _whatsappCtrl.text = contact.whatsapp;
      _telegramCtrl.text = contact.telegram;
      _linkedinCtrl.text = contact.linkedin;
      _githubCtrl.text = contact.github;
      _siteCtrl.text = contact.siteWeb;
      _competencesCtrl.text = contact.competences;
      _notesCtrl.text = contact.notes;
      _favori = contact.favori;
      _initialise = true;
    });
  }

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
    super.dispose();
  }

  Future<void> _enregistrer() async {
    if (_contactOriginal == null) return;
    if (_prenomCtrl.text.trim().isEmpty && _nomCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Le nom est obligatoire')),
      );
      return;
    }

    setState(() => _chargement = true);

    final nomComplet =
        '${_prenomCtrl.text.trim()} ${_nomCtrl.text.trim()}'.trim();

    final misAJour = _contactOriginal!.copyWith(
      nomComplet: nomComplet,
      profession: _fonctionCtrl.text.trim(),
      organisation: _orgaCtrl.text.trim(),
      domaine: _domaineCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      telephone: _telCtrl.text.trim(),
      whatsapp: _whatsappCtrl.text.trim(),
      telegram: _telegramCtrl.text.trim(),
      linkedin: _linkedinCtrl.text.trim(),
      github: _githubCtrl.text.trim(),
      siteWeb: _siteCtrl.text.trim(),
      competences: _competencesCtrl.text.trim(),
      notes: _notesCtrl.text.trim(),
      favori: _favori,
    );

    await ref.read(depotContactProvider).mettreAJourContact(misAJour);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Contact mis à jour'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: CouleursApp.bleuNuit,
        ),
      );
      context.go('${RouteurApp.detailContact}/${_contactOriginal!.id}');
    }
  }

  Future<void> _supprimer() async {
    if (_contactOriginal == null) return;
    final confirme = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Supprimer ce contact ?'),
        content: Text(
            '"${_contactOriginal!.nomComplet}" sera définitivement supprimé ainsi que ses rencontres et suivis.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Supprimer',
                style: TextStyle(color: CouleursApp.corail)),
          ),
        ],
      ),
    );

    if (confirme == true) {
      await ref
          .read(depotContactProvider)
          .supprimerContactAvecDonnees(_contactOriginal!.id);
      if (mounted) context.go(RouteurApp.reseau);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialise) {
      return const Scaffold(
        backgroundColor: CouleursApp.surface,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context
              .go('${RouteurApp.detailContact}/${widget.contactId}'),
        ),
        title: const Text('Modifier le contact'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: GestureDetector(
                onTap: _supprimer,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: CouleursApp.coralSoft,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    border: Border.all(color: CouleursApp.corail, width: 1),
                  ),
                  child: const Icon(Icons.delete_outline,
                      size: 18, color: CouleursApp.corail),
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
            _section('1. Identité', [
              Row(children: [
                Expanded(child: _champ('Prénom', 'Ex. Moussa', _prenomCtrl)),
                const SizedBox(width: 12),
                Expanded(child: _champ('Nom', 'Ex. Sow', _nomCtrl)),
              ]),
              const SizedBox(height: 12),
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
                        _favori ? 'Contact favori' : 'Marquer comme favori',
                        style: TypographieApp.labelMd(
                          _favori ? CouleursApp.corail : CouleursApp.muted,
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
            ]),
            _section('3. Coordonnées', [
              _champ('Téléphone', '+221 77 000 00 00', _telCtrl,
                  type: TextInputType.phone),
              const SizedBox(height: 12),
              _champ('Email', 'contact@organisation.sn', _emailCtrl,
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
                    : Text('Enregistrer les modifications',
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

  Widget _champ(String label, String hint, TextEditingController controller,
      {int maxLines = 1, TextInputType? type}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(fontSize: 10)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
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