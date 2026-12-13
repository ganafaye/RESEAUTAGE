import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../profil/controleurs/controleur_profil.dart';
import '../controleurs/controleur_accueil.dart';
import '../../../donnees/depots/depot_accueil.dart';
import '../../../donnees/base_donnees.dart';

class EcranAccueil extends ConsumerWidget {
  const EcranAccueil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final donneesAsync = ref.watch(donneesAccueilProvider);
    final profilAsync = ref.watch(profilActuelProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: donneesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Erreur : $e')),
          data: (donnees) {
            final prenom =
                profilAsync.value?.nomComplet.split(' ').first ?? 'Gana';
            return RefreshIndicator(
              onRefresh: () => ref.refresh(donneesAccueilProvider.future),
              color: CouleursApp.bleuNuit,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding:
                    const EdgeInsets.only(bottom: EspacementsApp.navClearance),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _enTete(context, ref),
                    _hero(context, donnees.prochainEvenement),
                    _piliers(context, donnees),
                    _miniApps(context),
                    _journal(context, donnees.activites),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE : Avatar + date + status + icônes
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context, WidgetRef ref) {
    final profil = ref.watch(profilActuelProvider).value;
    final date = DateTime.now();
    final dateStr =
        DateFormat('EEE. dd MMM. yyyy', 'fr_FR').format(date).toUpperCase();
    final prenom = profil?.nomComplet.split(' ').first ?? 'Gana';

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        EspacementsApp.pageMargin,
        16,
        EspacementsApp.pageMargin,
        16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AvatarCercle(
                nom: profil?.nomComplet ?? 'GF',
                taille: 44,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dateStr,
                      style: TypographieApp.monoSm(CouleursApp.muted),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: CouleursApp.success, // ✅
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Hors ligne prêt',
                          style:
                              TypographieApp.labelSm(CouleursApp.success), // ✅
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _boutonIcone(
                  Icons.search, () => context.go(RouteurApp.recherche)),
              const SizedBox(width: 8),
              _boutonIcone(Icons.notifications_outlined, () {}, badge: true),
            ],
          ),
          const SizedBox(height: 16),
          Text('Bonjour $prenom.',
              style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
          Text('Prêt à développer ton réseau aujourd\'hui ?',
              style: TypographieApp.bodyLg(CouleursApp.muted)),
        ],
      ),
    );
  }

  Widget _boutonIcone(IconData icone, VoidCallback onTap,
      {bool badge = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              shape: BoxShape.circle,
              border: Border.all(color: CouleursApp.outline),
            ),
            child: Icon(icone, size: 20, color: CouleursApp.bleuNuit),
          ),
          if (badge)
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: CouleursApp.corail,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // HERO : prochain événement
  // ───────────────────────────────────────────────
  Widget _hero(BuildContext context, Evenement? event) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text('PROCHAIN TEMPS FORT',
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(letterSpacing: 1.5)),
          const SizedBox(height: 8),
          if (event != null)
            _carteEvenement(event)
          else
            _carteSansEvenement(context),
          const SizedBox(height: EspacementsApp.section),
        ],
      ),
    );
  }

  Widget _carteEvenement(Evenement event) {
    final date = DateFormat('dd MMM. yyyy', 'fr_FR')
        .format(event.dateDebut)
        .toUpperCase();
    final heureDebut = DateFormat('HH:mm').format(event.dateDebut);
    final heureFin = DateFormat('HH:mm').format(event.dateFin);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: CouleursApp.bleuNuit,
        borderRadius: BorderRadius.circular(EspacementsApp.rLg),
        boxShadow: const [
          BoxShadow(
            color: CouleursApp.vertElectrique,
            offset: Offset(4, 4),
            blurRadius: 0,
            spreadRadius: 0,
          ),
        ],
        border: Border.all(color: CouleursApp.bleuNuit, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: CouleursApp.vertElectrique,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                ),
                child: Text('NETWORKING · PRO',
                    style: TypographieApp.labelSm(CouleursApp.onAccent)
                        .copyWith(fontSize: 9)),
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(date,
                      style: TypographieApp.monoSm(CouleursApp.vertElectrique)),
                  Text('$heureDebut — $heureFin',
                      style: TypographieApp.bodySm(
                          CouleursApp.onPrimaryContainer)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(event.titre,
              style: TypographieApp.headlineLg(CouleursApp.ivoire)),
          const SizedBox(height: 4),
          Text(event.description,
              style: TypographieApp.bodyMd(
                  CouleursApp.ivoire.withValues(alpha: 0.8))),
          const SizedBox(height: 16),
          const Divider(color: CouleursApp.primaryContainer, height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.location_on,
                  size: 16, color: CouleursApp.vertElectrique),
              const SizedBox(width: 6),
              Text(event.lieu,
                  style: TypographieApp.bodySm(CouleursApp.ivoire)),
              const Spacer(),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: CouleursApp.vertElectrique,
                  foregroundColor: CouleursApp.onAccent,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                    side: const BorderSide(color: CouleursApp.bleuNuit),
                  ),
                ),
                child: Text('Voir l\'événement',
                    style: TypographieApp.labelSm(CouleursApp.onAccent)
                        .copyWith(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _carteSansEvenement(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: CouleursApp.bleuNuit,
        borderRadius: BorderRadius.circular(EspacementsApp.rLg),
        border: Border.all(color: CouleursApp.bleuNuit, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Aucun événement prévu aujourd\'hui.',
              style: TypographieApp.headlineMd(CouleursApp.ivoire)),
          const SizedBox(height: 8),
          Text(
              'Présente ta carte numérique à tout moment, même sans connexion.',
              style: TypographieApp.bodySm(
                  CouleursApp.ivoire.withValues(alpha: 0.8))),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => context.go(RouteurApp.profilQr),
            icon: const Icon(Icons.qr_code_2, size: 18),
            label: const Text('Partager mon profil'),
            style: ElevatedButton.styleFrom(
              backgroundColor: CouleursApp.vertElectrique,
              foregroundColor: CouleursApp.onAccent,
              minimumSize: const Size.fromHeight(44),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // PILIERS (Mon Réseau / Mon Agenda)
  // ───────────────────────────────────────────────
  Widget _piliers(BuildContext context, DonneesAccueil donnees) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Row(
        children: [
          Expanded(
            child: _carteReseau(donnees.nombreContacts),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _carteAgenda(donnees.nombreEvenementsAVenir),
          ),
        ],
      ),
    );
  }

  Widget _carteReseau(int count) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceCard,
        borderRadius: BorderRadius.circular(EspacementsApp.rMd),
        border: Border.all(color: CouleursApp.bleuNuit, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('MON RÉSEAU',
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                      .copyWith(letterSpacing: 1)),
              const Spacer(),
              const Icon(Icons.arrow_outward,
                  size: 16, color: CouleursApp.bleuNuit),
            ],
          ),
          const SizedBox(height: 16),
          Text('$count',
              style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: CouleursApp.accent,
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            ),
            child: Text('+8 cette semaine',
                style: TypographieApp.labelSm(CouleursApp.onAccent)
                    .copyWith(fontSize: 10)),
          ),
          const SizedBox(height: 16),
          const Divider(color: CouleursApp.outline, height: 1),
          const SizedBox(height: 8),
          Row(
            children: [
              const SizedBox(
                height: 24,
                width: 60,
                child: Stack(
                  children: [
                    Positioned(
                        left: 0, child: AvatarCercle(nom: 'A', taille: 24)),
                    Positioned(
                        left: 16, child: AvatarCercle(nom: 'M', taille: 24)),
                    Positioned(
                        left: 32, child: AvatarCercle(nom: 'F', taille: 24)),
                  ],
                ),
              ),
              const Spacer(),
              Text('Explorer',
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _carteAgenda(int count) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceSubtle,
        borderRadius: BorderRadius.circular(EspacementsApp.rMd),
        border: Border.all(color: CouleursApp.bleuNuit, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('MON AGENDA',
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                      .copyWith(letterSpacing: 1)),
              const Spacer(),
              const Icon(Icons.calendar_month,
                  size: 16, color: CouleursApp.bleuNuit),
            ],
          ),
          const SizedBox(height: 16),
          Text('$count à venir',
              style: TypographieApp.headlineLg(CouleursApp.bleuNuit)),
          Text('Demain 10:00 · Atelier Dev Logiciel',
              style: TypographieApp.bodySm(CouleursApp.muted),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 16),
          const Divider(color: CouleursApp.outline, height: 1),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('DÉC 2026', style: TypographieApp.monoSm(CouleursApp.muted)),
              const Spacer(),
              Text('Voir l\'agenda',
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // MINI-APPS
  // ───────────────────────────────────────────────
  Widget _miniApps(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Mes mini-applications',
                  style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
              Text('ACCÈS RAPIDE',
                  style: TypographieApp.monoSm(CouleursApp.muted)),
            ],
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 2.8,
            children: [
              _miniApp(
                icone: Icons.badge_outlined,
                titre: 'Mon profil',
                sousTitre: 'Master 2 SI',
                fondIcone: CouleursApp.bleuNuit,
                onTap: () => context.go(RouteurApp.profil),
              ),
              _miniApp(
                icone: Icons.qr_code_scanner,
                titre: 'Scanner',
                sousTitre: '2 cartes à valider',
                fondIcone: CouleursApp.vertElectrique,
                fond: CouleursApp.accentSoft,
                onTap: () => context.go(RouteurApp.scanner),
              ),
              _miniApp(
                icone: Icons.favorite_border,
                titre: 'Rencontres',
                sousTitre: '3 récentes',
                fondIcone: CouleursApp.primaryContainer,
                onTap: () => context.go(RouteurApp.rencontres),
              ),
              _miniApp(
                icone: Icons.schedule_send,
                titre: 'Suivis',
                sousTitre: '2 en attente',
                fondIcone: CouleursApp.corail,
                fond: CouleursApp.coralSoft,
                onTap: () => context.go(RouteurApp.suivis),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniApp({
    required IconData icone,
    required String titre,
    required String sousTitre,
    required Color fondIcone,
    Color? fond,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: fond ?? CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(color: CouleursApp.bleuNuit, width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: fondIcone,
                borderRadius: BorderRadius.circular(EspacementsApp.rXs),
              ),
              child: Icon(icone, size: 18, color: CouleursApp.ivoire),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(titre,
                      style: TypographieApp.labelMd(CouleursApp.bleuNuit)
                          .copyWith(fontWeight: FontWeight.w700),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  Text(sousTitre,
                      style: TypographieApp.labelSm(CouleursApp.muted)
                          .copyWith(fontSize: 10),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // JOURNAL D'ACTIVITÉ
  // ───────────────────────────────────────────────
  Widget _journal(BuildContext context, List<ActiviteRecente> activites) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Journal d\'activité',
                  style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
              TextButton(
                onPressed: () {},
                child: Text('Tout voir',
                    style: TypographieApp.labelSm(CouleursApp.muted)
                        .copyWith(decoration: TextDecoration.underline)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              borderRadius: BorderRadius.circular(EspacementsApp.rMd),
              border: Border.all(color: CouleursApp.outline),
            ),
            child: Column(
              children: [
                for (int i = 0; i < activites.length; i++) ...[
                  _ligneJournal(activites[i]),
                  if (i < activites.length - 1)
                    const Divider(height: 1, color: CouleursApp.outline),
                ],
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _ligneJournal(ActiviteRecente a) {
    Color fondIcone;
    IconData icone;
    switch (a.type) {
      case 'contact':
        fondIcone = CouleursApp.bleuNuit;
        icone = Icons.person_outline;
        break;
      case 'rencontre':
        fondIcone = CouleursApp.accentSoft;
        icone = Icons.handshake_outlined;
        break;
      case 'relance':
        fondIcone = CouleursApp.coralSoft;
        icone = Icons.check_circle_outline;
        break;
      default:
        fondIcone = CouleursApp.primaryContainer;
        icone = Icons.event;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: fondIcone,
              borderRadius: BorderRadius.circular(EspacementsApp.rFull),
            ),
            child: Icon(
              icone,
              size: 18,
              color: a.type == 'contact'
                  ? CouleursApp.ivoire
                  : CouleursApp.bleuNuit,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.titre,
                    style: TypographieApp.labelMd(CouleursApp.bleuNuit)
                        .copyWith(fontWeight: FontWeight.w600)),
                Text(a.sousTitre,
                    style: TypographieApp.bodySm(CouleursApp.muted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(a.temps, style: TypographieApp.monoSm(CouleursApp.muted)),
        ],
      ),
    );
  }
}
