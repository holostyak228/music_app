import 'package:just_audio/just_audio.dart';

class PlayerService {

  static final player = AudioPlayer();

  static Future play(String url) async {
    await player.setUrl(url);
    player.play();
  }

  static pause() {
    player.pause();
  }

}