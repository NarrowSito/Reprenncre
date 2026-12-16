import 'package:drift/drift.dart';
import 'package:reprenncre/core/database/database_constants.dart';

class Songs extends Table {
  // Name of table
  @override
  String get tableName => DatabaseConstants.tableSongs;
  // Columns 
  IntColumn get id => integer().autoIncrement().named(TableConstantsSongs.id)();
  TextColumn get title => text()();
  TextColumn get uri => text().named(TableConstantsSongs.uri)();
  IntColumn get duration => integer().named(TableConstantsSongs.duration)();
  TextColumn get cover => text().named(TableConstantsSongs.coverPath).nullable()();
  TextColumn get genre => text().named(TableConstantsSongs.genre).nullable()();
  DateTimeColumn get createdAt => dateTime().named(TableConstantsSongs.addedAt).nullable()();
  IntColumn get trackNum => integer().named(TableConstantsSongs.trackNumber).nullable()();
  IntColumn get artistFK => integer().named(TableConstantsSongs.artistFK)();
  IntColumn get albumFK => integer().named(TableConstantsSongs.albumFK)();
}
