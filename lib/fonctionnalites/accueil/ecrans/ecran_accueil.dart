import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../donnees/base_donnees.dart';
import '../../../donnees/depots/depot_accueil.dart';
import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../contacts/controleurs/controleur_contacts.dart';
import '../../notifications/controleurs/controleur_notifications.dart';
import '../../profil/controleurs/controleur_profil.dart';
import '../controleurs/controleur_accueil.dart';

class EcranAccueil extends ConsumerStatefulWidget {
  const EcranAccueil({super.key});

  @override
  ConsumerState<EcranAccueil> createState() => _EcranAccueilState();
}

class _EcranAccueilState extends ConsumerState<EcranAccueil>
    with WidgetsBindingObserver {
  final PageController _pageController = PageController();
  int _currentEventPage = 0;
  int _eventsCount = 0;

  Timer? _autoplayTimer;
  bool _autoPlayInProgress = false;
  bool _appResumed = true;

  static const Duration _autoplayDelay = Duration(seconds: 6);
  static const Duration _manualPauseDelay = Duration(seconds: 8);
  static const Duration _autoPlayAnimDuration = Duration(milliseconds: 450);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    _autoplayTimer?.cancel();
    _pageController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // ───────────────────────────────────────────────
  // LIFECYCLE
  // ───────────────────────────────────────────────
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _appResumed = true;
      _startAutoplayIfNeeded();
    } else {
      _appResumed = false;
      _autoplayTimer?.cancel();
    }
  }

  // ───────────────────────────────────────────────
  // AUTOPLAY
  // ───────────────────────────────────────────────
  void _startAutoplayIfNeeded() {
    _autoplayTimer?.cancel();
    if (!_appResumed || _eventsCount <= 1) return;

    _autoplayTimer = Timer.periodic(_autoplayDelay, (_) {
      if (!mounted || !_pageController.hasClients) return;
      if (_eventsCount <= 1) return;
      final next = (_currentEventPage + 1) % _eventsCount;
      _autoPlayInProgress = true;
      _pageController.animateToPage(
        next,
        duration: _autoPlayAnimDuration,
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void _pauseAutoplayTemporarily() {
    _autoplayTimer?.cancel();
    Future.delayed(_manualPauseDelay, () {
      if (mounted) _startAutoplayIfNeeded();
    });
  }

  void _onPageChanged(int i) {
    setState(() => _currentEventPage = i);
    if (_autoPlayInProgress) {
      // C'est nous qui avons déclenché le changement → pas de pause
      _autoPlayInProgress = false;
    } else {
      // Swipe manuel → pause 8s puis relance
      _pauseAutoplayTemporarily();
    }
  }

  @override
  Widget build(BuildContext context) {
    final donneesAsync = ref.watch(donneesAccueilProvider);
    final compteurs = ref.watch(compteursAccueilProvider);

    // Synchronisation : si la liste change, reset page + relance timer
    ref.listen(donneesAccueilProvider, (previous, next) {
      if (previous == null) return;
      final prevLen = previous.value?.prochainsEvenements.length ?? 0;
      final nextLen = next.value?.prochainsEvenements.length ?? 0;
      if (prevLen != nextLen) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _eventsCount = nextLen;
          if (_pageController.hasClients && nextLen > 0 && _currentEventPage >= nextLen) {
            _pageController.jumpToPage(0);
            setState(() => _currentEventPage = 0);
          }
          _startAutoplayIfNeeded();
        });
      }
    });

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: donneesAsync.when(
          skipLoadingOnReload: true,
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Erreur : $e')),
          data: (donnees) {
            // Démarre l'autoplay si le nombre d'événements a changé
            if (_eventsCount != donnees.prochainsEvenements.length) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted) return;
                _eventsCount = donnees.prochainsEvenements.length;
                _startAutoplayIfNeeded();
              });
            }

            return RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(donneesAccueilProvider);
                ref.invalidate(listeContactsProvider);
                await Future.delayed(const Duration(milliseconds: 300));
              },
              color: CouleursApp.bleuNuit,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding:
                    const EdgeInsets.only(bottom: EspacementsApp.navClearance),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _enTete(context),
                    _hero(context, donnees.prochainsEvenements),
                    _piliers(context, donnees),
                    _miniApps(context, compteurs),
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
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context) {
    final profil = ref.watch(profilActuelProvider).value;
    final date = DateTime.now();
    final dateStr =
        DateFormat('EEE. dd MMM. yyyy', 'fr_FR').format(date).toUpperCase();
    final prenom = (profil?.nomComplet.isNotEmpty ?? false)
        ? profil!.nomComplet.split(' ').first
        : 'Gana';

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
              AvatarCercle(nom: profil?.nomComplet ?? 'GF', taille: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dateStr,
                        style: TypographieApp.monoSm(CouleursApp.muted)),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: CouleursApp.success,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text('Hors ligne prêt',
                            style:
                                TypographieApp.labelSm(CouleursApp.success)),
                      ],
                    ),
                  ],
                ),
              ),
              _boutonIcone(Icons.search,
                  () => context.go(RouteurApp.recherche)),
              const SizedBox(width: 8),
              Consumer(
                builder: (context, ref, _) {
                  final nbUrgentes =
                      ref.watch(nombreNotifsUrgentesProvider).value ?? 0;
                  return _boutonIcone(
                    Icons.notifications_outlined,
                    () => context.go(RouteurApp.notifications),
                    badge: nbUrgentes > 0,
                  );
                },
              ),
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
  // HERO : carrousel horizontal d'événements
  // ───────────────────────────────────────────────
  Widget _hero(BuildContext context, List<Evenement> events) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  'PROCHAIN TEMPS FORT',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TypographieApp.labelSm(CouleursApp.muted)
                      .copyWith(letterSpacing: 1.2),
                ),
              ),
              const SizedBox(width: 8),
              if (events.length > 1) ...[
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: CouleursApp.vertElectrique,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 4),
                Text('${_currentEventPage + 1}/${events.length}',
                    style: TypographieApp.monoSm(CouleursApp.muted)),
              ],
            ],
          ),
          const SizedBox(height: 8),
          if (events.isEmpty)
            _carteSansEvenement(context)
          else ...[
            SizedBox(
              height: 250, // ✨ Fix overflow (était 250)
              child: PageView.builder(
                controller: _pageController,
                clipBehavior: Clip.none,
                itemCount: events.length,
                onPageChanged: _onPageChanged,
                itemBuilder: (_, i) => _carteEvenement(context, events[i]),
              ),
            ),
            if (events.length > 1) ...[
              const SizedBox(height: 12),
              _indicateursPage(events.length),
            ],
          ],
          const SizedBox(height: EspacementsApp.section),
        ],
      ),
    );
  }

  Widget _indicateursPage(int total) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final actif = i == _currentEventPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: actif ? 22 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: actif ? CouleursApp.bleuNuit : CouleursApp.outline,
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }

  Widget _carteEvenement(BuildContext context, Evenement event) {
    final date = DateFormat('dd MMM. yyyy', 'fr_FR')
        .format(event.dateDebut)
        .toUpperCase();
    final heureDebut = DateFormat('HH:mm').format(event.dateDebut);
    final heureFin = DateFormat('HH:mm').format(event.dateFin);

    return Container(
      padding: const EdgeInsets.all(14), // ✨ Réduit de 16 → 14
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
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: CouleursApp.vertElectrique,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  ),
                  child: Text(
                    'NETWORKING · PRO',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TypographieApp.labelSm(CouleursApp.onAccent)
                        .copyWith(fontSize: 9),
                  ),
                ),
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
          const SizedBox(height: 10),
          // ✨ Flexible : ceinture de sécurité si le texte dépasse
          Flexible(
            child: Text(event.titre,
                style: TypographieApp.headlineLg(CouleursApp.ivoire),
                maxLines: 2,
                overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(height: 4),
          Flexible(
            child: Text(event.description,
                style: TypographieApp.bodyMd(
                    CouleursApp.ivoire.withValues(alpha: 0.8)),
                maxLines: 2,
                overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(height: 10),
          const Divider(color: CouleursApp.primaryContainer, height: 1),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on,
                  size: 16, color: CouleursApp.vertElectrique),
              const SizedBox(width: 6),
              Expanded(
                child: Text(event.lieu,
                    style: TypographieApp.bodySm(CouleursApp.ivoire),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () =>
                    context.go('${RouteurApp.agendaDetail}/${event.id}'),
                style: TextButton.styleFrom(
                  backgroundColor: CouleursApp.vertElectrique,
                  foregroundColor: CouleursApp.onAccent,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  minimumSize: const Size(0, 32),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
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
  // PILIERS
  // ───────────────────────────────────────────────
  Widget _piliers(BuildContext context, DonneesAccueil donnees) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: EspacementsApp.pageMargin),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => context.go(RouteurApp.reseau),
              child: _carteReseau(donnees.nombreContacts),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () => context.go(RouteurApp.agenda),
              child: _carteAgenda(donnees),
            ),
          ),
        ],
      ),
    );
  }

  Widget _carteReseau(int count) {
    final contacts = ref.watch(listeContactsProvider).value ?? [];
    final top3 = contacts.take(3).toList();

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
              Expanded(
                child: Text(
                  'MON RÉSEAU',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                      .copyWith(letterSpacing: 0.6),
                ),
              ),
              const SizedBox(width: 4),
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
            child: Text('+${top3.length} récents',
                style: TypographieApp.labelSm(CouleursApp.onAccent)
                    .copyWith(fontSize: 10)),
          ),
          const SizedBox(height: 16),
          const Divider(color: CouleursApp.outline, height: 1),
          const SizedBox(height: 8),
          Row(
            children: [
              if (top3.isNotEmpty)
                SizedBox(
                  height: 24,
                  width: (top3.length * 16.0) + 8,
                  child: Stack(
                    children: [
                      for (int i = 0; i < top3.length; i++)
                        Positioned(
                          left: i * 16.0,
                          child: AvatarCercle(
                            nom: top3[i].nomComplet,
                            taille: 24,
                          ),
                        ),
                    ],
                  ),
                )
              else
                const SizedBox(height: 24),
              const Spacer(),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  'Explorer',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _carteAgenda(DonneesAccueil donnees) {
    final prochain = donnees.prochainEvenement;
    final texteProchain = prochain != null
        ? '${DateFormat('dd MMM.', 'fr_FR').format(prochain.dateDebut)} · ${prochain.titre}'
        : 'Aucun événement à venir';
    final moisStr = prochain != null
        ? DateFormat('MMM yyyy', 'fr_FR')
            .format(prochain.dateDebut)
            .toUpperCase()
        : DateFormat('MMM yyyy', 'fr_FR').format(DateTime.now()).toUpperCase();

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
              Expanded(
                child: Text(
                  'MON AGENDA',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                      .copyWith(letterSpacing: 0.6),
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.calendar_month,
                  size: 16, color: CouleursApp.bleuNuit),
            ],
          ),
          const SizedBox(height: 16),
          Text('${donnees.nombreEvenementsAVenir} à venir',
              style: TypographieApp.headlineLg(CouleursApp.bleuNuit)),
          Text(texteProchain,
              style: TypographieApp.bodySm(CouleursApp.muted),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 16),
          const Divider(color: CouleursApp.outline, height: 1),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  moisStr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TypographieApp.monoSm(CouleursApp.muted),
                ),
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  'Voir l\'agenda',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // MINI-APPS
  // ───────────────────────────────────────────────
  Widget _miniApps(BuildContext context, CompteursAccueil compteurs) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: EspacementsApp.pageMargin, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Mes mini-applications',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TypographieApp.titleMd(CouleursApp.bleuNuit),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'ACCÈS RAPIDE',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: TypographieApp.monoSm(CouleursApp.muted),
                ),
              ),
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
                sousTitre: 'Voir mon identité',
                fondIcone: CouleursApp.bleuNuit,
                onTap: () => context.go(RouteurApp.profil),
              ),
              _miniApp(
                icone: Icons.qr_code_scanner,
                titre: 'Scanner',
                sousTitre: 'Importer un contact',
                fondIcone: CouleursApp.vertElectrique,
                fond: CouleursApp.accentSoft,
                onTap: () => context.go(RouteurApp.scanner),
              ),
              _miniApp(
                icone: Icons.favorite_border,
                titre: 'Rencontres',
                sousTitre: compteurs.rencontresSemaine > 0
                    ? '${compteurs.rencontresSemaine} cette semaine'
                    : 'Aucune cette semaine',
                fondIcone: CouleursApp.primaryContainer,
                onTap: () => context.go(RouteurApp.rencontres),
              ),
              _miniApp(
                icone: Icons.schedule_send,
                titre: 'Suivis',
                sousTitre: compteurs.suivisEnAttente > 0
                    ? '${compteurs.suivisEnAttente} en attente'
                    : 'Aucun en attente',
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
  // JOURNAL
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
                onPressed: () => context.go(RouteurApp.rencontres),
                child: Text('Tout voir',
                    style: TypographieApp.labelSm(CouleursApp.muted)
                        .copyWith(decoration: TextDecoration.underline)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (activites.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: CouleursApp.surfaceCard,
                borderRadius: BorderRadius.circular(EspacementsApp.rMd),
                border: Border.all(color: CouleursApp.outline),
              ),
              child: Column(
                children: [
                  const Icon(Icons.inbox_outlined,
                      size: 32, color: CouleursApp.grisBleute),
                  const SizedBox(height: 8),
                  Text('Aucune activité récente',
                      style: TypographieApp.labelLg(CouleursApp.bleuNuit)),
                  const SizedBox(height: 4),
                  Text(
                    'Ajoutez un contact ou enregistrez une rencontre pour démarrer.',
                    textAlign: TextAlign.center,
                    style: TypographieApp.bodySm(CouleursApp.muted),
                  ),
                ],
              ),
            )
          else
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