import 'package:flutter/material.dart';
import '../services/player_service.dart';
import '../models/track.dart';
import '../screens/player_screen.dart';

class MiniPlayer extends StatefulWidget {

  final Track track;

  const MiniPlayer({super.key, required this.track});

  @override
  State<MiniPlayer> createState() => _MiniPlayerState();
}

class _MiniPlayerState extends State<MiniPlayer> {

  bool playing = true;

  void toggle() {

    if (playing) {
      PlayerService.pause();
    } else {
      PlayerService.resume();
    }

    setState(() {
      playing = !playing;
    });

  }

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PlayerScreen(track: widget.track),
          ),
        );

      },

      child: Container(

        height: 70,
        color: Colors.black,

        padding: const EdgeInsets.symmetric(horizontal: 10),

        child: Row(

          children: [

            Image.network(
              widget.track.cover,
              width: 50,
            ),

            const SizedBox(width: 10),

            Expanded(

              child: Column(

                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    widget.track.title,
                    style: const TextStyle(color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),

                  Text(
                    widget.track.artist,
                    style: const TextStyle(color: Colors.grey),
                    overflow: TextOverflow.ellipsis,
                  ),

                ],

              ),

            ),

            IconButton(

              icon: Icon(
                playing ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
              ),

              onPressed: toggle,

            )

          ],

        ),

      ),

    );

  }

}