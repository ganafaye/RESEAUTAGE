import 'package:drift/drift.dart';

class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text()();
  TextColumn get couleur => text().withDefault(const Constant('#14243A'))();
  TextColumn get portee => text().withDefault(const Constant('evenement'))();
}