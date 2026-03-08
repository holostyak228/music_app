import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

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
  final player = AudioPlayer();

  String? currentTrack;
  bool playing = false;

  final tracks = [
    "Night Drive",
    "Deep Focus",
    "LoFi Study",
    "Morning Coffee",
    "Synth City"
  ];

  Future playMusic(int index) async {

    await player.setUrl(
        "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3"
    );

    player.play();

    setState(() {
      currentTrack = tracks[index];
      playing = true;
    });
  }

  pauseMusic() {
    player.pause();

    setState(() {
      playing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Music"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: tracks.length,
        itemBuilder: (context, i) {
          return ListTile(
            leading: const Icon(Icons.music_note),
            title: Text(tracks[i]),
            trailing: IconButton(
              icon: const Icon(Icons.play_arrow),
              onPressed: () => playMusic(i),
            ),
          );
        },
      ),

      bottomNavigationBar: currentTrack == null
          ? null
          : Container(
        height: 70,
        color: Colors.grey[900],
        child: Row(
          children: [
            const SizedBox(width: 16),
            const Icon(Icons.music_note),
            const SizedBox(width: 10),

            Expanded(
              child: Text(
                currentTrack!,
                style: const TextStyle(fontSize: 16),
              ),
            ),

            IconButton(
              icon: Icon(
                playing ? Icons.pause : Icons.play_arrow,
              ),
              onPressed: () {
                if (playing) {
                  pauseMusic();
                } else {
                  player.play();
                  setState(() {
                    playing = true;
                  });
                }
              },
            ),

            const SizedBox(width: 10)
          ],
        ),
      ),
    );
  }
}