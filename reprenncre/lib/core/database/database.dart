import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';
import 'package:drift_flutter/drift_flutter.dart';
// Constants for best practices
import 'package:reprenncre/core/database/database_constants.dart';
// Tables for its project & database
import 'package:reprenncre/core/database/tables/songs.dart';
import 'package:reprenncre/core/database/tables/albums.dart';
import 'package:reprenncre/core/database/tables/artists.dart';
import 'package:reprenncre/core/database/tables/playlists.dart';
import 'package:reprenncre/core/database/tables/playlist_songs.dart';
import 'package:reprenncre/core/database/daos/songs_dao.dart';
part 'database.g.dart';

@DriftDatabase(tables: [
  Songs,
  Artists,
  Albums,
  Playlists,
  PlaylistSongs
],
  daos:[
    SongsDao
  ]
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

 @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON');
      },
    );
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: DatabaseConstants.databaseName,
      native: DriftNativeOptions(
        databaseDirectory: () => getApplicationSupportDirectory(),
      ),
    );
  }
}
