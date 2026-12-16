import 'package:drift/drift.dart';
import 'package:reprenncre/core/database/database_constants.dart';

class Songs extends Table {
  IntColumn get id => integer().autoIncrement().named(TableConstantsSongs.id)();
  TextColumn get title => text()();
  DateTimeColumn get createdAt => dateTime().nullable()();
}
