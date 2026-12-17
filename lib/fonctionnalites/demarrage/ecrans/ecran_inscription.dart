import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../../noyau/services/preferences_app.dart';
import '../../profil/controleurs/controleur_profil.dart';

class EcranInscription extends ConsumerStatefulWidget {
  const EcranInscription({super.key});

  @override
  ConsumerState<EcranInscription> createState() => _EcranInscriptionState();
}

class _EcranInscriptionState extends ConsumerState<EcranInscription> {
  final _nomCtrl = TextEditingController();
  final _titreCtrl = TextEditingController();
  final _orgCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  bool _chargement = false;
  String? _erreur;

  @override
  void dispose() {
    _nomCtrl.dispose();
    _titreCtrl.dispose();
    _orgCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  bool _emailValide(String email) {
    return RegExp(r'^[\w.-]+@[\w.-]+\.\w+$').hasMatch(email.trim());
  }

  Future<void> _creerCompte() async {
    setState(() => _erreur = null);

    final nom = _nomCtrl.text.trim();
    final titre = _titreCtrl.text.trim();
    final org = _orgCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    // Validations
    if (nom.isEmpty || email.isEmpty) {
      setState(() => _erreur = 'Nom et email sont obligatoires.');
      return;
    }
    if (nom.length < 3) {
      setState(() => _erreur = 'Le nom doit faire au moins 3 caractères.');
      return;
    }
    if (!_emailValide(email)) {
      setState(() => _erreur = 'Format d\'email invalide.');
      return;
    }
    setState(() => _chargement = true);
    try {
      final depot = ref.read(depotProfilProvider);
      await depot.mettreAJourInfosProfil(
        nomComplet: nom,
        titre: titre.isEmpty ? 'Professionnel' : titre,
        organisation: org.isEmpty ? 'Indépendant' : org,
        email: email,
      );
      await ref.read(preferencesAppProvider).marquerOnboardingVu();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Bienvenue $nom ! Votre profil est prêt.'),
            backgroundColor:CouleursApp.bleuNuit,
            behavior: SnackBarBehavior.floating,
          ),
        );
        context.go(RouteurApp.profil);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _erreur = 'Erreur : $e';
          _chargement = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CouleursApp.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: EspacementsApp.pageMargin,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _enTete(context),
              const SizedBox(height: 32),
              _titre(),
              const SizedBox(height: 8),
              _sousTitre(),
              const SizedBox(height: 24),
              _carteFormulaire(context),
              const SizedBox(height: 20),
              _lienConnexion(context),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // EN-TÊTE
  // ───────────────────────────────────────────────
  Widget _enTete(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.go(RouteurApp.connexion),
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
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: CouleursApp.accentSoft,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            border: Border.all(color: CouleursApp.vertElectrique, width: 1),
          ),
          child: Text(          'CONFIGURATION DU PROFIL',
              style: TypographieApp.labelSm(CouleursApp.bleuNuit).copyWith(
                letterSpacing: 1,
                fontSize: 9,
              )),
        ),
        const Spacer(),
        TextButton(
          onPressed: () => context.go(RouteurApp.accueil),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            foregroundColor: CouleursApp.muted,
          ),
          child: Text('Passer',
              style: TypographieApp.labelMd(CouleursApp.muted)),
        ),
      ],
    );
  }

  Widget _titre() {
    return Text(
      'Configurer votre\nidentité RESEAUTAGE.',
      style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)
          .copyWith(height: 1.1),
    );
  }

  Widget _sousTitre() {
    return Text(
      'Vos données sont enregistrées localement sur cet appareil.',
      style: TypographieApp.bodyLg(CouleursApp.muted).copyWith(height: 1.4),
    );
  }

  // ───────────────────────────────────────────────
  // FORMULAIRE
  // ───────────────────────────────────────────────
  Widget _carteFormulaire(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 4, bottom: 4),
      child: Container(
        padding: const EdgeInsets.all(EspacementsApp.gutterLg),
        decoration: BoxDecoration(
          color: CouleursApp.surfaceCard,
          borderRadius: BorderRadius.circular(EspacementsApp.rMd),
          border: Border.all(color: CouleursApp.bleuNuit, width: 2),
          boxShadow: const [
            BoxShadow(
              color: CouleursApp.bleuNuit,
              offset: Offset(4, 4),
              blurRadius: 0,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _champ('Nom complet *', 'Gana FAYE', _nomCtrl),
            const SizedBox(height: 12),
            _champ('Titre professionnel', 'Master 2 Systèmes d\'Information',
                _titreCtrl),
            const SizedBox(height: 12),
            _champ('Établissement / Organisation',
                'Université Alioune Diop de Bambey', _orgCtrl),
            const SizedBox(height: 12),
            _champ('Email *', 'gana.faye@uadb.sn', _emailCtrl,
                keyboard: TextInputType.emailAddress),
            if (_erreur != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: CouleursApp.coralSoft,
                  borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                  border: Border.all(color: CouleursApp.corail),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline,
                        size: 14, color: CouleursApp.corail),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(_erreur!,
                          style: TypographieApp.labelSm(CouleursApp.onCoralSoft)
                              .copyWith(fontSize: 11)),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            _boutonOuvrirCompte(context),
          ],
        ),
      ),
    );
  }

  Widget _champ(
    String label,
    String hint,
    TextEditingController controller, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                .copyWith(fontSize: 11)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboard,
          textInputAction: TextInputAction.next,
          style: TypographieApp.bodyMd(CouleursApp.bleuNuit),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
            filled: true,
            fillColor: CouleursApp.surfaceCard,
            isDense: false,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(EspacementsApp.rSm),
              borderSide: const BorderSide(
                color: CouleursApp.outline,
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(EspacementsApp.rSm),
              borderSide: const BorderSide(
                color: CouleursApp.outline,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(EspacementsApp.rSm),
              borderSide: const BorderSide(
                color: CouleursApp.bleuNuit,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _boutonOuvrirCompte(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(EspacementsApp.rXs),
        boxShadow: const [
          BoxShadow(
            color: CouleursApp.bleuNuit,
            offset: Offset(3, 3),
            blurRadius: 0,
            spreadRadius: 0,
          ),
        ],
      ),
      child: SizedBox(
        height: 48,
        child: ElevatedButton(
          onPressed: _chargement ? null : _creerCompte,
          style: ElevatedButton.styleFrom(
            backgroundColor: CouleursApp.accent,
            foregroundColor: CouleursApp.onAccent,
            minimumSize: const Size(0, 48),
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
              side: BorderSide(color: CouleursApp.bleuNuit, width: 1.5),
            ),
          ),
          child: _chargement
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: CouleursApp.bleuNuit),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Configurer mon profil',
                        style: TypographieApp.labelLg(CouleursApp.onAccent)
                            .copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(width: 6),
                    const Icon(Icons.check_circle_outline, size: 16),
                  ],
                ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // LIEN CONNEXION
  // ───────────────────────────────────────────────
  Widget _lienConnexion(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Profil déjà configuré ?',
              style: TypographieApp.labelMd(CouleursApp.muted)),
          const SizedBox(width: 4),
          TextButton(
            onPressed: () => context.go(RouteurApp.connexion),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: CouleursApp.bleuNuit,
            ),
            child: Text('Ouvrir',
                style: TypographieApp.labelMd(CouleursApp.bleuNuit).copyWith(
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.underline,
                )),
          ),
        ],
      ),
    );
  }
}