abstract final class DatabaseConstants {
  String databaseName = "music_database";
  String tableSongs = "songs";
  String tableAlbums = "albums";
  String tableArtists = "artists";
  String tablePlaybackStatics = "playback_statics";
  String tablePlaylists = "playlists";
  String tablePlaylistsSongs = "playlists_songs";
}

abstract final class TableConstantsSongs {
  static const String id = "song_id";
  static const String songTitle = "song_title";
  static const String uri = "uri";
  static const String duration = "duration_ms";
    static const String coverPath = "cover_path";
  static const   String genre = "genre";
  static const   String addedAt = "date_added";
  static const   String trackNumber = "track_number";
  static const   String artistFK = "artist_id";
  static const   String albumFK = "album_id";
}

abstract final class TableConstantsAlbums {
  static const   String id = "album_id";
  static const   String title = "album_title";
  static const   String coverPath = "album_cover_path";
  static const   String year = "year";
  static const   String artistFK = "artist_id";
}

abstract final class TableConstantsArtits {
  static const   String id = "artist_id";
  static const   String name = "name";
}

abstract final class TableConstantsPlaybackStatics {
  static const   String playCount = "play_count";
  static const   String totalListened = "total_listened_ms";
  static const   String lastPlay = "last_played";
  static const   String songFK = "song_id";
}

abstract final class TableConstantsPlaylists {
  static const   String id = "playlist_id";
  static const   String name = "playlist_name";
  static const   String coverPath = "playlist_cover_path";
  static const   String createdAt = "playlist_created_date";
  static const   String duration = "playlist_duration";
}

abstract final class TableConstantsPlaylistSongs {
  static const   String id = "playlist_song_id";
  static const   String addedAt = "date_added";
  static const   String songFK = "song_id";
  static const   String playlistFK = "playlist_id";
}
