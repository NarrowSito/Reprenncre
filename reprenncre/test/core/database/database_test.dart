import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reprenncre/core/database/database.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  test('database opens with expected schema version', () {
    expect(database.schemaVersion, 1);
  });

  test('foreign keys are enabled', () async {
    final result = await database.customSelect('PRAGMA foreign_keys').getSingle();
    expect(result.read<int>('foreign_keys'), 1);
  });
}

