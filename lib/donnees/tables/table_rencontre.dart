import 'package:drift/drift.dart';

class Rencontres extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get contactId => integer()();
  IntColumn get evenementId => integer().nullable()();
  DateTimeColumn get dateHeure => dateTime()();
  TextColumn get lieu => text().withDefault(const Constant(''))();
  TextColumn get contexte => text().withDefault(const Constant(''))();
  TextColumn get sujets => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get opportunites => text().withDefault(const Constant(''))();
  TextColumn get prochaineAction => text().withDefault(const Constant(''))();
  DateTimeColumn get creeLe => dateTime().withDefault(currentDateAndTime)();
}