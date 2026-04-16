import 'package:flutter/material.dart';
import '../services/player_service.dart';
import '../services/api_service.dart';
import '../models/track.dart';
import '../widgets/mini_player.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Track> tracks = [];
  bool isLoading = false;
  Track? currentTrack;
  final TextEditingController _searchController = TextEditingController();

  Future<void> _onSearch(String query) async {
    setState(() => isLoading = true);
    final results = await ApiService.search(query);
    setState(() {
      tracks = results;
      PlayerService.playlist = tracks;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: TextField(
          controller: _searchController,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(hintText: "Поиск...", hintStyle: TextStyle(color: Colors.grey)),
          onSubmitted: _onSearch,
        ),
      ),
      body: Stack(
        children: [
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
            itemCount: tracks.length,
            padding: EdgeInsets.only(bottom: currentTrack != null ? 80 : 10),
            itemBuilder: (context, index) {
              final track = tracks[index];
              return ListTile(
                title: Text(track.title, style: const TextStyle(color: Colors.white)),
                onTap: () {
                  setState(() => currentTrack = track);
                  PlayerService.currentIndex = index;
                  PlayerService.playTrack(track);
                },
              );
            },
          ),
          if (currentTrack != null)
            Positioned(bottom: 0, left: 0, right: 0, child: MiniPlayer(track: currentTrack!)),
        ],
      ),
    );
  }
}