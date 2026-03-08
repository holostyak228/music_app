import 'package:flutter/material.dart';
import '../models/track.dart';
import '../services/api_service.dart';
import '../services/player_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final controller = TextEditingController();

  List<Track> tracks = [];

  bool loading = false;

  search() async {

    setState(() {
      loading = true;
    });

    tracks = await ApiService.searchTracks(controller.text);

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Music App"),
      ),

      body: Column(

        children: [

          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Search music",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: search,
                ),
              ),
            ),
          ),

          if (loading)
            const Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),

          Expanded(
            child: ListView.builder(
              itemCount: tracks.length,
              itemBuilder: (context, i) {

                final track = tracks[i];

                return ListTile(
                  leading: Image.network(track.cover),
                  title: Text(track.title),
                  subtitle: Text(track.artist),
                  trailing: IconButton(
                    icon: const Icon(Icons.play_arrow),
                    onPressed: () {
                      PlayerService.play(track.preview);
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