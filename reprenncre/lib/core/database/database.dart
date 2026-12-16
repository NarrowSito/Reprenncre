import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:reprenncre/core/database/database_constants.dart';
import 'package:reprenncre/core/database/tables/songs.dart';
import 'package:reprenncre/core/database/tables/albums.dart';
import 'package:reprenncre/core/database/tables/artists.dart';
part 'database.g.dart';

@DriftDatabase(tables: [
  Songs,
  Artists,
  Albums
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: DatabaseConstants.databaseName,
      native: DriftNativeOptions(
        databaseDirectory: () => getApplicationSupportDirectory(),
      ),
    );
  }
}
