import 'package:flutter/material.dart';
import '../models/track.dart';
import '../services/player_service.dart';

class PlayerScreen extends StatefulWidget {
  final Track track;

  const PlayerScreen({super.key, required this.track});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  bool isPlaying = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Сейчас играет"),
        centerTitle: true,
      ),
      body: SingleChildScrollView( // Защита от RenderFlex overflowed (ошибки переполнения)
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Обложка трека с закругленными углами
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  widget.track.cover,
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: MediaQuery.of(context).size.width * 0.8,
                  fit: BoxFit.cover,
                  // Заглушка на случай ошибки сети
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 300,
                    height: 300,
                    color: Colors.grey[900],
                    child: const Icon(Icons.music_note, size: 100, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Название и исполнитель
              Text(
                widget.track.title,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                widget.track.artist,
                style: TextStyle(fontSize: 18, color: Colors.grey[400]),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 50),

              // Кнопки управления
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.skip_previous, size: 40),
                    onPressed: () => PlayerService.previous(),
                  ),
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Theme.of(context).primaryColor,
                    child: IconButton(
                      icon: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow,
                        size: 40,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          if (isPlaying) {
                            PlayerService.pause();
                          } else {
                            PlayerService.resume();
                          }
                          isPlaying = !isPlaying;
                        });
                      },
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.skip_next, size: 40),
                    onPressed: () => PlayerService.next(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}