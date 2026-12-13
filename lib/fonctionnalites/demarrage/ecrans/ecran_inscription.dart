import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../noyau/navigation/routeur_app.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';

class EcranInscription extends StatelessWidget {
  const EcranInscription({super.key});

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
  // EN-TÊTE : retour + badge + passer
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
            child: const Icon(
              Icons.arrow_back,
              size: 16,
              color: CouleursApp.bleuNuit,
            ),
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
          child: Text(
            'OUVERTURE DE COMPTE',
            style: TypographieApp.labelSm(CouleursApp.bleuNuit).copyWith(
              letterSpacing: 1,
              fontSize: 9,
            ),
          ),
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
          child: Text(
            'Passer',
            style: TypographieApp.labelMd(CouleursApp.muted),
          ),
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────
  // CONTENU
  // ───────────────────────────────────────────────
  Widget _titre() {
    return Text(
      'Créer votre\nidentité RESEAUTAGE.',
      style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)
          .copyWith(height: 1.1),
    );
  }

  Widget _sousTitre() {
    return Text(
      'Vos données sont enregistrées localement dès le départ et restent privées par défaut.',
      style: TypographieApp.bodyLg(CouleursApp.muted).copyWith(height: 1.4),
    );
  }

  // ───────────────────────────────────────────────
  // CARTE FORMULAIRE (fond blanc + bordure + ombre dure)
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
            _champ(
              label: 'Nom complet',
              hint: 'Gana FAYE',
              icone: Icons.person_outline,
            ),
            const SizedBox(height: 12),
            _champ(
              label: 'Titre professionnel',
              hint: 'Étudiant en Master 2 Systèmes d\'Information',
              icone: Icons.work_outline,
            ),
            const SizedBox(height: 12),
            _champ(
              label: 'Établissement / Organisation',
              hint: 'Université Alioune Diop de Bambey',
              icone: Icons.school_outlined,
            ),
            const SizedBox(height: 12),
            _champ(
              label: 'Email (démo)',
              hint: 'gana.faye.demo@uadb.sn',
              icone: Icons.mail_outline,
            ),
            const SizedBox(height: 12),
            _champ(
              label: 'Mot de passe',
              hint: 'Minimum 8 caractères',
              icone: Icons.lock_outline,
              suffixe: Icons.visibility_outlined,
              obscure: true,
            ),
            const SizedBox(height: 20),
            _boutonOuvrirCompte(context),
          ],
        ),
      ),
    );
  }

  Widget _champ({
    required String label,
    required String hint,
    required IconData icone,
    IconData? suffixe,
    bool obscure = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TypographieApp.labelSm(CouleursApp.bleuNuit)
              .copyWith(fontSize: 11),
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
              Icon(icone, size: 16, color: CouleursApp.grisBleute),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  obscureText: obscure,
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
              if (suffixe != null)
                Icon(suffixe, size: 16, color: CouleursApp.grisBleute),
            ],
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
          onPressed: () => context.go(RouteurApp.profil),
          style: ElevatedButton.styleFrom(
            backgroundColor: CouleursApp.accent,
            foregroundColor: CouleursApp.onAccent,
            minimumSize: const Size(0, 48),
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(EspacementsApp.rXs),
              side: const BorderSide(color: CouleursApp.bleuNuit, width: 1.5),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Ouvrir mon compte',
                style: TypographieApp.labelLg(CouleursApp.onAccent)
                    .copyWith(fontWeight: FontWeight.w700),
              ),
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
          Text(
            'Déjà un compte ?',
            style: TypographieApp.labelMd(CouleursApp.muted),
          ),
          const SizedBox(width: 4),
          TextButton(
            onPressed: () => context.go(RouteurApp.connexion),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: CouleursApp.bleuNuit,
            ),
            child: Text(
              'Se connecter',
              style: TypographieApp.labelMd(CouleursApp.bleuNuit).copyWith(
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}