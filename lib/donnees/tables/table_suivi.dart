import 'package:drift/drift.dart';

class Suivis extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get contactId => integer()();
  TextColumn get libelle => text()();
  DateTimeColumn get echeance => dateTime().nullable()();
  TextColumn get statut => text().withDefault(const Constant('en_attente'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get creeLe => dateTime().withDefault(currentDateAndTime)();
}