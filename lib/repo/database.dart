import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:driftmigrations/model/people.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    var path = File(Platform.resolvedExecutable).parent.path;
    if (!Platform.isWindows) {
      path = await getApplicationSupportDirectory().then((dir) => dir.path);
    }
    final dbFile = File('$path/app_database.sqlite');
    return NativeDatabase.createInBackground(dbFile);
  });
}

@DriftDatabase(tables: [People])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;
}
