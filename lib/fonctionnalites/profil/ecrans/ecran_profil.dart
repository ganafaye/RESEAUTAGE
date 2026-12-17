import 'package:drift/drift.dart' as drift;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:app_settings/app_settings.dart';

import '/services/service_notifications.dart';
import '../../../donnees/base_donnees.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../accueil/controleurs/controleur_accueil.dart';
import '../controleurs/controleur_profil.dart';

class EcranProfil extends ConsumerWidget {
  const EcranProfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profilAsync = ref.watch(profilActuelProvider);
    final ressourcesAsync = ref.watch(ressourcesProfilProvider);

    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        bottom: false,
        child: profilAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Erreur : $e')),
          data: (profil) {
            if (profil == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.only(
                left: EspacementsApp.pageMargin,
                right: EspacementsApp.pageMargin,
                top: 16,
                bottom: EspacementsApp.navClearance,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _entete(context, ref),
                  const SizedBox(height: 16),
                  _carteIdentite(context, ref, profil),
                  const SizedBox(height: 24),
                  ressourcesAsync.when(
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => Text('Erreur ressources : $e'),
                    data: (ressources) {
                      final competences = ressources
                          .where((r) => r.type == 'competence')
                          .toList();
                      final liens =
                          ressources.where((r) => r.type == 'lien').toList();
                      final pro = ressources
                          .where((r) =>
                              r.type != 'competence' && r.type != 'lien')
                          .toList();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _sectionCompetences(context, ref, profil, competences),
                          const SizedBox(height: 24),
                          _sectionLiens(context, ref, profil, liens),
                          const SizedBox(height: 24),
                          _sectionRessources(context, ref, profil, pro),
                        ],
                      );
                    },
                  ),
                ],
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
  Widget _entete(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('IDENTITÉ PROFESSIONNELLE',
                  style: TypographieApp.surTitre(CouleursApp.muted)
                      .copyWith(fontSize: 10, letterSpacing: 1.8)),
              const SizedBox(height: 4),
              Text('Mon profil',
                  style: TypographieApp.headlineLg(CouleursApp.bleuNuit)),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => context.go(RouteurApp.profilQr),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
              border: Border.all(color: CouleursApp.bleuNuit, width: 1),
            ),
            child: Row(
              children: [
                const Icon(Icons.visibility_outlined,
                    size: 12, color: CouleursApp.bleuNuit),
                const SizedBox(width: 4),
                Text('Aperçu',
                    style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                        .copyWith(fontSize: 11)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () => _ouvrirParametres(context, ref),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
              border: Border.all(color: CouleursApp.outline),
            ),
            child: const Icon(Icons.settings_outlined,
                size: 18, color: CouleursApp.bleuNuit),
          ),
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // BOTTOM SHEET PARAMÈTRES
  // ───────────────────────────────────────────────
  void _ouvrirParametres(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: CouleursApp.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(EspacementsApp.pageMargin),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: CouleursApp.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Paramètres',
                  style: TypographieApp.headlineMd(CouleursApp.bleuNuit)),
              const SizedBox(height: 16),

              // Partager QR
              _optionParametre(
                Icons.share_outlined,
                'Partager mon QR',
                'Montrer ma carte numérique',
                () {
                  Navigator.pop(ctx);
                  context.go(RouteurApp.profilQr);
                },
              ),

              // À propos
              _optionParametre(
                Icons.info_outline,
                'À propos',
                'RESEAUTAGE v1.0 · Master 2 SI',
                () {
                  Navigator.pop(ctx);
                  _showAPropos(context);
                },
              ),
              // ✨ Toggle données de démo
              _switchSeed(ctx, ref),
              _optionParametre(
  Icons.notifications_active_outlined,
  'Tester les notifications',
  'Vérifier que les permissions sont OK',
  () {
    Navigator.pop(ctx);
    _testerNotifications(context, ref);
  },
),

              // ✨ Réinitialiser l'app
              _optionParametre(
                Icons.delete_forever,
                'Réinitialiser l\'application',
                'Efface toutes les données (tests)',
                () {
                  Navigator.pop(ctx);
                  _confirmerReset(context, ref);
                },
                couleur: CouleursApp.corail,
              ),

              // Déconnexion
              _optionParametre(
                Icons.logout,
                'Se déconnecter',
                'Retourner à l\'écran d\'accueil',
                () {
                  Navigator.pop(ctx);
                  _confirmerDeconnexion(context);
                },
                couleur: CouleursApp.corail,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _optionParametre(
    IconData icone,
    String titre,
    String sousTitre,
    VoidCallback onTap, {
    Color? couleur,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
          side: const BorderSide(color: CouleursApp.outline),
        ),
        tileColor: CouleursApp.surfaceCard,
        leading: Icon(icone, color: couleur ?? CouleursApp.bleuNuit),
        title: Text(titre,
            style: TypographieApp.labelLg(couleur ?? CouleursApp.bleuNuit)),
        subtitle: Text(sousTitre,
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(fontSize: 10)),
        trailing: const Icon(Icons.arrow_forward_ios,
            size: 14, color: CouleursApp.muted),
        onTap: onTap,
      ),
    );
  }

