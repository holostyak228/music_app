import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MusicApp());
}

class MusicApp extends StatelessWidget {
  const MusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Music App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final TextEditingController controller = TextEditingController();
  final player = AudioPlayer();

  List songs = [];

  Future searchMusic(String query) async {

    final url =
        "https://itunes.apple.com/search?term=$query&entity=song&limit=20";

    final response = await http.get(Uri.parse(url));

    final data = jsonDecode(response.body);

    setState(() {
      songs = data["results"];
    });
  }

  void playMusic(String url) async {
    await player.setUrl(url);
    player.play();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Music Search"),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Search music...",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    searchMusic(controller.text);
                  },
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: songs.length,
              itemBuilder: (context, index) {

                final song = songs[index];

                return ListTile(
                  leading: Image.network(song["artworkUrl100"]),
                  title: Text(song["trackName"] ?? ""),
                  subtitle: Text(song["artistName"] ?? ""),
                  trailing: IconButton(
                    icon: const Icon(Icons.play_arrow),
                    onPressed: () {
                      playMusic(song["previewUrl"]);
                    },
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}