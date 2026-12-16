import 'package:drift/drift.dart';
import 'package:reprenncre/core/database/database_constants.dart';

class PlaylistSongs extends Table {
  // Name of table
  @override
  String get tableName => DatabaseConstants.tablePlaylistSongs;
  // Columns
  IntColumn get id => integer().autoIncrement().named(TableConstantsPlaylistSongs.id)();
  DateTimeColumn get addedAt => dateTime().named(TableConstantsPlaylistSongs.addedAt)();
  IntColumn get songFK => integer().named(TableConstantsPlaylistSongs.songFK)();
  IntColumn get playlistFK => integer().named(TableConstantsPlaylistSongs.playlistFK)();
}
