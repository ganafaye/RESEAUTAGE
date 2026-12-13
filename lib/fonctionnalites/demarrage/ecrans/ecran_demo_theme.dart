import 'package:flutter/material.dart';
import '../../../noyau/composants/avatar_cercle.dart';
import '../../../noyau/composants/badge_statut.dart';
import '../../../noyau/composants/bouton_principal.dart';
import '../../../noyau/composants/carte_brutale.dart';
import '../../../noyau/composants/champ_recherche.dart';
import '../../../noyau/composants/etat_vide.dart';
import '../../../noyau/composants/titre_section.dart';
import '../../../noyau/theme/couleurs_app.dart';
import '../../../noyau/theme/espacements_app.dart';
import '../../../noyau/theme/typographie_app.dart';

class EcranDemoTheme extends StatelessWidget {
  const EcranDemoTheme({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Validation du thème & composants')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(EspacementsApp.pageMargin),
          children: [
            Text('DESIGN SYSTEM — VALIDATION',
                style: TypographieApp.surTitre(CouleursApp.grisBleute)),
            const SizedBox(height: EspacementsApp.gutterSm),
            Text('RESEAUTAGE',
                style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
            const SizedBox(height: EspacementsApp.gutterXs),
            Text('Chaque rencontre compte.',
                style: TypographieApp.bodyLg(CouleursApp.muted)),

            // ---------- Palette ----------
            const _TitreBloc('Palette'),
            const _PaletteDemo(),

            // ---------- Typographie ----------
            const _TitreBloc('Typographie'),
            const _TypoDemo(),

            // ---------- Boutons ----------
            const _TitreBloc('Boutons'),
            BoutonPrincipal(
              libelle: 'Action principale',
              icone: Icons.arrow_forward,
              onPressed: () {},
            ),
            const SizedBox(height: EspacementsApp.gutterSm),
            BoutonPrincipal(
              libelle: 'Action secondaire',
              style: StyleBouton.secondaire,
              onPressed: () {},
            ),
            const SizedBox(height: EspacementsApp.gutterSm),
            BoutonPrincipal(
              libelle: 'Contour',
              style: StyleBouton.contour,
              onPressed: () {},
            ),
            const SizedBox(height: EspacementsApp.gutterSm),
            BoutonPrincipal(
              libelle: 'Danger',
              style: StyleBouton.danger,
              icone: Icons.delete_outline,
              onPressed: () {},
            ),
            const SizedBox(height: EspacementsApp.gutterSm),
            Row(
              children: [
                BoutonPrincipal(
                  libelle: 'Petit',
                  petit: true,
                  pleineLargeur: false,
                  onPressed: () {},
                ),
                const SizedBox(width: EspacementsApp.gutterSm),
                BoutonPrincipal(
                  libelle: 'Petit contour',
                  petit: true,
                  pleineLargeur: false,
                  style: StyleBouton.contour,
                  onPressed: () {},
                ),
              ],
            ),

            // ---------- Badges ----------
            const _TitreBloc('Badges'),
            const Wrap(
              spacing: EspacementsApp.gutterSm,
              runSpacing: EspacementsApp.gutterSm,
              children: [
                BadgeStatut(texte: 'Neutre'),
                BadgeStatut(texte: 'Accent', type: TypeBadge.accent),
                BadgeStatut(texte: 'Corail', type: TypeBadge.corail),
                BadgeStatut(texte: 'Foncé', type: TypeBadge.fonce),
                BadgeStatut(texte: 'Doux', type: TypeBadge.doux),
                BadgeStatut(
                    texte: 'Favori', type: TypeBadge.accent, icone: Icons.star),
              ],
            ),

            // ---------- Avatars ----------
            const _TitreBloc('Avatars'),
            const Row(
              children: [
                AvatarCercle(nom: 'Aïssatou Ndiaye'),
                SizedBox(width: EspacementsApp.gutterSm),
                AvatarCercle(nom: 'Mamadou Diop', taille: 56),
                SizedBox(width: EspacementsApp.gutterSm),
                AvatarCercle(nom: 'Gana Faye', taille: 72),
                SizedBox(width: EspacementsApp.gutterSm),
                AvatarCercle(nom: 'X', taille: 36, avecBordure: false),
              ],
            ),

            // ---------- Champ de recherche ----------
            const _TitreBloc('Recherche'),
            const ChampRecherche(hint: 'Nom, fonction, organisation…'),
            const SizedBox(height: EspacementsApp.gutterSm),
            const ChampRecherche(
              hint: 'Avec suffixe',
              suffixe: Icon(Icons.tune, size: 18, color: CouleursApp.muted),
            ),

            // ---------- Titre de section ----------
            const TitreSection(titre: 'Titre de section', action: 'Voir tout'),
            const TitreSection(titre: 'Sans action'),

            // ---------- Cartes ----------
            const _TitreBloc('Cartes'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(EspacementsApp.gutterLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Carte standard',
                        style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
                    const SizedBox(height: EspacementsApp.gutterXs),
                    Text('Avec bordure fine, sans ombre dure.',
                        style: TypographieApp.bodyMd(CouleursApp.muted)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: EspacementsApp.gutterLg),
            const CarteBrutale(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Carte brute (signature)'),
                  SizedBox(height: EspacementsApp.gutterXs),
                  Text('Bordure nette + ombre dure décalée.'),
                ],
              ),
            ),

            // ---------- État vide ----------
            const _TitreBloc('État vide'),
            SizedBox(
              height: 280,
              child: EtatVide(
                icone: Icons.people_outline,
                titre: 'Votre réseau est encore vide',
                sousTitre:
                    'Ajoutez votre premier contact ou scannez un QR code.',
                action: BoutonPrincipal(
                  libelle: 'Ajouter un contact',
                  pleineLargeur: false,
                  icone: Icons.person_add_alt_1,
                  onPressed: () {},
                ),
              ),
            ),

            const SizedBox(height: EspacementsApp.navClearance),
          ],
        ),
      ),
    );
  }
}

