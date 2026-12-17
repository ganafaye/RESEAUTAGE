import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../donnees/base_donnees.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../contacts/controleurs/controleur_contacts.dart';
import '../../agenda/controleurs/controleur_agenda.dart';
import '../controleurs/controleur_rencontres.dart';

class EcranNouvelleRencontre extends ConsumerStatefulWidget {
  const EcranNouvelleRencontre({super.key});

  @override
  ConsumerState<EcranNouvelleRencontre> createState() =>
      _EcranNouvelleRencontreState();
}

class _EcranNouvelleRencontreState
    extends ConsumerState<EcranNouvelleRencontre> {
  Contact? _contactSelectionne;
  Evenement? _evenementSelectionne;
  DateTime _date = DateTime.now();
  final _lieuCtrl = TextEditingController();
  final _sujetsCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _actionCtrl = TextEditingController();
  bool _chargement = false;

  @override
  void initState() {
    super.initState();
    // ✨ Pré-sélectionner le contact si on vient de la fiche contact
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final preSelectionne = ref.read(contactPreSelectionneProvider);
      if (preSelectionne != null) {
        setState(() => _contactSelectionne = preSelectionne);
        // Reset pour ne pas polluer les prochaines ouvertures
        ref.read(contactPreSelectionneProvider.notifier).state = null;
      }
      final evenementPreSelectionne =
          ref.read(evenementPreSelectionneProvider);
      if (evenementPreSelectionne != null) {
        setState(() {
          _evenementSelectionne = evenementPreSelectionne;
          _date = evenementPreSelectionne.dateDebut;
          _lieuCtrl.text = evenementPreSelectionne.lieu;
        });
        ref.read(evenementPreSelectionneProvider.notifier).state = null;
      }
    });
  }

  @override
  void dispose() {
    _lieuCtrl.dispose();
    _sujetsCtrl.dispose();
    _notesCtrl.dispose();
    _actionCtrl.dispose();
    super.dispose();
  }

  Future<void> _choisirDateHeure() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: CouleursApp.bleuNuit),
        ),
        child: child!,
      ),
    );
    if (date == null) return;

    final heure = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_date),
    );
    if (heure == null) return;

    setState(() {
      _date = DateTime(
        date.year,
        date.month,
        date.day,
        heure.hour,
        heure.minute,
      );
    });
  }

  Future<void> _enregistrer() async {
    if (_contactSelectionne == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sélectionnez un contact')),
      );
      return;
    }
    setState(() => _chargement = true);

    final depot = ref.read(depotRencontreProvider);
    await depot.ajouterRencontre(RencontresCompanion.insert(
      contactId: _contactSelectionne!.id,
      dateHeure: _date,
      evenementId: drift.Value(_evenementSelectionne?.id),
      lieu: drift.Value(_lieuCtrl.text.trim()),
      sujets: drift.Value(_sujetsCtrl.text.trim()),
      notes: drift.Value(_notesCtrl.text.trim()),
      prochaineAction: drift.Value(_actionCtrl.text.trim()),
    ));

    if (mounted) context.go(RouteurApp.rencontres);
  }

  @override
  Widget build(BuildContext context) {
    final contactsAsync = ref.watch(listeContactsProvider);
    final evenementsAsync = ref.watch(listeEvenementsProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(RouteurApp.rencontres),
        ),
        title: const Text('Nouvelle rencontre'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(EspacementsApp.pageMargin),
        child: Column(
          children: [
            _section('1. Contact rencontré', [
              contactsAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('Erreur : $e'),
                data: (contacts) {
                  if (contacts.isEmpty) {
                    return Text(
                      'Aucun contact disponible. Créez d\'abord un contact.',
                      style: TypographieApp.bodySm(CouleursApp.muted),
                    );
                  }
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: CouleursApp.surfaceCard,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: CouleursApp.outline),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<Contact>(
                        value: _contactSelectionne,
                        isExpanded: true,
                        hint: Text('Sélectionner un contact',
                            style: TypographieApp.bodyMd(CouleursApp.grisBleute)),
                        items: contacts.map((c) {
                          return DropdownMenuItem(
                            value: c,
                            child: Text(c.nomComplet,
                                style: TypographieApp.bodyMd(CouleursApp.bleuNuit)),
                          );
                        }).toList(),
                        onChanged: (c) => setState(() => _contactSelectionne = c),
                      ),
                    ),
                  );
                },
              ),
            ]),
            _section('2. Quand et où', [
              GestureDetector(
                onTap: _choisirDateHeure,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CouleursApp.surfaceSubtle,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: CouleursApp.outline),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined,
                          size: 18, color: CouleursApp.bleuNuit),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          DateFormat('EEEE dd MMMM yyyy · HH:mm', 'fr_FR')
                              .format(_date),
                          style: TypographieApp.bodyMd(CouleursApp.bleuNuit),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.edit, size: 14, color: CouleursApp.muted),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              evenementsAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('Erreur : $e'),
                data: (evenements) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: CouleursApp.surfaceCard,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: CouleursApp.outline),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<Evenement?>(
                      value: _evenementSelectionne,
                      isExpanded: true,
                      hint: Text(
                        'Aucun événement',
                        style: TypographieApp.bodyMd(CouleursApp.grisBleute),
                      ),
                      items: [
                        const DropdownMenuItem<Evenement?>(
                          value: null,
                          child: Text('Aucun événement — saisie manuelle'),
                        ),
                        ...evenements.map(
                          (e) => DropdownMenuItem<Evenement?>(
                            value: e,
                            child: Text(
                              '${e.titre}${e.lieu.isNotEmpty ? ' · ${e.lieu}' : ''}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                      onChanged: (e) {
                        setState(() {
                          _evenementSelectionne = e;
                          if (e != null) {
                            _date = e.dateDebut;
                            _lieuCtrl.text = e.lieu;
                          }
                        });
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _champ(
                _evenementSelectionne == null
                    ? 'Lieu de la rencontre'
                    : 'Lieu lié à l’événement',
                'Forum UADB, SIPEN 2026...',
                _lieuCtrl,
              ),
            ]),
            _section('3. Sujets & notes', [
              _champ('Sujets abordés', 'Flutter & IA, architecture logicielle...',
                  _sujetsCtrl),
              const SizedBox(height: 12),
              _champ('Notes personnelles', 'Points à retenir...', _notesCtrl,
                  maxLines: 3),
              const SizedBox(height: 12),
              _champ('Prochaine action', 'Envoyer portfolio, relancer...',
                  _actionCtrl),
            ]),
            const SizedBox(height: 32),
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
                    side: const BorderSide(color: CouleursApp.bleuNuit, width: 1.5),
                  ),
                ),
                child: _chargement
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: CouleursApp.bleuNuit),
                      )
                    : Text('Enregistrer la rencontre',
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
      {int maxLines = 1}) {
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