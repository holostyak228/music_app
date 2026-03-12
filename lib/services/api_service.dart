import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/track.dart';

class ApiService {

  static Future<List<Track>> search(String query) async {

    final url = Uri.parse("https://api.deezer.com/search?q=$query");

    final response = await http.get(url);

    final jsonData = json.decode(response.body);

    final List tracks = jsonData["data"];

    List<Track> result = tracks.map<Track>((track) {
      return Track.fromJson(track);
    }).toList();

    return result;

  }

}