class _TitreBloc extends StatelessWidget {
  final String texte;
  const _TitreBloc(this.texte);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: EspacementsApp.section,
        bottom: EspacementsApp.gutterMd,
      ),
      child: Text(texte, style: TypographieApp.headlineMd(CouleursApp.bleuNuit)),
    );
  }
}

class _PaletteDemo extends StatelessWidget {
  const _PaletteDemo();

  @override
  Widget build(BuildContext context) {
    final couleurs = <(String, Color)>[
      ('Bleu nuit', CouleursApp.bleuNuit),
      ('Ivoire', CouleursApp.ivoire),
      ('Vert électrique', CouleursApp.vertElectrique),
      ('Corail', CouleursApp.corail),
      ('Muted', CouleursApp.muted),
      ('Outline', CouleursApp.outline),
    ];

    return Wrap(
      spacing: EspacementsApp.gutterSm,
      runSpacing: EspacementsApp.gutterSm,
      children: couleurs.map((c) {
        return Container(
          width: 100,
          height: 68,
          padding: const EdgeInsets.all(EspacementsApp.gutterSm),
          decoration: BoxDecoration(
            color: c.$2,
            borderRadius: BorderRadius.circular(EspacementsApp.rSm),
            border: Border.all(color: CouleursApp.outline),
          ),
          alignment: Alignment.bottomLeft,
          child: Text(
            c.$1,
            style: TypographieApp.labelSm(
              c.$2.computeLuminance() > 0.5
                  ? CouleursApp.bleuNuit
                  : CouleursApp.blanc,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _TypoDemo extends StatelessWidget {
  const _TypoDemo();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Display 30/800',
            style: TypographieApp.displayLgMobile(CouleursApp.bleuNuit)),
        Text('Headline 24/800',
            style: TypographieApp.headlineLg(CouleursApp.bleuNuit)),
        Text('Title 16/700',
            style: TypographieApp.titleMd(CouleursApp.bleuNuit)),
        Text('Body 14/400 — texte courant',
            style: TypographieApp.bodyMd(CouleursApp.bleuNuit)),
        Text('Label 12/600 — métadonnées',
            style: TypographieApp.labelMd(CouleursApp.muted)),
        Text('MONO 11/600 — 14:30',
            style: TypographieApp.monoSm(CouleursApp.muted)),
      ],
    );
  }
}