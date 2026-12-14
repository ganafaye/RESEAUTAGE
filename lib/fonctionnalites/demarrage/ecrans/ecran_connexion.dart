import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';
import '../../profil/controleurs/controleur_profil.dart';

class EcranConnexion extends ConsumerStatefulWidget {
  const EcranConnexion({super.key});

  @override
  ConsumerState<EcranConnexion> createState() => _EcranConnexionState();
}

class _EcranConnexionState extends ConsumerState<EcranConnexion> {
  final _emailCtrl = TextEditingController();
  final _mdpCtrl = TextEditingController();
  bool _obscureMdp = true;
  bool _chargement = false;
  String? _erreur;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _mdpCtrl.dispose();
    super.dispose();
  }

  bool _emailValide(String email) {
    return RegExp(r'^[\w.-]+@[\w.-]+\.\w+$').hasMatch(email.trim());
  }

  Future<void> _seConnecter() async {
    setState(() => _erreur = null);

    final email = _emailCtrl.text.trim();
    final mdp = _mdpCtrl.text;

    if (email.isEmpty || mdp.isEmpty) {
      setState(() => _erreur = 'Renseignez votre email et mot de passe.');
      return;
    }
    if (!_emailValide(email)) {
      setState(() => _erreur = 'Format d\'email invalide.');
      return;
    }
    if (mdp.length < 8) {
      setState(() => _erreur = 'Le mot de passe doit faire au moins 8 caractères.');
      return;
    }

    setState(() => _chargement = true);
    try {
      final depot = ref.read(depotProfilProvider);
      final existe = await depot.emailExiste(email);

      if (!existe) {
        setState(() {
          _erreur = 'Aucun compte avec cet email. Créez-en un ci-dessous.';
          _chargement = false;
        });
        return;
      }

      // ✅ Connexion réussie (offline-first : profil local existe)
      if (mounted) context.go(RouteurApp.profil);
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
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: EspacementsApp.pageMargin,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _enTete(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _titre(),
                      const SizedBox(height: 8),
                      _sousTitre(),
                      const SizedBox(height: 24),
                      _carteFormulaire(context),
                      const SizedBox(height: 16),
                      _blocModeLocal(context),
                    ],
                  ),
                ),
              ),
              _lienInscription(context),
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
          onTap: () => context.go(RouteurApp.onboardingCommencer),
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
        const Spacer(),
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: CouleursApp.bleuNuit,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
          ),
          child: const Icon(Icons.hub_outlined,
              size: 16, color: CouleursApp.vertElectrique),
        ),
        const SizedBox(width: 8),
        Text(
          'RESEAUTAGE',
          style: TypographieApp.labelSm(CouleursApp.bleuNuit).copyWith(
            letterSpacing: 1.8,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: CouleursApp.accentSoft,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
          ),
          child: Text('Mode local',
              style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                  .copyWith(fontSize: 10)),
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // CONTENU
  // ───────────────────────────────────────────────
  Widget _titre() {
    return Text(
      'Bon retour\nsur RESEAUTAGE.',
      style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)
          .copyWith(height: 1.1),
    );
  }

  Widget _sousTitre() {
    return Text(
      'Retrouvez votre profil, vos contacts et votre mémoire relationnelle en toute confidentialité.',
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
            Text(
              'ACCÈS AU COMPTE',
              style: TypographieApp.surTitre(CouleursApp.muted)
                  .copyWith(letterSpacing: 1.5, fontSize: 10),
            ),
            const SizedBox(height: 16),
            _champ(
              label: 'Email',
              hint: 'gana.faye.demo@uadb.sn',
              icone: Icons.mail_outline,
              controller: _emailCtrl,
              keyboard: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            _champMdp(),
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
            const SizedBox(height: 16),
            _boutonSeConnecter(context),
          ],
        ),
      ),
    );
  }

  Widget _champ({
    required String label,
    required String hint,
    required IconData icone,
    required TextEditingController controller,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                .copyWith(fontSize: 11)),
        const SizedBox(height: 6),
        Container(
          height: 44,
          decoration: BoxDecoration(
            color: CouleursApp.surfaceSubtle,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            border: Border.all(color: CouleursApp.outline),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Icon(icone, size: 16, color: CouleursApp.grisBleute),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: keyboard,
                  style: TypographieApp.bodyMd(CouleursApp.bleuNuit),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _champMdp() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Mot de passe',
                style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                    .copyWith(fontSize: 11)),
            const Spacer(),
            Text('Oublié ?',
                style: TypographieApp.labelSm(CouleursApp.muted).copyWith(
                  fontSize: 10,
                  decoration: TextDecoration.underline,
                )),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 44,
          decoration: BoxDecoration(
            color: CouleursApp.surfaceSubtle,
            borderRadius: BorderRadius.circular(EspacementsApp.rXs),
            border: Border.all(color: CouleursApp.outline),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              const Icon(Icons.lock_outline,
                  size: 16, color: CouleursApp.grisBleute),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _mdpCtrl,
                  obscureText: _obscureMdp,
                  style: TypographieApp.bodyMd(CouleursApp.bleuNuit),
                  decoration: InputDecoration(
                    hintText: '••••••••',
                    hintStyle: TypographieApp.bodyMd(CouleursApp.grisBleute),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => _obscureMdp = !_obscureMdp),
                child: Icon(
                  _obscureMdp
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 16,
                  color: CouleursApp.grisBleute,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _boutonSeConnecter(BuildContext context) {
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
        height: 44,
        child: ElevatedButton(
          onPressed: _chargement ? null : _seConnecter,
          style: ElevatedButton.styleFrom(
            backgroundColor: CouleursApp.accent,
            foregroundColor: CouleursApp.onAccent,
            minimumSize: const Size(0, 44),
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
                    Text('Se connecter',
                        style: TypographieApp.labelLg(CouleursApp.onAccent)
                            .copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(width: 6),
                    const Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────
  // MODE LOCAL
  // ───────────────────────────────────────────────
  Widget _blocModeLocal(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: CouleursApp.surfaceSubtle,
        borderRadius: BorderRadius.circular(EspacementsApp.rXs),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 16, color: CouleursApp.muted),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Pas de connexion ? Utilisez l\'application localement sans compte.',
              style: TypographieApp.labelSm(CouleursApp.muted)
                  .copyWith(fontSize: 11, height: 1.4),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: () => context.go(RouteurApp.accueil),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: CouleursApp.bleuNuit,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: CouleursApp.blanc,
                borderRadius: BorderRadius.circular(EspacementsApp.rXs),
                border: Border.all(color: CouleursApp.bleuNuit, width: 1),
              ),
              child: Text('Ouvrir',
                  style: TypographieApp.labelSm(CouleursApp.bleuNuit)
                      .copyWith(fontSize: 11)),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────
  // LIEN INSCRIPTION
  // ───────────────────────────────────────────────
  Widget _lienInscription(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Pas encore de compte ?',
              style: TypographieApp.labelMd(CouleursApp.muted)),
          const SizedBox(width: 4),
          TextButton(
            onPressed: () => context.go(RouteurApp.inscription),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: CouleursApp.bleuNuit,
            ),
            child: Text('Ouvrir un compte',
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