import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../donnees/base_donnees.dart';
import '../../../noyau/composants/badge_statut.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../rencontres/controleurs/controleur_rencontres.dart';
import '../../suivis/controleurs/controleur_suivis.dart';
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
          if (contact == null) {
            return const Center(child: Text('Contact introuvable'));
          }
          return SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.only(bottom: EspacementsApp.navClearance),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _header(context, ref, contact),
                  if (_aDesMoyensDeContact(contact))
                    _actionsRapides(context, contact),
                  const SizedBox(height: 16),
                  _suivis(context, ref, contact),
                  const SizedBox(height: 24),
                  _timeline(context, ref, contact),
                  const SizedBox(height: 24),
                  _notes(contact),
                  const SizedBox(height: 24),
                  _coordonnees(context, contact),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  bool _aDesMoyensDeContact(Contact c) =>
      c.telephone.isNotEmpty ||
      c.email.isNotEmpty ||
      c.whatsapp.isNotEmpty ||
      c.telegram.isNotEmpty;

  // ───────────────────────────────────────────────
  // HEADER
  // ───────────────────────────────────────────────
  Widget _header(BuildContext context, WidgetRef ref, Contact contact) {
    final badgeTexte =
        contact.domaine.isNotEmpty ? contact.domaine.toUpperCase() : 'CONTACT';

    return Padding(
      padding: const EdgeInsets.fromLTRB(
          EspacementsApp.pageMargin, 16, EspacementsApp.pageMargin, 0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: CouleursApp.bleuNuit,
              borderRadius: BorderRadius.circular(EspacementsApp.rMd),
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: CouleursApp.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: CouleursApp.ivoire, width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _initiales(contact.nomComplet),
                    style: TypographieApp.headlineMd(CouleursApp.ivoire),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: CouleursApp.accent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          badgeTexte,
                          style: TypographieApp.labelSm(CouleursApp.onAccent)
                              .copyWith(fontSize: 9),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        contact.nomComplet,
                        style: TypographieApp.titleMd(CouleursApp.ivoire),
                      ),
                      if (contact.profession.isNotEmpty ||
                          contact.organisation.isNotEmpty)
                        Text(
                          [contact.profession, contact.organisation]
                              .where((s) => s.isNotEmpty)
                              .join(' · '),
                          style: TypographieApp.bodySm(
                              CouleursApp.ivoire.withValues(alpha: 0.7)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Bouton Retour
          Positioned(
            top: -10,
            left: -10,
            child: GestureDetector(
              onTap: () => context.go(RouteurApp.reseau),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: CouleursApp.surfaceCard,
                  shape: BoxShape.circle,
                  border: Border.all(color: CouleursApp.outline),
                ),
                child: const Icon(Icons.arrow_back,
                    size: 16, color: CouleursApp.bleuNuit),
              ),
            ),
          ),
          // Bouton Favori
          Positioned(
            top: -10,
            right: 40,
            child: GestureDetector(
              onTap: () => toggleFavori(ref, contact),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: CouleursApp.surfaceCard,
                  shape: BoxShape.circle,
                  border: Border.all(color: CouleursApp.outline),
                ),
                child: Icon(
                  contact.favori ? Icons.star : Icons.star_border,
                  size: 18,
                  color: contact.favori
                      ? CouleursApp.corail
                      : CouleursApp.grisBleute,
                ),
              ),
            ),
          ),
          // Bouton Supprimer
          Positioned(
            top: -10,
            right: -10,
            child: GestureDetector(
              onTap: () => _confirmerSuppression(context, ref, contact),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: CouleursApp.surfaceCard,
                  shape: BoxShape.circle,
                  border: Border.all(color: CouleursApp.outline),
                ),
                child: const Icon(Icons.delete_outline,
                    size: 18, color: CouleursApp.corail),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // CONFIRMATION SUPPRESSION
  // ───────────────────────────────────────────────
  void _confirmerSuppression(
      BuildContext context, WidgetRef ref, Contact contact) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Supprimer le contact ?'),
        content: Text(
          'Le contact "${contact.nomComplet}" sera définitivement supprimé, ainsi que ses rencontres et suivis associés. Cette action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () async {
              await ref
                  .read(depotContactProvider)
                  .supprimerContactAvecDonnees(contact.id);
              if (context.mounted) {
                Navigator.pop(ctx);
                context.go(RouteurApp.reseau);
              }
            },
            child: const Text('Supprimer',
                style: TextStyle(color: CouleursApp.corail)),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ACTIONS RAPIDES (dynamiques + URL propres)
  // ───────────────────────────────────────────────
  Widget _actionsRapides(BuildContext context, Contact contact) {
    final actions = <Widget>[];

    if (contact.telephone.isNotEmpty) {
      actions.add(_btnAction(Icons.phone, 'Appeler',
          () => _launch(context, 'tel:${contact.telephone}')));
      actions.add(_btnAction(Icons.message, 'SMS',
          () => _launch(context, 'sms:${contact.telephone}')));
    }

    if (contact.email.isNotEmpty) {
      actions.add(_btnAction(Icons.email, 'Email',
          () => _launch(context, 'mailto:${contact.email}')));
    }

    final whatsappNum =
        contact.whatsapp.isNotEmpty ? contact.whatsapp : contact.telephone;
    if (whatsappNum.isNotEmpty) {
      actions.add(_btnAction(
          Icons.chat,
          'WhatsApp',
          () =>
              _launch(context, 'https://wa.me/${_cleanPhone(whatsappNum)}')));
    }

    if (contact.telegram.isNotEmpty) {
      actions.add(_btnAction(Icons.send, 'Telegram',
          () => _launch(context, 'https://t.me/${contact.telegram}')));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: actions,
      ),
    );
  }

  Widget _btnAction(IconData icone, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              shape: BoxShape.circle,
              border: Border.all(color: CouleursApp.outline),
            ),
            child: Icon(icone, size: 20, color: CouleursApp.bleuNuit),
          ),
          const SizedBox(height: 4),
          Text(label,
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(fontSize: 9)),
        ],
      ),
    );
  }

  String _cleanPhone(String phone) => phone.replaceAll(RegExp(r'[^\d]'), '');

  Future<void> _launch(BuildContext context, String url) async {
    try {
      final uri = Uri.parse(url);
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && context.mounted) {
        _snack(context, 'Impossible d\'ouvrir $url');
      }
    } catch (_) {
      if (context.mounted) {
        _snack(context, 'Erreur lors de l\'ouverture');
      }
    }
  }

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  // ───────────────────────────────────────────────
  // SUIVIS EN ATTENTE (+ bouton Ajouter)
  // ───────────────────────────────────────────────
  Widget _suivis(BuildContext context, WidgetRef ref, Contact contact) {
    final suivisAsync = ref.watch(suivisDuContactProvider(contact.id));
    return suivisAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (suivis) {
        return Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: EspacementsApp.pageMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête : titre + bouton "+ Suivi" toujours visible
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.schedule_send,
                          size: 16, color: CouleursApp.corail),
                      const SizedBox(width: 6),
                      Text('Suivis en attente',
                          style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      // Pré-sélectionner ce contact dans le formulaire
                      ref
                          .read(contactPreSelectionneSuiviProvider.notifier)
                          .state = contact;
                      context.go(RouteurApp.nouveauSuivi);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: CouleursApp.accentSoft,
                        borderRadius:
                            BorderRadius.circular(EspacementsApp.rXs),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.add,
                              size: 12, color: CouleursApp.onAccentSoft),
                          const SizedBox(width: 4),
                          Text('Suivi',
                              style: TypographieApp.labelSm(
                                      CouleursApp.onAccentSoft)
                                  .copyWith(fontSize: 10)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Liste des suivis (ou état vide)
              if (suivis.isEmpty)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CouleursApp.surfaceSubtle,
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline,
                          size: 14, color: CouleursApp.muted),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Aucun suivi en attente pour ce contact.',
                          style: TypographieApp.labelSm(CouleursApp.muted)
                              .copyWith(fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...suivis.map((s) => _carteSuivi(s)),
            ],
          ),
        );
      },
    );
  }

  Widget _carteSuivi(Suivi s) {
    final enRetard =
        s.echeance != null && s.echeance!.isBefore(DateTime.now());
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: enRetard ? CouleursApp.coralSoft : CouleursApp.surfaceCard,
        borderRadius: BorderRadius.circular(EspacementsApp.rSm),
        border: Border.all(
          color: enRetard ? CouleursApp.corail : CouleursApp.outline,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.schedule_send,
              size: 16,
              color: enRetard ? CouleursApp.corail : CouleursApp.bleuNuit),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.libelle,
                    style: TypographieApp.labelMd(CouleursApp.bleuNuit)),
                if (s.echeance != null)
                  Text(
                    enRetard
                        ? 'En retard · ${DateFormat('dd MMM.', 'fr_FR').format(s.echeance!)}'
                        : 'Prévu · ${DateFormat('dd MMM. HH:mm', 'fr_FR').format(s.echeance!)}',
                    style: TypographieApp.labelSm(
                      enRetard ? CouleursApp.corail : CouleursApp.muted,
                    ).copyWith(fontSize: 10),
                  ),
              ],
            ),
          ),
          if (enRetard)
            const BadgeStatut(texte: 'Urgent', type: TypeBadge.corail),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // TIMELINE DES RENCONTRES
  // ───────────────────────────────────────────────
  Widget _timeline(BuildContext context, WidgetRef ref, Contact contact) {
    final rencontresAsync = ref.watch(rencontresParContactProvider(contactId));
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Mémoire relationnelle',
                  style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
              GestureDetector(
                onTap: () {
                  ref.read(contactPreSelectionneProvider.notifier).state =
                      contact;
                  context.go(RouteurApp.nouvelleRencontre);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: CouleursApp.accentSoft,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.add,
                          size: 12, color: CouleursApp.onAccentSoft),
                      const SizedBox(width: 4),
                      Text('Rencontre',
                          style: TypographieApp.labelSm(
                                  CouleursApp.onAccentSoft)
                              .copyWith(fontSize: 10)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          rencontresAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Erreur : $e'),
            data: (rencontres) {
              if (rencontres.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: CouleursApp.surfaceSubtle,
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                  ),
                  child: Center(
                    child: Text('Aucune rencontre enregistrée.',
                        style: TypographieApp.bodySm(CouleursApp.muted)),
                  ),
                );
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: CouleursApp.surfaceSubtle,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  DateFormat('dd MMM · HH:mm', 'fr_FR')
                      .format(r.dateHeure)
                      .toUpperCase(),
                  style: TypographieApp.monoSm(CouleursApp.muted),
                ),
              ),
              const SizedBox(width: 8),
              if (r.contexte.isNotEmpty)
                Expanded(
                  child: Text(r.contexte,
                      style: TypographieApp.labelSm(CouleursApp.bleuNuit),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ),
            ],
          ),
          if (r.sujets.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(r.sujets,
                style: TypographieApp.bodySm(CouleursApp.bleuNuit)),
          ],
          if (r.lieu.isNotEmpty) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on_outlined,
                    size: 12, color: CouleursApp.muted),
                const SizedBox(width: 4),
                Text(r.lieu,
                    style: TypographieApp.labelSm(CouleursApp.muted)
                        .copyWith(fontSize: 10)),
              ],
            ),
          ],
          if (r.prochaineAction.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Divider(color: CouleursApp.outline, height: 1),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.arrow_forward,
                    size: 12, color: CouleursApp.corail),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(r.prochaineAction,
                      style: TypographieApp.labelSm(CouleursApp.corail)
                          .copyWith(fontSize: 11)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // NOTES
  // ───────────────────────────────────────────────
  Widget _notes(Contact contact) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin),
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
            Text('Notes & sujets abordés',
                style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
            const SizedBox(height: 8),
            Text(
              contact.notes.isEmpty ? 'Aucune note.' : contact.notes,
              style: TypographieApp.bodySm(contact.notes.isEmpty
                  ? CouleursApp.grisBleute
                  : CouleursApp.bleuNuit),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // COORDONNÉES (cliquables)
  // ───────────────────────────────────────────────
  Widget _coordonnees(BuildContext context, Contact contact) {
    final lignes = <Widget>[];

    if (contact.telephone.isNotEmpty) {
      lignes.add(_ligneCoord(Icons.phone, 'Téléphone', contact.telephone,
          () => _launch(context, 'tel:${contact.telephone}')));
    }
    if (contact.email.isNotEmpty) {
      lignes.add(_ligneCoord(Icons.email, 'Email', contact.email,
          () => _launch(context, 'mailto:${contact.email}')));
    }
    if (contact.whatsapp.isNotEmpty) {
      lignes.add(_ligneCoord(
          Icons.chat,
          'WhatsApp',
          contact.whatsapp,
          () => _launch(
              context, 'https://wa.me/${_cleanPhone(contact.whatsapp)}')));
    }
    if (contact.telegram.isNotEmpty) {
      lignes.add(_ligneCoord(Icons.send, 'Telegram', '@${contact.telegram}',
          () => _launch(context, 'https://t.me/${contact.telegram}')));
    }
    if (contact.linkedin.isNotEmpty) {
      lignes.add(_ligneCoord(
          Icons.business_center,
          'LinkedIn',
          contact.linkedin,
          () => _launch(context, _fullUrl(contact.linkedin))));
    }
    if (contact.github.isNotEmpty) {
      lignes.add(_ligneCoord(Icons.code, 'GitHub', contact.github,
          () => _launch(context, _fullUrl(contact.github))));
    }
    if (contact.siteWeb.isNotEmpty) {
      lignes.add(_ligneCoord(Icons.public, 'Site web', contact.siteWeb,
          () => _launch(context, _fullUrl(contact.siteWeb))));
    }

    if (lignes.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin),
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
            Text('Coordonnées & liens',
                style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
            const SizedBox(height: 12),
            ...lignes,
          ],
        ),
      ),
    );
  }

  String _fullUrl(String url) =>
      url.startsWith('http') ? url : 'https://$url';

  Widget _ligneCoord(
      IconData icone, String label, String valeur, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(EspacementsApp.rXs),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icone, size: 16, color: CouleursApp.grisBleute),
            const SizedBox(width: 10),
            Text(label,
                style: TypographieApp.labelSm(CouleursApp.muted)
                    .copyWith(fontSize: 11)),
            const Spacer(),
            Flexible(
              flex: 3,
              child: Text(
                valeur,
                style: TypographieApp.bodySm(CouleursApp.bleuNuit),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _initiales(String nom) {
    final parties = nom
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parties.isEmpty) return '?';
    if (parties.length == 1) return parties[0][0].toUpperCase();
    return (parties[0][0] + parties[1][0]).toUpperCase();
  }
}