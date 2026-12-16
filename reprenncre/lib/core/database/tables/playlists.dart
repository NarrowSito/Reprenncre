import 'package:drift/drift.dart';
import 'package:reprenncre/core/database/database_constants.dart';

class Playlists extends Table {
  // Name of table
  @override
  String get tableName => DatabaseConstants.tablePlaylists;
  // Columns
  IntColumn get id => integer().named(TableConstantsPlaylists.id).autoIncrement()();
  TextColumn get name => text().named(TableConstantsPlaylists.name)();
  TextColumn get cover => text().named(TableConstantsPlaylists.coverPath).nullable()();
  DateTimeColumn get createdAt => dateTime().named(TableConstantsPlaylists.createdAt)();
  IntColumn get duration => integer().named(TableConstantsPlaylists.duration)();
}
