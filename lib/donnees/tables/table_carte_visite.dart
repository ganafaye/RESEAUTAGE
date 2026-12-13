import 'package:drift/drift.dart';

class CartesVisite extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get contactId => integer().nullable()();
  TextColumn get imagePath => text()();
  TextColumn get texteOcr => text().withDefault(const Constant(''))();
  DateTimeColumn get creeLe => dateTime().withDefault(currentDateAndTime)();
}