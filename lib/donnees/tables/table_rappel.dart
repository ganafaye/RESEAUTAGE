import 'package:drift/drift.dart';

class Rappels extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get evenementId => integer()();
  DateTimeColumn get planifieA => dateTime()();
  TextColumn get message => text().withDefault(const Constant(''))();
  BoolColumn get fait => boolean().withDefault(const Constant(false))();
}