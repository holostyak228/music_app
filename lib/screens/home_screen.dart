import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../models/track.dart';
import '../services/api_service.dart';
import '../services/youtube_service.dart';
import '../widgets/mini_player.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController searchController = TextEditingController();

  List<Track> tracks = [];
  List<Track> favorites = [];

  bool loading = false;

  int selectedIndex = 0;

  YoutubePlayerController? playerController;
  Track? currentTrack;

  Future<void> search() async {

    setState(() {
      loading = true;
    });

    final result = await ApiService.search(searchController.text);

    setState(() {
      tracks = result;
      loading = false;
    });

  }

  Future<void> playTrack(Track track) async {

    final query = "${track.title} ${track.artist}";
    final videoId = await YoutubeService.search(query);

    if (videoId == null) return;

    if (playerController == null) {

      playerController = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
          hideControls: true,
        ),
      );

    } else {

      playerController!.load(videoId);

    }

    setState(() {
      currentTrack = track;
    });

  }

  void toggleFavorite(Track track) {

    setState(() {

      if (favorites.contains(track)) {
        favorites.remove(track);
      } else {
        favorites.add(track);
      }

    });

  }

  Widget buildSearch() {

    return Column(
      children: [

        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [

              Expanded(
                child: TextField(
                  controller: searchController,
                  decoration: const InputDecoration(
                    hintText: "Search music...",
                  ),
                ),
              ),

              IconButton(
                icon: const Icon(Icons.search),
                onPressed: search,
              )

            ],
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

            itemBuilder: (context, index) {

              final track = tracks[index];

              return ListTile(

                leading: Image.network(
                  track.image,
                  width: 50,
                ),

                title: Text(track.title),

                subtitle: Text(track.artist),

                trailing: IconButton(

                  icon: Icon(
                    favorites.contains(track)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.red,
                  ),

                  onPressed: () {
                    toggleFavorite(track);
                  },

                ),

                onTap: () => playTrack(track),

              );

            },

          ),
        ),

      ],
    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Wave Music"),
      ),

      body: selectedIndex == 0
          ? buildSearch()
          : FavoritesScreen(favorites: favorites),

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: selectedIndex,

        onTap: (index) {

          setState(() {
            selectedIndex = index;
          });

        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Поиск",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Избранное",
          ),

        ],

      ),

      bottomSheet:
      (playerController != null && currentTrack != null)
          ? MiniPlayer(
        controller: playerController!,
        title: currentTrack!.title,
        artist: currentTrack!.artist,
        image: currentTrack!.image,
      )
          : null,

    );

  }

}