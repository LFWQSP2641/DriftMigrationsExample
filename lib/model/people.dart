import 'package:drift/drift.dart';

class People extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  IntColumn get age => integer().nullable()();
  IntColumn get description => integer().nullable()();
}