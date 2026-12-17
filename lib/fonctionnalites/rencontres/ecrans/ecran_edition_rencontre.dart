import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' as drift;

import '../../../donnees/base_donnees.dart';
import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../contacts/controleurs/controleur_contacts.dart';
import '../../agenda/controleurs/controleur_agenda.dart';
import '../controleurs/controleur_rencontres.dart';

class EcranEditionRencontre extends ConsumerStatefulWidget {
  final int rencontreId;
  const EcranEditionRencontre({super.key, required this.rencontreId});

  @override
  ConsumerState<EcranEditionRencontre> createState() =>
      _EcranEditionRencontreState();
}

class _EcranEditionRencontreState
    extends ConsumerState<EcranEditionRencontre> {
  Rencontre? _rencontreOriginal;
  Contact? _contactAssocie;
  Evenement? _evenementSelectionne;

  final _lieuCtrl = TextEditingController();
  final _sujetsCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _actionCtrl = TextEditingController();

  DateTime _date = DateTime.now();
  bool _chargement = false;
  bool _initialise = false;

  @override
  void initState() {
    super.initState();
    _chargerDonnees();
  }

  Future<void> _chargerDonnees() async {
    if (widget.rencontreId <= 0) {
      if (mounted) context.go(RouteurApp.rencontres);
      return;
    }

    final rencontre = await ref
        .read(depotRencontreProvider)
        .obtenirRencontre(widget.rencontreId);
    if (rencontre == null) {
      if (mounted) context.go(RouteurApp.rencontres);
      return;
    }

    final contact = await ref
        .read(depotContactProvider)
        .obtenirContact(rencontre.contactId);
    Evenement? evenement;
    if (rencontre.evenementId != null) {
      evenement = await ref
          .read(depotEvenementProvider)
          .obtenirEvenement(rencontre.evenementId!);
    }

    if (!mounted) return;
    setState(() {
      _rencontreOriginal = rencontre;
      _contactAssocie = contact;
      _evenementSelectionne = evenement;
      _date = rencontre.dateHeure;
      _lieuCtrl.text = rencontre.lieu;
      _sujetsCtrl.text = rencontre.sujets;
      _notesCtrl.text = rencontre.notes;
      _actionCtrl.text = rencontre.prochaineAction;
      _initialise = true;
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
    if (!mounted) return;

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
    if (_rencontreOriginal == null) return;

    setState(() => _chargement = true);

    final misAJour = _rencontreOriginal!.copyWith(
      dateHeure: _date,
      evenementId: _evenementSelectionne == null
          ? const drift.Value<int?>(null)
          : drift.Value<int?>(_evenementSelectionne!.id),
      lieu: _lieuCtrl.text.trim(),
      sujets: _sujetsCtrl.text.trim(),
      notes: _notesCtrl.text.trim(),
      prochaineAction: _actionCtrl.text.trim(),
    );

    await ref.read(depotRencontreProvider).mettreAJourRencontre(misAJour);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Rencontre mise à jour'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: CouleursApp.bleuNuit,
        ),
      );
      context.go(RouteurApp.rencontres);
    }
  }

  Future<void> _supprimer() async {
    if (_rencontreOriginal == null || _contactAssocie == null) return;
    final confirme = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Supprimer cette rencontre ?'),
        content: Text(
          'La rencontre avec ${_contactAssocie!.nomComplet} du ${DateFormat('dd MMM yyyy', 'fr_FR').format(_rencontreOriginal!.dateHeure)} sera définitivement supprimée.',
        ),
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
          .read(depotRencontreProvider)
          .supprimerRencontre(_rencontreOriginal!.id);
      if (mounted) context.go(RouteurApp.rencontres);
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
          onPressed: () => context.go(RouteurApp.rencontres),
        ),
        title: const Text('Modifier la rencontre'),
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
            _section('1. Contact concerné', [
              if (_contactAssocie != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CouleursApp.surfaceSubtle,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: CouleursApp.outline),
                  ),
                  child: Row(
                    children: [
                      AvatarCercle(
                        nom: _contactAssocie!.nomComplet,
                        taille: 40,
                        avecBordure: false,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_contactAssocie!.nomComplet,
                                style: TypographieApp.titleMd(
                                    CouleursApp.bleuNuit)),
                            Text(
                              '${_contactAssocie!.profession} · ${_contactAssocie!.organisation}',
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
                )
              else
                Text('Contact introuvable',
                    style: TypographieApp.bodySm(CouleursApp.corail)),
              const SizedBox(height: 8),
              Text(
                'Le contact associé ne peut pas être modifié ici.',
                style: TypographieApp.labelSm(CouleursApp.grisBleute)
                    .copyWith(fontSize: 10),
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
                      const Icon(Icons.edit,
                          size: 14, color: CouleursApp.muted),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _selecteurEvenement(),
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
              _champ('Sujets abordés',
                  'Flutter & IA, architecture logicielle...', _sujetsCtrl),
              const SizedBox(height: 12),
              _champ('Notes personnelles', 'Points à retenir...', _notesCtrl,
                  maxLines: 3),
              const SizedBox(height: 12),
              _champ('Prochaine action', 'Envoyer portfolio, relancer...',
                  _actionCtrl),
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

  Widget _selecteurEvenement() {
    final evenementsAsync = ref.watch(listeEvenementsProvider);
    return evenementsAsync.when(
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