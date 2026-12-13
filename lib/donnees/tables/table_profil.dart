import 'package:drift/drift.dart';

class Profils extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nomComplet => text().withDefault(const Constant(''))();
  TextColumn get titre => text().withDefault(const Constant(''))();
  TextColumn get organisation => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get telephone => text().withDefault(const Constant(''))();
  TextColumn get localisation => text().withDefault(const Constant(''))();
  TextColumn get bio => text().withDefault(const Constant(''))();
  TextColumn get avatarPath => text().nullable()();
  BoolColumn get onboardingTermine =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get creeLe => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get modifieLe => dateTime().withDefault(currentDateAndTime)();
}
