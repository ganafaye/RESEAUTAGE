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
import '../controleurs/controleur_suivis.dart';

class EcranNouveauSuivi extends ConsumerStatefulWidget {
  const EcranNouveauSuivi({super.key});

  @override
  ConsumerState<EcranNouveauSuivi> createState() => _EcranNouveauSuiviState();
}

class _EcranNouveauSuiviState extends ConsumerState<EcranNouveauSuivi> {
  Contact? _contactSelectionne;
  final _libelleCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  DateTime? _echeance;
  bool _chargement = false;

  @override
  void initState() {
    super.initState();
    // Pré-sélection du contact si on vient d'une fiche contact
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final preSelectionne = ref.read(contactPreSelectionneSuiviProvider);
      if (preSelectionne != null) {
        setState(() => _contactSelectionne = preSelectionne);
        ref.read(contactPreSelectionneSuiviProvider.notifier).state = null;
      }
    });
  }

  @override
  void dispose() {
    _libelleCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _choisirEcheance() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _echeance ?? DateTime.now().add(const Duration(days: 3)),
      firstDate: DateTime.now(),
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
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (heure == null) return;

    setState(() {
      _echeance = DateTime(
        date.year,
        date.month,
        date.day,
        heure.hour,
        heure.minute,
      );
    });
  }

  void _effacerEcheance() {
    setState(() => _echeance = null);
  }

  String _formatDate(DateTime d) {
    final jour = d.day.toString().padLeft(2, '0');
    final mois = d.month.toString().padLeft(2, '0');
    final h = d.hour.toString().padLeft(2, '0');
    final m = d.minute.toString().padLeft(2, '0');
    return '$jour/$mois à ${h}h$m';
  }

  Future<void> _enregistrer() async {
    if (_contactSelectionne == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sélectionnez un contact')),
      );
      return;
    }
    if (_libelleCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Le libellé est obligatoire')),
      );
      return;
    }

    setState(() => _chargement = true);

    final libelle = _libelleCtrl.text.trim();
    final contactNom = _contactSelectionne!.nomComplet;
    final echeanceFuture =
        _echeance != null && _echeance!.isAfter(DateTime.now());

    // ✨ Utilise le helper qui programme la notification
    await ajouterSuiviAvecNotif(
      ref: ref,
      companion: SuivisCompanion.insert(
        contactId: _contactSelectionne!.id,
        libelle: libelle,
        echeance: drift.Value(_echeance),
        notes: drift.Value(_notesCtrl.text.trim()),
        statut: const drift.Value('en_attente'),
      ),
      libelle: libelle,
      contactNom: contactNom,
      echeance: _echeance,
    );

    if (mounted) {
      // SnackBar de confirmation (mentionne la notif si programmée)
      if (echeanceFuture) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '✅ Suivi créé · notification programmée pour ${_formatDate(_echeance!)}',
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: CouleursApp.bleuNuit,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Suivi créé'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: CouleursApp.bleuNuit,
          ),
        );
      }
      context.go(RouteurApp.suivis);
    }
  }

  @override
  Widget build(BuildContext context) {
    final contactsAsync = ref.watch(listeContactsProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(RouteurApp.suivis),
        ),
        title: const Text('Nouveau suivi'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(EspacementsApp.pageMargin),
        child: Column(
          children: [
            _section('1. Contact concerné', [
              contactsAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('Erreur : $e'),
                data: (contacts) {
                  if (contacts.isEmpty) {
                    return Text(
                      'Aucun contact. Créez d\'abord un contact.',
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
            _section('2. Suivi', [
              _champ('Libellé de l\'action *', 'Envoyer portfolio, relancer...',
                  _libelleCtrl),
              const SizedBox(height: 12),
              // Échéance
              GestureDetector(
                onTap: _choisirEcheance,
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
                          _echeance == null
                              ? 'Ajouter une échéance (notification)'
                              : DateFormat('EEEE dd MMMM yyyy · HH:mm', 'fr_FR')
                                  .format(_echeance!),
                          style: TypographieApp.bodyMd(
                            _echeance == null
                                ? CouleursApp.grisBleute
                                : CouleursApp.bleuNuit,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (_echeance != null)
                        GestureDetector(
                          onTap: _effacerEcheance,
                          child: const Padding(
                            padding: EdgeInsets.all(4),
                            child: Icon(Icons.close,
                                size: 16, color: CouleursApp.muted),
                          ),
                        )
                      else
                        const Icon(Icons.edit,
                            size: 14, color: CouleursApp.muted),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    _echeance != null
                        ? Icons.notifications_active
                        : Icons.notifications_none,
                    size: 12,
                    color: _echeance != null
                        ? CouleursApp.vertElectrique
                        : CouleursApp.grisBleute,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _echeance != null
                          ? 'Une notification sera envoyée à cette échéance'
                          : 'Aucune notification programmée',
                      style: TypographieApp.labelSm(
                        _echeance != null
                            ? CouleursApp.bleuNuit
                            : CouleursApp.grisBleute,
                      ).copyWith(fontSize: 10),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _champ('Notes', 'Détails, contexte...', _notesCtrl, maxLines: 3),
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
                    : Text('Enregistrer le suivi',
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