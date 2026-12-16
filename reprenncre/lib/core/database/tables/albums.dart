import 'package:drift/drift.dart';
import 'package:reprenncre/core/database/database_constants.dart';

class Albums extends Table {
  // Name of table
  @override
  String get tableName => DatabaseConstants.tableAlbums;
  // Columns
  IntColumn get id => integer().autoIncrement().named(TableConstantsAlbums.id)();
  TextColumn get title => text().named(TableConstantsAlbums.title)();
  TextColumn get cover => text().named(TableConstantsAlbums.coverPath)();
  DateTimeColumn get year => dateTime().named(TableConstantsAlbums.year)();
  IntColumn get artistFK => integer().named(TableConstantsAlbums.artistFK)();
}
