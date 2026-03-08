class Track {
  final String title;
  final String artist;
  final String cover;
  final String preview;

  Track({
    required this.title,
    required this.artist,
    required this.cover,
    required this.preview,
  });

  factory Track.fromJson(Map json) {
    return Track(
      title: json["title"],
      artist: json["artist"]["name"],
      cover: json["album"]["cover_medium"],
      preview: json["preview"],
    );
  }
}