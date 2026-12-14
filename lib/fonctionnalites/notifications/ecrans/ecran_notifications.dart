import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../donnees/depots/depot_notifications.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../controleurs/controleur_notifications.dart';

class EcranNotifications extends ConsumerWidget {
  const EcranNotifications({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifsAsync = ref.watch(notificationsProvider);
    final filtre = ref.watch(filtreNotifsProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _enTete(context),
            _filtres(ref, filtre),
            Expanded(
              child: notifsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Erreur : $e')),
                data: (notifs) {
                  final filtrees = filtre == 'urgent'
                      ? notifs.where((n) => n.priorite == 'urgent').toList()
                      : notifs;
                  if (filtrees.isEmpty) return _etatVide(filtre);
                  return RefreshIndicator(
                    onRefresh: () =>
                        ref.refresh(notificationsProvider.future),
                    color: CouleursApp.bleuNuit,
                    child: ListView.separated(
                      padding: const EdgeInsets.only(
                        left: EspacementsApp.pageMargin,
                        right: EspacementsApp.pageMargin,
                        top: 8,
                        bottom: EspacementsApp.navClearance,
                      ),
                      itemCount: filtrees.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) =>
                          _carteNotif(context, filtrees[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        EspacementsApp.pageMargin,
        16,
        EspacementsApp.pageMargin,
        8,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.go(RouteurApp.accueil),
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
          const SizedBox(width: 12),
          Text('Notifications',
              style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // FILTRES
  // ───────────────────────────────────────────────
  Widget _filtres(WidgetRef ref, String actif) {
    final filtres = [('tout', 'Tout'), ('urgent', 'Urgent')];
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: EspacementsApp.pageMargin,
        vertical: 8,
      ),
      child: Row(
        children: filtres.map((f) {
          final estActif = actif == f.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () =>
                  ref.read(filtreNotifsProvider.notifier).state = f.$1,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: estActif
                      ? CouleursApp.bleuNuit
                      : CouleursApp.surfaceSubtle,
                  borderRadius: BorderRadius.circular(EspacementsApp.rFull),
                ),
                child: Text(
                  f.$2,
                  style: TypographieApp.labelSm(
                    estActif ? CouleursApp.ivoire : CouleursApp.muted,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // ÉTAT VIDE
  // ───────────────────────────────────────────────
  Widget _etatVide(String filtre) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(EspacementsApp.gutterXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: CouleursApp.accentSoft,
                borderRadius: BorderRadius.circular(EspacementsApp.rLg),
              ),
              child: const Icon(Icons.notifications_none,
                  size: 32, color: CouleursApp.bleuNuit),
            ),
            const SizedBox(height: EspacementsApp.gutterLg),
            Text(
              filtre == 'urgent'
                  ? 'Aucune alerte urgente. 🎉'
                  : 'Aucune notification.',
              textAlign: TextAlign.center,
              style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // CARTE NOTIFICATION
  // ───────────────────────────────────────────────
  Widget _carteNotif(BuildContext context, NotificationApp notif) {
    final (icone, couleurFond, couleurIcone) = switch (notif.type) {
      'suivi' => (Icons.schedule_send, CouleursApp.coralSoft, CouleursApp.corail),
      'evenement' => (
          Icons.event,
          CouleursApp.accentSoft,
          CouleursApp.bleuNuit
        ),
      'contact' => (
          Icons.person_add_alt_1,
          CouleursApp.surfaceSubtle,
          CouleursApp.bleuNuit
        ),
      _ => (Icons.info_outline, CouleursApp.surfaceSubtle, CouleursApp.muted),
    };

    return GestureDetector(
      onTap: () {
        if (notif.type == 'suivi') {
          context.go('${RouteurApp.detailContact}/${notif.cibleId}');
        } else if (notif.type == 'evenement') {
          context.go('${RouteurApp.agendaDetail}/${notif.cibleId}');
        } else if (notif.type == 'contact') {
          context.go('${RouteurApp.detailContact}/${notif.cibleId}');
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(
            color: notif.priorite == 'urgent'
                ? CouleursApp.corail
                : CouleursApp.outline,
            width: notif.priorite == 'urgent' ? 1.5 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: couleurFond,
                borderRadius: BorderRadius.circular(EspacementsApp.rSm),
              ),
              child: Icon(icone, size: 20, color: couleurIcone),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notif.titre,
                          style: TypographieApp.labelMd(CouleursApp.bleuNuit)
                              .copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      if (notif.priorite == 'urgent')
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: CouleursApp.corail,
                            borderRadius:
                                BorderRadius.circular(EspacementsApp.rXs),
                          ),
                          child: Text(
                            'URGENT',
                            style: TypographieApp.labelSm(CouleursApp.blanc)
                                .copyWith(fontSize: 8),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notif.message,
                    style: TypographieApp.bodySm(CouleursApp.muted),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('dd MMM yyyy', 'fr_FR').format(notif.date),
                    style: TypographieApp.labelSm(CouleursApp.grisBleute)
                        .copyWith(fontSize: 10),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}