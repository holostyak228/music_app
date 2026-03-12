import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/player_service.dart';
import '../widgets/mini_player.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController searchController = TextEditingController();
  List tracks = [];

  void searchMusic() async {
    final result = await ApiService.search(searchController.text);
    setState(() {
      tracks = result;
    });
  }

  void playTrack(track) {
    PlayerService.play(track["preview"]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Wave Music"),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search music",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: searchMusic,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: tracks.length,
              itemBuilder: (context, index) {

                final track = tracks[index];

                return ListTile(
                  leading: Image.network(track["album"]["cover_medium"]),
                  title: Text(track["title"]),
                  subtitle: Text(track["artist"]["name"]),

                  onTap: () {
                    playTrack(track);
                  },
                );
              },
            ),
          ),

          const MiniPlayer(),

        ],
      ),
    );
  }
}