import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:driftmigrations/model/people.dart';
import 'package:path_provider/path_provider.dart';
import 'database.steps.dart';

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
  AppDatabase([QueryExecutor? e]) : super(e ?? _openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onUpgrade: stepByStep(
        from1To2: (m, schema) async {
          await m.addColumn(schema.people, schema.people.description);
        },
        from2To3: (m, schema) async {
          await m.alterTable(
            TableMigration(
              schema.people,
              columnTransformer: {
                schema.people.description: const CustomExpression(
                  'CAST(description AS TEXT)',
                ),
              },
            ),
          );
        },
      ),
    );
  }
}
