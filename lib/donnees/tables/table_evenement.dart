import 'package:drift/drift.dart';

class Evenements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get titre => text()();
  TextColumn get type => text().withDefault(const Constant('conference'))();
  TextColumn get categorie => text().withDefault(const Constant('professionnel'))();
  TextColumn get description => text().withDefault(const Constant(''))();
  DateTimeColumn get dateDebut => dateTime()();
  DateTimeColumn get dateFin => dateTime()();
  BoolColumn get multiJours => boolean().withDefault(const Constant(false))();
  TextColumn get lieu => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get creeLe => dateTime().withDefault(currentDateAndTime)();
}