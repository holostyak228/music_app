import 'package:just_audio/just_audio.dart';

class PlayerService {

  static final AudioPlayer player = AudioPlayer();

  static String? currentUrl;

  static Future play(String url) async {

    if (currentUrl != url) {
      currentUrl = url;
      await player.setUrl(url);
    }

    player.play();

  }

  static pause() {
    player.pause();
  }

  static resume() {
    player.play();
  }

  static stop() {
    player.stop();
  }

}