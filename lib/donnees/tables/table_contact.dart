import 'package:drift/drift.dart';

class Contacts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nomComplet => text()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get profession => text().withDefault(const Constant(''))();
  TextColumn get organisation => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get telephone => text().withDefault(const Constant(''))();
  TextColumn get siteWeb => text().withDefault(const Constant(''))();
  TextColumn get whatsapp => text().withDefault(const Constant(''))();
  TextColumn get telegram => text().withDefault(const Constant(''))();
  TextColumn get linkedin => text().withDefault(const Constant(''))();
  TextColumn get github => text().withDefault(const Constant(''))();
  TextColumn get domaine => text().withDefault(const Constant(''))();
  TextColumn get competences => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get favori => boolean().withDefault(const Constant(false))();
  TextColumn get origine => text().withDefault(const Constant('manuel'))();
  DateTimeColumn get creeLe => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get modifieLe => dateTime().withDefault(currentDateAndTime)();
}