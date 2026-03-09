import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/track.dart';

class ApiService {

  static Future<List<Track>> search(String query) async {

    final url = Uri.parse(
        "https://api.deezer.com/search?q=$query");

    final response = await http.get(url);

    final data = json.decode(response.body);

    List list = data["data"];

    return list.map((e) => Track(
      title: e["title"],
      artist: e["artist"]["name"],
      preview: e["preview"],
      image: e["album"]["cover"],
    )).toList();

  }

}