  // ───────────────────────────────────────────────
  // SWITCH "DONNÉES DE DÉMO"
  // ───────────────────────────────────────────────
  Widget _switchSeed(BuildContext ctx, WidgetRef ref) {
    final prefs = ref.read(preferencesAppProvider);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SwitchListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
          side: const BorderSide(color: CouleursApp.outline),
        ),
        tileColor: CouleursApp.surfaceCard,
        secondary:
            const Icon(Icons.auto_awesome, color: CouleursApp.bleuNuit),
        title: Text('Données de démo',
            style: TypographieApp.labelLg(CouleursApp.bleuNuit)),
        subtitle: Text(
          prefs.seedDesactive
              ? 'Désactivées (base vide au démarrage)'
              : 'Ajoutées automatiquement si la base est vide',
          style: TypographieApp.labelSm(CouleursApp.muted)
              .copyWith(fontSize: 10),
        ),
        value: !prefs.seedDesactive,
        onChanged: (val) async {
          await prefs.setSeedDesactive(!val);
          // Force le rafraîchissement des données Accueil
          ref.invalidate(donneesAccueilProvider);
          if (ctx.mounted) Navigator.pop(ctx);
          if (ref.context.mounted) {
            ScaffoldMessenger.of(ref.context).showSnackBar(
              SnackBar(
                content: Text(val
                    ? '✅ Données de démo activées (relancez l\'app pour les voir)'
                    : '🚫 Données de démo désactivées'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
      ),
    );
  }

  // ───────────────────────────────────────────────
  // CONFIRMATION RESET
  // ───────────────────────────────────────────────
  void _confirmerReset(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Réinitialiser l\'application ?'),
        content: const Text(
          'Toutes les données seront effacées : profil, contacts, rencontres, événements, suivis, rappels. L\'application redémarrera sur l\'écran de bienvenue.\n\nCette action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);

              // Loading
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const Center(
                  child: CircularProgressIndicator(color: CouleursApp.ivoire),
                ),
              );

              try {
                await reinitialiserApp(ref);
                ref.invalidate(profilActuelProvider);
                ref.invalidate(ressourcesProfilProvider);
                ref.invalidate(donneesAccueilProvider);

                if (context.mounted) {
                  Navigator.pop(context); // Ferme loading
                  context.go(RouteurApp.splash);
                }
              } catch (e) {
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Erreur : $e')),
                  );
                }
              }
            },
            child: const Text('Réinitialiser',
                style: TextStyle(color: CouleursApp.corail)),
          ),
        ],
      ),
    );
  }

  void _testerNotifications(BuildContext context, WidgetRef ref) async {
  // 1. Vérifier les permissions
  final ok = await ServiceNotifications.instance.notificationsAutorisees();

  if (!context.mounted) return;

  if (!ok) {
    // Proposer d'aller dans les paramètres Android
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Notifications désactivées'),
        content: const Text(
          'Pour recevoir les rappels d\'événements, autorisez les notifications ET les alarmes exactes dans les paramètres de l\'application.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              // Ouvre les paramètres de l'app
              AppSettings.openAppSettings();
            },
            child: const Text('Ouvrir les paramètres'),
          ),
        ],
      ),
    );
    return;
  }

  // 2. Envoyer une notification de test
  await ServiceNotifications.instance.envoyerTest(
    id: 999999,
    titre: '🔔 Test RESEAUTAGE',
    corps:
        'Si vous voyez cette notification, les rappels fonctionnent !\n\nVous recevrez automatiquement des rappels progressifs pour vos événements : 2 jours, 1 jour, 1 heure, 30 min, 20 min, 15 min, 10 min, 5 min avant.',
  );

  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('📬 Notification test envoyée'),
      behavior: SnackBarBehavior.floating,
      backgroundColor: CouleursApp.bleuNuit,
    ),
  );
}

  void _showAPropos(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('À propos de RESEAUTAGE'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Version 1.0.0'),
            SizedBox(height: 8),
            Text('Assistant personnel de réseautage professionnel.'),
            SizedBox(height: 8),
            Text('Développé en Flutter · Offline-first'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _confirmerDeconnexion(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Se déconnecter ?'),
        content:
            const Text('Vos données locales resteront sur cet appareil.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.go(RouteurApp.bienvenue);
            },
            child: const Text('Se déconnecter',
                style: TextStyle(color: CouleursApp.corail)),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // CARTE IDENTITÉ
  // ───────────────────────────────────────────────
  Widget _carteIdentite(
      BuildContext context, WidgetRef ref, Profil profil) {
    return Container(
      padding: const EdgeInsets.all(EspacementsApp.gutterLg),
      decoration: BoxDecoration(
        color: CouleursApp.bleuNuit,
        borderRadius: BorderRadius.circular(EspacementsApp.rMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => _ouvrirEditionProfil(context, ref, profil),
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: CouleursApp.primaryContainer,
                    borderRadius: BorderRadius.circular(EspacementsApp.rSm),
                    border:
                        Border.all(color: CouleursApp.ivoire, width: 1.5),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: profil.avatarPath != null &&
                          File(profil.avatarPath!).existsSync()
                      ? Image.file(
                          File(profil.avatarPath!),
                          fit: BoxFit.cover,
                        )
                      : Align(
                          alignment: Alignment.center,
                          child: Text(
                            _initiales(profil.nomComplet),
                            style: TypographieApp.headlineMd(
                                CouleursApp.ivoire),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: CouleursApp.accent,
                        borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                      ),
                      child: Text(_extraireBadge(profil.titre),
                          style: TypographieApp.labelSm(CouleursApp.onAccent)
                              .copyWith(fontSize: 10, letterSpacing: 0.5)),
                    ),
                    const SizedBox(height: 6),
                    Text(profil.nomComplet,
                        style: TypographieApp.headlineMd(CouleursApp.ivoire)),
                    const SizedBox(height: 2),
                    Text(profil.titre,
                        style: TypographieApp.bodySm(
                            CouleursApp.ivoire.withValues(alpha: 0.85)),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text(profil.organisation,
                        style: TypographieApp.bodySm(
                            CouleursApp.vertElectrique)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(profil.bio,
              style: TypographieApp.bodySm(
                  CouleursApp.ivoire.withValues(alpha: 0.75))
                  .copyWith(height: 1.5)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _ouvrirEditionProfil(context, ref, profil),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: CouleursApp.ivoire,
                    side: const BorderSide(color: CouleursApp.ivoire),
                    minimumSize: const Size(0, 44),
                  ),
                  icon: const Icon(Icons.edit_outlined, size: 17),
                  label: const Text('Modifier'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => context.go(RouteurApp.profilQr),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CouleursApp.accent,
                    foregroundColor: CouleursApp.onAccent,
                    minimumSize: const Size(0, 44),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(EspacementsApp.rXs),
                    ),
                  ),
                  icon: const Icon(Icons.qr_code_2, size: 18),
                  label: Text(
                    'Partager QR',
                    style: TypographieApp.labelLg(CouleursApp.onAccent)
                        .copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // COMPÉTENCES
  // ───────────────────────────────────────────────
  void _ouvrirEditionProfil(
    BuildContext context,
    WidgetRef ref,
    Profil profil,
  ) {
    final nomCtrl = TextEditingController(text: profil.nomComplet);
    final titreCtrl = TextEditingController(text: profil.titre);
    final organisationCtrl =
        TextEditingController(text: profil.organisation);
    final emailCtrl = TextEditingController(text: profil.email);
    final telephoneCtrl =
        TextEditingController(text: profil.telephone);
    final localisationCtrl =
        TextEditingController(text: profil.localisation);
    final bioCtrl = TextEditingController(text: profil.bio);
    String? avatarPath = profil.avatarPath;
    final picker = ImagePicker();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: CouleursApp.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: EspacementsApp.pageMargin,
            right: EspacementsApp.pageMargin,
            top: 12,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: CouleursApp.outline,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Modifier mon profil',
                    style: TypographieApp.headlineMd(CouleursApp.bleuNuit),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        final image = await picker.pickImage(
                          source: ImageSource.gallery,
                          maxWidth: 1200,
                          imageQuality: 88,
                        );
                        if (image != null) {
                          setModalState(() => avatarPath = image.path);
                        }
                      },
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              color: CouleursApp.bleuNuit,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: CouleursApp.vertElectrique,
                                width: 3,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: avatarPath != null &&
                                    File(avatarPath!).existsSync()
                                ? Image.file(
                                    File(avatarPath!),
                                    fit: BoxFit.cover,
                                  )
                                : Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      _initiales(nomCtrl.text),
                                      style: TypographieApp.headlineMd(
                                        CouleursApp.ivoire,
                                      ),
                                    ),
                                  ),
                          ),
                          Positioned(
                            right: -2,
                            bottom: -2,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: CouleursApp.vertElectrique,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.photo_camera_outlined,
                                size: 17,
                                color: CouleursApp.bleuNuit,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _champModal(
                    label: 'Nom complet *',
                    hint: 'Votre nom',
                    controller: nomCtrl,
                  ),
                  const SizedBox(height: 12),
                  _champModal(
                    label: 'Titre professionnel',
                    hint: 'Ex. Ingénieur logiciel',
                    controller: titreCtrl,
                  ),
                  const SizedBox(height: 12),
                  _champModal(
                    label: 'Organisation',
                    hint: 'Ex. Université ou entreprise',
                    controller: organisationCtrl,
                  ),
                  const SizedBox(height: 12),
                  _champModal(
                    label: 'Email',
                    hint: 'nom@domaine.com',
                    controller: emailCtrl,
                    keyboard: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 12),
                  _champModal(
                    label: 'Téléphone',
                    hint: '+221 ...',
                    controller: telephoneCtrl,
                    keyboard: TextInputType.phone,
                  ),
                  const SizedBox(height: 12),
                  _champModal(
                    label: 'Localisation',
                    hint: 'Ex. Dakar, Sénégal',
                    controller: localisationCtrl,
                  ),
                  const SizedBox(height: 12),
                  _champModal(
                    label: 'Biographie',
                    hint: 'Présentez-vous en quelques lignes',
                    controller: bioCtrl,
                    keyboard: TextInputType.multiline,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () async {
                        final nom = nomCtrl.text.trim();
                        if (nom.isEmpty) {
                          _snack(ctx, 'Le nom est obligatoire');
                          return;
                        }
                        final email = emailCtrl.text.trim();
                        if (email.isNotEmpty &&
                            !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                .hasMatch(email)) {
                          _snack(ctx, 'Adresse email invalide');
                          return;
                        }

                        await ref.read(depotProfilProvider).mettreAJour(
                              profil.copyWith(
                                nomComplet: nom,
                                titre: titreCtrl.text.trim(),
                                organisation: organisationCtrl.text.trim(),
                                email: email,
                                telephone: telephoneCtrl.text.trim(),
                                localisation: localisationCtrl.text.trim(),
                                bio: bioCtrl.text.trim(),
                                avatarPath: drift.Value(avatarPath),
                                modifieLe: DateTime.now(),
                              ),
                            );

                        if (ctx.mounted) {
                          Navigator.pop(ctx);
                          _snack(context, 'Profil mis à jour');
                          ref.invalidate(profilActuelProvider);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CouleursApp.accent,
                        foregroundColor: CouleursApp.onAccent,
                      ),
                      child: Text(
                        'Enregistrer le profil',
                        style: TypographieApp.labelLg(CouleursApp.onAccent)
                            .copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionCompetences(BuildContext context, WidgetRef ref,
      Profil profil, List<Ressource> competences) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titreSection(
          context,
          'Compétences clés',
          competences.isEmpty ? '+ Ajouter' : 'Modifier',
          onAction: () => _ouvrirFormulaireRessource(
            context,
            ref,
            profil,
            type: 'competence',
            existante: null,
          ),
        ),
        const SizedBox(height: 8),
        if (competences.isEmpty)
          _emptyInline('Aucune compétence. Appuyez sur "+ Ajouter".')
        else
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: competences.map((c) {
              return GestureDetector(
                onLongPress: () => _ouvrirFormulaireRessource(
                  context,
                  ref,
                  profil,
                  type: 'competence',
                  existante: c,
                ),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: CouleursApp.surfaceCard,
                    borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                    border: Border.all(color: CouleursApp.outline),
                  ),
                  child: Text(c.titre,
                      style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                          .copyWith(fontSize: 11)),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // LIENS
  // ───────────────────────────────────────────────
  Widget _sectionLiens(BuildContext context, WidgetRef ref, Profil profil,
      List<Ressource> liens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titreSection(
          context,
          'Réseaux & liens',
          '+ Ajouter',
          onAction: () => _ouvrirFormulaireRessource(
            context,
            ref,
            profil,
            type: 'lien',
            existante: null,
          ),
        ),
        const SizedBox(height: 8),
        if (liens.isEmpty)
          _emptyInline('Aucun lien. Appuyez sur "+ Ajouter".')
        else
          Container(
            decoration: BoxDecoration(
              color: CouleursApp.surfaceCard,
              borderRadius: BorderRadius.circular(EspacementsApp.rSm),
              border: Border.all(color: CouleursApp.outline),
            ),
            child: Column(
              children: [
                for (int i = 0; i < liens.length; i++) ...[
                  _ligneLien(context, ref, profil, liens[i]),
                  if (i < liens.length - 1)
                    const Divider(height: 1, color: CouleursApp.outline),
                ],
              ],
            ),
          ),
      ],
    );
  }

  Widget _ligneLien(
      BuildContext context, WidgetRef ref, Profil profil, Ressource lien) {
    return InkWell(
      onTap: () {
        if (lien.description.isEmpty) {
          _snack(context, 'Aucune URL renseignée');
          return;
        }
        _launchUrl(context, lien.description);
      },
      onLongPress: () => _ouvrirFormulaireRessource(
        context,
        ref,
        profil,
        type: 'lien',
        existante: lien,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            Icon(_iconeLien(lien.titre),
                size: 16, color: CouleursApp.grisBleute),
            const SizedBox(width: 10),
            Expanded(
              child: Text(lien.titre,
                  style: TypographieApp.labelMd(CouleursApp.bleuNuit)),
            ),
            Flexible(
              flex: 2,
              child: Text(lien.description,
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TypographieApp.labelSm(CouleursApp.muted)
                      .copyWith(fontSize: 10)),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.open_in_new,
                size: 12, color: CouleursApp.grisBleute),
          ],
        ),
      ),
    );
  }

  IconData _iconeLien(String titre) {
    final t = titre.toLowerCase();
    if (t.contains('linkedin')) return Icons.business_center_outlined;
    if (t.contains('github')) return Icons.code;
    if (t.contains('x') || t.contains('instagram')) return Icons.public;
    return Icons.link;
  }

  // ───────────────────────────────────────────────
  // RESSOURCES PRO
  // ───────────────────────────────────────────────
  Widget _sectionRessources(BuildContext context, WidgetRef ref,
      Profil profil, List<Ressource> ressources) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titreSection(
          context,
          'Ressources professionnelles',
          '+ Ajouter',
          onAction: () => _ouvrirFormulaireRessource(
            context,
            ref,
            profil,
            type: 'cv',
            existante: null,
          ),
        ),
        const SizedBox(height: 8),
        if (ressources.isEmpty)
          _emptyInline('Aucune ressource. Appuyez sur "+ Ajouter".')
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.7,
            ),
            itemCount: ressources.length,
            itemBuilder: (context, i) =>
                _carteRessource(context, ref, profil, ressources[i]),
          ),
      ],
    );
  }

  Widget _carteRessource(
      BuildContext context, WidgetRef ref, Profil profil, Ressource r) {
    return InkWell(
      onTap: () {
        if (r.url != null && r.url!.isNotEmpty) {
          _launchUrl(context, r.url!);
        } else if (r.cheminFichier != null && r.cheminFichier!.isNotEmpty) {
          _snack(context, 'Fichier local : ${r.cheminFichier}');
        } else {
          _snack(context, 'Aucun fichier ou URL associé');
        }
      },
      onLongPress: () => _ouvrirFormulaireRessource(
        context,
        ref,
        profil,
        type: r.type,
        existante: r,
      ),
      borderRadius: BorderRadius.circular(EspacementsApp.rSm),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rSm),
          border: Border.all(color: CouleursApp.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(_iconeRessource(r.type),
                size: 18, color: CouleursApp.bleuNuit),
            const SizedBox(height: 6),
            Text(r.titre,
                style: TypographieApp.labelMd(CouleursApp.bleuNuit)
                    .copyWith(fontWeight: FontWeight.w700),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(r.description,
                style: TypographieApp.labelSm(CouleursApp.muted)
                    .copyWith(fontSize: 10),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  IconData _iconeRessource(String type) {
    switch (type) {
      case 'cv':
        return Icons.description_outlined;
      case 'portfolio':
        return Icons.folder_outlined;
      case 'projet':
        return Icons.science_outlined;
      case 'certification':
        return Icons.workspace_premium_outlined;
      default:
        return Icons.insert_drive_file_outlined;
    }
  }

  // ───────────────────────────────────────────────
  // FORMULAIRE AJOUT / ÉDITION DE RESSOURCE
  // ───────────────────────────────────────────────
  void _ouvrirFormulaireRessource(
    BuildContext context,
    WidgetRef ref,
    Profil profil, {
    required String type,
    required Ressource? existante,
  }) {
    final estEdition = existante != null;
    final titreCtrl = TextEditingController(text: existante?.titre ?? '');
    final descCtrl =
        TextEditingController(text: existante?.description ?? '');
    final urlCtrl = TextEditingController(text: existante?.url ?? '');

    String typeActif = existante?.type ?? type;
    final typesRessource = ['cv', 'portfolio', 'projet', 'certification'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: CouleursApp.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final besoinDesc = type != 'competence';
          final besoinUrl = type != 'competence';
          final choixTypeRessource =
              type != 'competence' && type != 'lien';

          return Padding(
            padding: EdgeInsets.only(
              left: EspacementsApp.pageMargin,
              right: EspacementsApp.pageMargin,
              top: 12,
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
            ),
            child: SafeArea(
              top: false,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: CouleursApp.outline,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            estEdition
                                ? 'Modifier ${_labelType(type)}'
                                : 'Ajouter ${_labelType(type)}',
                            style: TypographieApp.headlineMd(
                                CouleursApp.bleuNuit),
                          ),
                        ),
                        if (estEdition)
                          IconButton(
                            onPressed: () => _confirmerSuppressionRessource(
                              ctx,
                              ref,
                              existante,
                            ),
                            icon: const Icon(Icons.delete_outline),
                            color: CouleursApp.corail,
                            tooltip: 'Supprimer',
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _champModal(
                      label: type == 'competence'
                          ? 'Compétence *'
                          : 'Titre *',
                      hint: type == 'competence'
                          ? 'Ex. Flutter, Python...'
                          : 'Ex. LinkedIn, CV PDF...',
                      controller: titreCtrl,
                    ),
                    const SizedBox(height: 12),
                    if (choixTypeRessource) ...[
                      Text('Type',
                          style: TypographieApp.labelSm(CouleursApp.muted)
                              .copyWith(fontSize: 10)),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: typesRessource.map((t) {
                          final actif = typeActif == t;
                          return GestureDetector(
                            onTap: () =>
                                setModalState(() => typeActif = t),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: actif
                                    ? CouleursApp.bleuNuit
                                    : CouleursApp.surfaceSubtle,
                                borderRadius: BorderRadius.circular(
                                    EspacementsApp.rFull),
                              ),
                              child: Text(_labelType(t),
                                  style: TypographieApp.labelSm(actif
                                      ? CouleursApp.ivoire
                                      : CouleursApp.muted)),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (besoinDesc)
                      _champModal(
                        label: type == 'lien'
                            ? 'URL *'
                            : 'Description',
                        hint: type == 'lien'
                            ? 'https://linkedin.com/in/...'
                            : 'Ex. Mise à jour déc. 2026',
                        controller: type == 'lien' ? urlCtrl : descCtrl,
                        keyboard: type == 'lien'
                            ? TextInputType.url
                            : TextInputType.text,
                      ),
                    if (type != 'lien' && besoinUrl) ...[
                      const SizedBox(height: 12),
                      _champModal(
                        label: 'URL (optionnel)',
                        hint: 'https://...',
                        controller: urlCtrl,
                        keyboard: TextInputType.url,
                      ),
                    ],
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () async {
                          final titre = titreCtrl.text.trim();
                          if (titre.isEmpty) {
                            _snack(ctx, 'Le titre est obligatoire');
                            return;
                          }
                          if (type == 'lien' && urlCtrl.text.trim().isEmpty) {
                            _snack(ctx, 'L\'URL est obligatoire pour un lien');
                            return;
                          }

                          final depot = ref.read(depotProfilProvider);

                          if (estEdition) {
                            await depot.mettreAJourRessource(
                              existante.copyWith(
                                titre: titre,
                                description: descCtrl.text.trim(),
                                url: drift.Value(
                                  urlCtrl.text.trim().isEmpty
                                      ? null
                                      : urlCtrl.text.trim(),
                                ),
                                type: typeActif,
                              ),
                            );
                          } else {
                            await depot.ajouterRessource(
                              RessourcesCompanion.insert(
                                profilId: profil.id,
                                titre: titre,
                                type: typeActif,
                                description: drift.Value(
                                    descCtrl.text.trim()),
                                url: drift.Value(
                                  urlCtrl.text.trim().isEmpty
                                      ? null
                                      : urlCtrl.text.trim(),
                                ),
                              ),
                            );
                          }

                          if (ctx.mounted) {
                            Navigator.pop(ctx);
                            _snack(
                                context,
                                estEdition
                                    ? '${_labelType(typeActif)} mis à jour'
                                    : '${_labelType(typeActif)} ajouté');
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CouleursApp.accent,
                          foregroundColor: CouleursApp.onAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                EspacementsApp.rSm),
                            side: const BorderSide(
                                color: CouleursApp.bleuNuit, width: 1.5),
                          ),
                        ),
                        child: Text(
                          estEdition ? 'Mettre à jour' : 'Ajouter',
                          style: TypographieApp.labelLg(CouleursApp.onAccent)
                              .copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _confirmerSuppressionRessource(
      BuildContext ctx, WidgetRef ref, Ressource existante) {
    showDialog(
      context: ctx,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rMd)),
        title: const Text('Supprimer ?'),
        content: Text(
            '"${existante.titre}" sera définitivement supprimé de votre profil.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () async {
              await ref
                  .read(depotProfilProvider)
                  .supprimerRessource(existante.id);
              if (dialogCtx.mounted) Navigator.pop(dialogCtx);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Supprimer',
                style: TextStyle(color: CouleursApp.corail)),
          ),
        ],
      ),
    );
  }

  Widget _champModal({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TypographieApp.labelSm(CouleursApp.muted)
                .copyWith(fontSize: 10)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: keyboard,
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

  String _labelType(String type) {
    switch (type) {
      case 'competence':
        return 'compétence';
      case 'lien':
        return 'lien';
      case 'cv':
        return 'CV';
      case 'portfolio':
        return 'portfolio';
      case 'projet':
        return 'projet';
      case 'certification':
        return 'certification';
      default:
        return 'élément';
    }
  }

  // ───────────────────────────────────────────────
  // HELPERS
  // ───────────────────────────────────────────────
  Widget _titreSection(BuildContext context, String titre, String action,
      {VoidCallback? onAction}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(titre, style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            foregroundColor: CouleursApp.muted,
          ),
          child: Text(action,
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(fontSize: 11, decoration: TextDecoration.underline)),
        ),
      ],
    );
  }

  Widget _emptyInline(String message) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceSubtle,
        borderRadius: BorderRadius.circular(EspacementsApp.rSm),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 14, color: CouleursApp.muted),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message,
                style: TypographieApp.labelSm(CouleursApp.muted)
                    .copyWith(fontSize: 11)),
          ),
        ],
      ),
    );
  }

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _launchUrl(BuildContext context, String url) async {
    String finalUrl = url.trim();
    if (!finalUrl.startsWith('http://') && !finalUrl.startsWith('https://')) {
      finalUrl = 'https://$finalUrl';
    }
    try {
      final uri = Uri.parse(finalUrl);
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && context.mounted) {
        _snack(context, 'Impossible d\'ouvrir $finalUrl');
      }
    } catch (_) {
      if (context.mounted) _snack(context, 'URL invalide : $url');
    }
  }

  String _extraireBadge(String titre) {
    final t = titre.toLowerCase();
    final patterns = {
      RegExp(r'master\s*2'): 'MASTER 2',
      RegExp(r'master\s*1'): 'MASTER 1',
      RegExp(r'licence\s*3'): 'LICENCE 3',
      RegExp(r'licence\s*2'): 'LICENCE 2',
      RegExp(r'licence'): 'LICENCE',
      RegExp(r'doctorat'): 'DOCTORAT',
      RegExp(r'ingénieur'): 'INGÉNIEUR',
      RegExp(r'étudiant'): 'ÉTUDIANT',
    };
    for (final e in patterns.entries) {
      if (e.key.hasMatch(t)) {
        if ((e.value.contains('MASTER')) &&
            t.contains('systèmes') &&
            t.contains('information')) {
          return '${e.value} SI';
        }
        return e.value;
      }
    }
    if (titre.length <= 20) return titre.toUpperCase();
    return '${titre.substring(0, 17).toUpperCase()}…';
  }

  String _initiales(String nom) {
    final parties = nom
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parties.isEmpty) return '?';
    if (parties.length == 1) return parties[0].toUpperCase();
    return (parties[0][0] + parties[1][0]).toUpperCase();
  }
}