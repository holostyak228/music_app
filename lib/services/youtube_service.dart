import 'dart:convert';
import 'package:http/http.dart' as http;

class YoutubeService {

  static const apiKey = "AIzaSyDkFEbOSbVReiPvXVdA0R73WqlK-WzaMOw";

  static Future<String?> search(String query) async {

    final url = Uri.parse(
        "https://www.googleapis.com/youtube/v3/search?part=snippet&q=$query&type=video&maxResults=1&key=$apiKey"
    );

    final response = await http.get(url);

    final data = json.decode(response.body);

    if (data["items"] != null && data["items"].length > 0) {
      return data["items"][0]["id"]["videoId"];
    }

    return null;
  }

}