import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../donnees/base_donnees.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../controleurs/controleur_contacts.dart';

class EcranDetailContact extends ConsumerWidget {
  final int contactId;
  const EcranDetailContact({super.key, required this.contactId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contactAsync = ref.watch(contactSpecifiqueProvider(contactId));

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: contactAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erreur : $e')),
        data: (contact) {
          if (contact == null) return const Center(child: Text('Contact introuvable'));
          return SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: EspacementsApp.navClearance),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _header(context, ref, contact),
                  _actionsRapides(contact),
                  const SizedBox(height: 24),
                  _timeline(context, ref),
                  const SizedBox(height: 24),
                  _notes(contact),
                  const SizedBox(height: 24),
                  _coordonnees(contact),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ───────────────────────────────────────────────
  // HEADER BLEU NUIT
  // ───────────────────────────────────────────────
  Widget _header(BuildContext context, WidgetRef ref, Contact contact) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(EspacementsApp.pageMargin, 16, EspacementsApp.pageMargin, 0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: CouleursApp.bleuNuit,
              borderRadius: BorderRadius.circular(EspacementsApp.rMd),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 56, height: 56,
                      decoration: BoxDecoration(
                        color: CouleursApp.primaryContainer,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: CouleursApp.ivoire, width: 1.5),
                      ),
                      alignment: Alignment.center,
                      child: Text(_initiales(contact.nomComplet), style: TypographieApp.headlineMd(CouleursApp.ivoire)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: CouleursApp.accent, borderRadius: BorderRadius.circular(4)),
                            child: Text('TECH & DEV', style: TypographieApp.labelSm(CouleursApp.onAccent).copyWith(fontSize: 9)),
                          ),
                          const SizedBox(height: 4),
                          Text(contact.nomComplet, style: TypographieApp.titleMd(CouleursApp.ivoire)),
                          Text('${contact.profession} · ${contact.organisation}', style: TypographieApp.bodySm(CouleursApp.ivoire.withOpacity(0.7))),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Boutons flottants
          Positioned(
            top: -10, left: -10,
            child: GestureDetector(
              onTap: () => context.go(RouteurApp.reseau),
              child: Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: CouleursApp.surfaceCard, shape: BoxShape.circle, border: Border.all(color: CouleursApp.outline)),
                child: const Icon(Icons.arrow_back, size: 16, color: CouleursApp.bleuNuit),
              ),
            ),
          ),
          Positioned(
            top: -10, right: 40,
            child: Container(
              width: 32, height: 32,
              decoration: BoxDecoration(color: CouleursApp.surfaceCard, shape: BoxShape.circle, border: Border.all(color: CouleursApp.outline)),
              child: const Icon(Icons.star, size: 16, color: CouleursApp.corail),
            ),
          ),
          Positioned(
            top: -10, right: -10,
            child: Container(
              width: 32, height: 32,
              decoration: BoxDecoration(color: CouleursApp.surfaceCard, shape: BoxShape.circle, border: Border.all(color: CouleursApp.outline)),
              child: const Icon(Icons.edit, size: 16, color: CouleursApp.bleuNuit),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ACTIONS RAPIDES (Appeler, SMS, Email, etc.)
  // ───────────────────────────────────────────────
  Widget _actionsRapides(Contact contact) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _btnAction(Icons.phone, 'Appeler', () => _launch('tel:${contact.telephone}')),
          _btnAction(Icons.message, 'SMS', () => _launch('sms:${contact.telephone}')),
          _btnAction(Icons.email, 'Email', () => _launch('mailto:${contact.email}')),
          _btnAction(Icons.chat, 'WhatsApp', () => _launch('https://wa.me/${contact.telephone}')),
          _btnAction(Icons.send, 'Telegram', () => _launch('https://t.me/${contact.nomComplet.replaceAll(' ', '')}')),
        ],
      ),
    );
  }

  Widget _btnAction(IconData icone, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: CouleursApp.surfaceCard, shape: BoxShape.circle, border: Border.all(color: CouleursApp.outline)),
            child: Icon(icone, size: 20, color: CouleursApp.bleuNuit),
          ),
          const SizedBox(height: 4),
          Text(label, style: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 9)),
        ],
      ),
    );
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Impossible d\'ouvrir $url');
    }
  }

  // ───────────────────────────────────────────────
  // TIMELINE DES RENCONTRES
  // ───────────────────────────────────────────────
  Widget _timeline(BuildContext context, WidgetRef ref) {
    final rencontresAsync = ref.watch(rencontresParContactProvider(contactId));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Mémoire relationnelle', style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: CouleursApp.accentSoft, borderRadius: BorderRadius.circular(4)),
                child: Text('+ Rencontre', style: TypographieApp.labelSm(CouleursApp.onAccentSoft).copyWith(fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          rencontresAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Erreur : $e'),
            data: (rencontres) {
              if (rencontres.isEmpty) {
                return Text('Aucune rencontre enregistrée.', style: TypographieApp.bodySm(CouleursApp.muted));
              }
              return Column(
                children: rencontres.map((r) => _itemTimeline(r)).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _itemTimeline(Rencontre r) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceCard,
        borderRadius: BorderRadius.circular(EspacementsApp.rSm),
        border: Border.all(color: CouleursApp.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: CouleursApp.surfaceSubtle, borderRadius: BorderRadius.circular(4)),
                child: Text(DateFormat('dd MMM · HH:mm', 'fr_FR').format(r.dateHeure).toUpperCase(), style: TypographieApp.monoSm(CouleursApp.muted)),
              ),
              const SizedBox(width: 8),
              Text(r.contexte, style: TypographieApp.labelSm(CouleursApp.bleuNuit)),
            ],
          ),
          const SizedBox(height: 8),
          Text(r.sujets, style: TypographieApp.bodySm(CouleursApp.bleuNuit)),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // NOTES & SUJETS
  // ───────────────────────────────────────────────
  Widget _notes(Contact contact) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(color: CouleursApp.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Notes & sujets abordés', style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
            const SizedBox(height: 8),
            Text(contact.notes.isEmpty ? 'Aucune note.' : contact.notes, style: TypographieApp.bodySm(CouleursApp.muted)),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // COORDONNÉES
  // ───────────────────────────────────────────────
  Widget _coordonnees(Contact contact) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(color: CouleursApp.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Coordonnées & liens', style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
            const SizedBox(height: 12),
            if (contact.telephone.isNotEmpty) _ligneCoord('Téléphone', contact.telephone),
            if (contact.email.isNotEmpty) _ligneCoord('Email', contact.email),
            if (contact.linkedin.isNotEmpty) _ligneCoord('LinkedIn', contact.linkedin),
            if (contact.github.isNotEmpty) _ligneCoord('GitHub', contact.github),
          ],
        ),
      ),
    );
  }

  Widget _ligneCoord(String label, String valeur) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text('$label (démo)', style: TypographieApp.labelSm(CouleursApp.muted).copyWith(fontSize: 10)),
          const Spacer(),
          Text(valeur, style: TypographieApp.bodySm(CouleursApp.bleuNuit)),
        ],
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