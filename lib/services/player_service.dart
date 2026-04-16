import 'package:just_audio/just_audio.dart';
import 'youtube_service.dart';
import '../models/track.dart';

class PlayerService {
  static final AudioPlayer _player = AudioPlayer();
  static List<Track> playlist = [];
  static int currentIndex = 0;

  static Future<void> playTrack(Track track) async {
    try {
      // 1. Ищем видео на YouTube через наш сервис
      String? videoId = await YoutubeService.search("${track.title} ${track.artist}");

      if (videoId != null) {
        // 2. Получаем прямую аудио-ссылку (без видео)
        String? audioUrl = await YoutubeService.getAudioUrl(videoId);

        if (audioUrl != null) {
          // 3. Загружаем в плеер с заголовками, чтобы избежать ошибки 403
          await _player.setAudioSource(
            AudioSource.uri(
              Uri.parse(audioUrl),
              headers: {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
              },
            ),
          );
          _player.play();
        }
      }
    } catch (e) {
      print("Ошибка PlayerService: $e");
    }
  }

  static void pause() => _player.pause();
  static void resume() => _player.play();

  static void next() {
    if (currentIndex < playlist.length - 1) {
      currentIndex++;
      playTrack(playlist[currentIndex]);
    }
  }

  static void previous() {
    if (currentIndex > 0) {
      currentIndex--;
      playTrack(playlist[currentIndex]);
    }
  }
}