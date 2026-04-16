import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class YoutubeService {
  static const apiKey = "AIzaSyDkFEbOSbVReiPvXVdA0R73WqlK-WzaMOw";
  static final yt = YoutubeExplode();

  static Future<String?> search(String query) async {
    final url = Uri.parse(
        "https://www.googleapis.com/youtube/v3/search?part=snippet&q=$query&type=video&maxResults=1&key=$apiKey"
    );
    try {
      final response = await http.get(url);
      final data = json.decode(response.body);
      if (data["items"] != null && data["items"].isNotEmpty) {
        return data["items"][0]["id"]["videoId"];
      }
    } catch (e) {
      print("YouTube Search Error: $e");
    }
    return null;
  }

  static Future<String?> getAudioUrl(String videoId) async {
    try {
      var manifest = await yt.videos.streamsClient.getManifest(videoId);
      var streamInfo = manifest.audioOnly.withHighestBitrate();
      return streamInfo.url.toString();
    } catch (e) {
      print('YouTube Explode Error: $e');
      return null;
    }
  }
}