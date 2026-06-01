import 'package:just_audio/just_audio.dart';

class AudioPlayerService {
  AudioPlayerService._();

  static final AudioPlayerService instance = AudioPlayerService._();

  final AudioPlayer player = AudioPlayer();

  String? _currentUrl;
  String? get currentUrl => _currentUrl;

  Stream<PlayerState> get playerStateStream => player.playerStateStream;
  Stream<Duration?> get durationStream => player.durationStream;
  Stream<Duration> get positionStream => player.positionStream;

  bool get isPlaying => player.playing;

  Future<void> play(String url) async {
    final secureUrl = url.startsWith('http://')
        ? url.replaceFirst('http://', 'https://')
        : url;
    if (_currentUrl != secureUrl) {
      _currentUrl = secureUrl;
      await player.setUrl(secureUrl);
    }

    await player.play();
  }

  Future<void> pause() async {
    await player.pause();
  }

  Future<void> stop() async {
    _currentUrl = null;
    await player.stop();
  }

  Future<void> toggle(String url) async {
    final secureUrl = url.startsWith('http://')
        ? url.replaceFirst('http://', 'https://')
        : url;
    if (_currentUrl == secureUrl && player.playing) {
      await pause();
      return;
    }

    await play(secureUrl);
  }

  void dispose() {
    player.dispose();
  }
}
