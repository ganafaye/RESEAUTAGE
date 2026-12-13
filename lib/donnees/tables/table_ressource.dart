import 'package:drift/drift.dart';

class Ressources extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get profilId => integer()();
  TextColumn get titre => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get type => text()();
  TextColumn get cheminFichier => text().nullable()();
  TextColumn get url => text().nullable()();
  DateTimeColumn get ajouteLe => dateTime().withDefault(currentDateAndTime)();
}