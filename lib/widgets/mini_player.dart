import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class MiniPlayer extends StatefulWidget {

  final YoutubePlayerController controller;
  final String title;
  final String artist;
  final String image;

  const MiniPlayer({
    super.key,
    required this.controller,
    required this.title,
    required this.artist,
    required this.image,
  });

  @override
  State<MiniPlayer> createState() => _MiniPlayerState();
}

class _MiniPlayerState extends State<MiniPlayer> {

  bool playing = true;

  void toggle() {

    if (playing) {
      widget.controller.pause();
    } else {
      widget.controller.play();
    }

    setState(() {
      playing = !playing;
    });

  }

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 70,
      color: Colors.grey[900],
      child: Row(
        children: [

          const SizedBox(width: 10),

          Image.network(
            widget.image,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  widget.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),

                Text(
                  widget.artist,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),

              ],
            ),
          ),

          IconButton(
            icon: Icon(
              playing ? Icons.pause : Icons.play_arrow,
            ),
            color: Colors.white,
            iconSize: 40,
            onPressed: toggle,
          ),

          const SizedBox(width: 10),

        ],
      ),
    );

  }

}