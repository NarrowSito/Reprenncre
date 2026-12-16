import 'package:drift/drift.dart';

import 'package:reprenncre/core/database/tables/songs.dart';
import 'package:reprenncre/core/database/database.dart';

part 'songs_dao.g.dart';

@DriftAccessor(tables: [Songs])
class SongsDao extends
DatabaseAccessor<AppDatabase>
    with _$SongsDaoMixin {
  SongsDao(super.db);

  // CREATE
  Future<int> insertSong(SongsCompanion song) {
    return into(songs).insert(song);
  }

  // READ
  Future<Song?> getSongById(int id) {
    return (select(db.songs)
          ..where((song) => song.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<Song>> getAllSongs() {
    return select(db.songs).get();
  }

  // Reactive READ
  Stream<List<Song>> watchAllSongs() {
    return select(db.songs).watch();
  }

  // UPDATE
  Future<bool> updateSong(Song song) {
    return update(db.songs).replace(song);
  }

  // DELETE
  Future<int> deleteSong(int id) {
    return (delete(db.songs)
          ..where((song) => song.id.equals(id)))
        .go();
  }
}

