class DatabaseConstants {
  DatabaseConstants._();
  static const String databaseName = "music_database";
  static const String tableSongs = "songs";
  static const String tableAlbums = "albums";
  static const String tableArtists = "artists";
  static const String tablePlaybackStatics = "playback_statics";
  static const String tablePlaylists = "playlists";
  static const String tablePlaylistsSongs = "playlists_songs";
}

class TableConstantsSongs {
  TableConstantsSongs._();
  static const String id = "song_id";
  static const String songTitle = "song_title";
  static const String uri = "uri";
  static const String duration = "duration_ms";
  static const String coverPath = "cover_path";
  static const String genre = "genre";
  static const String addedAt = "date_added";
  static const String trackNumber = "track_number";
  static const String artistFK = "artist_id";
  static const String albumFK = "album_id";
}

class TableConstantsAlbums {
static const String id = "album_id";
static const String title = "album_title";
static const String coverPath = "album_cover_path";
static const String year = "year";
static const String artistFK = "artist_id";
}

class TableConstantsArtits {
  static const String id = "artist_id";
  static const String name = "name";
}

class TableConstantsPlaybackStatics {
  static const String playCount = "play_count";
  static const String totalListened = "total_listened_ms";
  static const String lastPlay = "last_played";
  static const String songFK = "song_id";
}

class TableConstantsPlaylists {
  static const String id = "playlist_id";
  static const String name = "playlist_name";
  static const String coverPath = "playlist_cover_path";
  static const String createdAt = "playlist_created_date";
  static const String duration = "playlist_duration";
}

class TableConstantsPlaylistSongs {
  static const String id = "playlist_song_id";
  static const String addedAt = "date_added";
  static const String songFK = "song_id";
  static const String playlistFK = "playlist_id";
}
