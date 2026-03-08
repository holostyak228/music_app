import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/track.dart';

class ApiService {

  static Future<List<Track>> searchTracks(String query) async {

    final url = "https://api.deezer.com/search?q=$query";

    final response = await http.get(Uri.parse(url));

    final data = jsonDecode(response.body);

    List tracks = data["data"];

    return tracks.map((e) => Track.fromJson(e)).toList();
  }

}