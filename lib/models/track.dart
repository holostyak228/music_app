class Track {

  final String title;
  final String preview;
  final String artist;
  final String cover;

  Track({
    required this.title,
    required this.preview,
    required this.artist,
    required this.cover,
  });

  factory Track.fromJson(Map<String, dynamic> json) {

    return Track(
      title: json["title"] ?? "",
      preview: json["preview"] ?? "",
      artist: json["artist"]["name"] ?? "",
      cover: json["album"]["cover_medium"] ?? "",
    );

  }

}