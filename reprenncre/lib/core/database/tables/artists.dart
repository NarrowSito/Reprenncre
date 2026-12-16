import 'package:drift/drift.dart';
import 'package:reprenncre/core/database/database_constants.dart';

class Artists extends Table {
  // Name of table
  @override
  String get tableName => DatabaseConstants.tableArtists;
  // Columns
  IntColumn get id => integer().autoIncrement().named(TableConstantsArtits.id)();
  TextColumn get name => text().named(TableConstantsArtits.name)();
}
