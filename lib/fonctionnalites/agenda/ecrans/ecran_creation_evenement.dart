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
import '../controleurs/controleur_agenda.dart';

class EcranCreationEvenement extends ConsumerStatefulWidget {
  final DateTime? dateInitiale;
  const EcranCreationEvenement({super.key, this.dateInitiale});

  @override
  ConsumerState<EcranCreationEvenement> createState() =>
      _EcranCreationEvenementState();
}

class _EcranCreationEvenementState
    extends ConsumerState<EcranCreationEvenement> {
  final _titreCtrl = TextEditingController();
  final _lieuCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  DateTime _dateDebut = DateTime.now().add(const Duration(days: 1));
  DateTime _dateFin = DateTime.now().add(const Duration(days: 1, hours: 2));
  String _categorie = 'Professionnel';
  bool _rappelsActifs = true; // ✨ Switch rappels (activé par défaut)
  bool _chargement = false;

  @override
  void initState() {
    super.initState();
    final initiale = widget.dateInitiale;
    if (initiale != null) {
      final debut = DateTime(
        initiale.year,
        initiale.month,
        initiale.day,
        9,
      );
      _dateDebut = debut;
      _dateFin = debut.add(const Duration(hours: 2));
    }
  }

  @override
  void dispose() {
    _titreCtrl.dispose();
    _lieuCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _choisirDate(bool estDebut) async {
    final date = await showDatePicker(
      context: context,
      initialDate: estDebut ? _dateDebut : _dateFin,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date == null) return;

    if (!mounted) return;

    final heure = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(estDebut ? _dateDebut : _dateFin),
    );
    if (heure == null) return;

    final nouvelleDate = DateTime(
        date.year, date.month, date.day, heure.hour, heure.minute);
    setState(() {
      if (estDebut) {
        _dateDebut = nouvelleDate;
        if (_dateFin.isBefore(_dateDebut)) {
          _dateFin = _dateDebut.add(const Duration(hours: 2));
        }
      } else {
        _dateFin = nouvelleDate;
      }
    });
  }

  Future<void> _enregistrer() async {
    if (_titreCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Le titre est obligatoire')));
      return;
    }
    if (_dateFin.isBefore(_dateDebut)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('La date de fin doit être après le début')));
      return;
    }

    setState(() => _chargement = true);

    final depot = ref.read(depotEvenementProvider);
    final multiJours = _dateDebut.day != _dateFin.day;

    // 1. Enregistrement de l'événement
    final id = await depot.ajouterEvenement(EvenementsCompanion.insert(
      titre: _titreCtrl.text.trim(),
      dateDebut: _dateDebut,
      dateFin: _dateFin,
      lieu: drift.Value(_lieuCtrl.text.trim()),
      description: drift.Value(_descCtrl.text.trim()),
      categorie: drift.Value(_categorie),
      multiJours: drift.Value(multiJours),
    ));

    // 2. ✨ Synchronisation des rappels via la cascade
    await synchroniserRappelsEvenement(
  ref: ref,
  evenementId: id,
  dateDebut: _dateDebut,
  titre: _titreCtrl.text.trim(),
  lieu: _lieuCtrl.text.trim(),
  description: _descCtrl.text.trim(), // ✨ AJOUT
  actifs: _rappelsActifs,
);

    if (!mounted) return;

    // 3. SnackBar avec le vrai nombre de rappels créés
    final rappels = await depot.obtenirRappelsEvenement(id);
    final n = rappels.length;

    if (!mounted) return;
    if (_rappelsActifs && n > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              '✅ Événement créé · $n rappel${n > 1 ? 's' : ''} programmé${n > 1 ? 's' : ''}'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: CouleursApp.bleuNuit,
        ),
      );
    } else if (_rappelsActifs && n == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text('✅ Événement créé · aucun rappel (date trop proche)'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: CouleursApp.bleuNuit,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Événement créé · rappels désactivés'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: CouleursApp.bleuNuit,
        ),
      );
    }

    context.go(RouteurApp.agenda);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CouleursApp.surface,
      appBar: AppBar(
        leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => context.go(RouteurApp.agenda)),
        title: const Text('Nouvel événement'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(EspacementsApp.pageMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _section('1. Informations', [
              _champ('Titre de l\'événement *', 'Ex. SIPEN 2026', _titreCtrl),
              const SizedBox(height: 12),
              _champ('Lieu', 'Ex. CICAD, Dakar', _lieuCtrl),
              const SizedBox(height: 12),
              _champ('Description', 'Détails de l\'événement...', _descCtrl,
                  maxLines: 3),
            ]),
            _section('2. Catégorie', [
              Wrap(
                spacing: 8,
                children: ['Professionnel', 'Académique', 'Personnel'].map((cat) {
                  final actif = _categorie == cat;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: actif,
                    onSelected: (val) => setState(() => _categorie = cat),
                    selectedColor: CouleursApp.vertElectrique,
                    backgroundColor: CouleursApp.surfaceCard,
                    labelStyle: TypographieApp.labelSm(
                        actif ? CouleursApp.bleuNuit : CouleursApp.muted),
                    shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(EspacementsApp.rFull)),
                  );
                }).toList(),
              )
            ]),
            _section('3. Dates', [
              _boutonDate('Début', _dateDebut, () => _choisirDate(true)),
              const SizedBox(height: 12),
              _boutonDate('Fin', _dateFin, () => _choisirDate(false)),
            ]),
            _section('4. Rappels automatiques', [
              _switchRappels(),
            ]),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _chargement ? null : _enregistrer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: CouleursApp.accent,
                  foregroundColor: CouleursApp.onAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                    side: const BorderSide(
                        color: CouleursApp.bleuNuit, width: 1.5),
                  ),
                ),
                child: _chargement
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: CouleursApp.bleuNuit))
                    : Text('Créer l\'événement',
                        style: TypographieApp.labelLg(CouleursApp.onAccent)
                            .copyWith(fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // SWITCH RAPPELS + APERÇU CASCADE
  // ───────────────────────────────────────────────
  Widget _switchRappels() {
    // Compte combien de rappels seront effectivement programmés (date future)
    final maintenant = DateTime.now();
    final rappelsFuturs = cascadeRappels.where((c) {
      final quand = _dateDebut.subtract(Duration(minutes: c.$1));
      return quand.isAfter(maintenant);
    }).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: () => setState(() => _rappelsActifs = !_rappelsActifs),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _rappelsActifs
                  ? CouleursApp.accentSoft
                  : CouleursApp.surfaceSubtle,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _rappelsActifs
                    ? CouleursApp.vertElectrique
                    : CouleursApp.outline,
                width: _rappelsActifs ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  _rappelsActifs
                      ? Icons.notifications_active
                      : Icons.notifications_off_outlined,
                  size: 20,
                  color: _rappelsActifs
                      ? CouleursApp.bleuNuit
                      : CouleursApp.grisBleute,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rappels automatiques',
                        style: TypographieApp.labelLg(CouleursApp.bleuNuit),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _rappelsActifs
                            ? rappelsFuturs == 0
                                ? 'Aucun rappel possible (date trop proche)'
                                : '$rappelsFuturs rappel${rappelsFuturs > 1 ? 's' : ''} programmé${rappelsFuturs > 1 ? 's' : ''}'
                            : 'Aucun rappel programmé',
                        style: TypographieApp.labelSm(
                          _rappelsActifs
                              ? (rappelsFuturs == 0
                                  ? CouleursApp.corail
                                  : CouleursApp.bleuNuit)
                              : CouleursApp.muted,
                        ).copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: _rappelsActifs,
                  onChanged: (val) => setState(() => _rappelsActifs = val),
                  activeColor: CouleursApp.bleuNuit,
                  activeTrackColor: CouleursApp.vertElectrique,
                ),
              ],
            ),
          ),
        ),
        if (_rappelsActifs) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: CouleursApp.outline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.schedule,
                        size: 12, color: CouleursApp.muted),
                    const SizedBox(width: 4),
                    Text('Cascade de rappels avant l\'événement',
                        style: TypographieApp.labelSm(CouleursApp.muted)
                            .copyWith(fontSize: 10)),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: cascadeRappels.map((c) {
                    final futur = _dateDebut
                        .subtract(Duration(minutes: c.$1))
                        .isAfter(maintenant);
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: futur
                            ? CouleursApp.surfaceSubtle
                            : CouleursApp.surfaceSubtle
                                .withValues(alpha: 0.4),
                        borderRadius:
                            BorderRadius.circular(EspacementsApp.rXs),
                        border: Border.all(
                          color:
                              futur ? CouleursApp.outline : CouleursApp.outline.withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (!futur) ...[
                            Icon(Icons.block,
                                size: 10,
                                color: CouleursApp.grisBleute
                                    .withValues(alpha: 0.6)),
                            const SizedBox(width: 3),
                          ],
                          Text(
                            c.$2,
                            style: TypographieApp.labelSm(
                              futur
                                  ? CouleursApp.bleuNuit
                                  : CouleursApp.grisBleute
                                      .withValues(alpha: 0.6),
                            ).copyWith(fontSize: 10),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                if (rappelsFuturs < cascadeRappels.length) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.info_outline,
                          size: 11, color: CouleursApp.muted),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${cascadeRappels.length - rappelsFuturs} rappel${cascadeRappels.length - rappelsFuturs > 1 ? 's' : ''} ignoré${cascadeRappels.length - rappelsFuturs > 1 ? 's' : ''} (déjà dans le passé)',
                          style: TypographieApp.labelSm(CouleursApp.muted)
                              .copyWith(fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ───────────────────────────────────────────────
  // SECTION / CHAMP / BOUTON DATE
  // ───────────────────────────────────────────────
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

  Widget _boutonDate(String label, DateTime date, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: CouleursApp.surfaceSubtle,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: CouleursApp.outline)),
        child: Row(
          children: [
            Text('$label : ',
                style: TypographieApp.labelSm(CouleursApp.muted)),
            Text(DateFormat('dd MMM yyyy · HH:mm', 'fr_FR').format(date),
                style: TypographieApp.bodyMd(CouleursApp.bleuNuit)),
            const Spacer(),
            const Icon(Icons.edit, size: 14, color: CouleursApp.muted),
          ],
        ),
      ),
    );
  }
}