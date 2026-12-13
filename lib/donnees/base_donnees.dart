import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/table_profil.dart';
import 'tables/table_ressource.dart';
import 'tables/table_contact.dart';
import 'tables/table_carte_visite.dart';
import 'tables/table_rencontre.dart';
import 'tables/table_evenement.dart';
import 'tables/table_rappel.dart';
import 'tables/table_suivi.dart';
import 'tables/table_categorie.dart';

part 'base_donnees.g.dart';

@DriftDatabase(tables: [
  Profils,
  Ressources,
  Contacts,
  CartesVisite,
  Rencontres,
  Evenements,
  Rappels,
  Suivis,
  Categories,
])
class BaseDonnees extends _$BaseDonnees {
  BaseDonnees() : super(_ouvrirConnexion());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          // Catégories par défaut
          await batch((b) {
            b.insertAll(categories, [
              CategoriesCompanion.insert(nom: 'Professionnel'),
              CategoriesCompanion.insert(
                nom: 'Académique',
                couleur: const Value('#3B82F6'),
              ),
              CategoriesCompanion.insert(
                nom: 'Personnel',
                couleur: const Value('#C6F36A'),
              ),
            ]);
          });
        },
      );
}

QueryExecutor _ouvrirConnexion() {
  // drift_flutter gère automatiquement :
  //  - natif (Android/iOS) : fichier .sqlite dans le dossier app
  //  - web : base IndexedDB via sqlite3.wasm
  return driftDatabase(
    name: 'reseautage',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}