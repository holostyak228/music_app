import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../models/track.dart';
import '../services/api_service.dart';
import '../services/youtube_service.dart';
import '../widgets/mini_player.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController searchController = TextEditingController();

  List<Track> tracks = [];
  bool loading = false;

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
          autoPlay: false,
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

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Music App"),
      ),

      body: Column(
        children: [

          if (playerController != null)
            SizedBox(
              height: 1,
              child: YoutubePlayer(
                controller: playerController!,
              ),
            ),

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
                ),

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
                    height: 50,
                    fit: BoxFit.cover,
                  ),

                  title: Text(track.title),

                  subtitle: Text(track.artist),

                  onTap: () => playTrack(track),

                );

              },

            ),
          ),

          if (playerController != null && currentTrack != null)
            MiniPlayer(
              controller: playerController!,
              title: currentTrack!.title,
              artist: currentTrack!.artist,
              image: currentTrack!.image,
            ),

        ],
      ),

    );

  }

}