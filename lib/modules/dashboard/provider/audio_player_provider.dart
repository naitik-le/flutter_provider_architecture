import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/services/audio_player_service.dart';
import 'package:just_audio/just_audio.dart';

class AudioPlayerProvider extends ChangeNotifier {
  final AudioPlayerService _service = AudioPlayerService.instance;

  String? currentUrl;
  bool isPlaying = false;
  bool isLoading = false;

  AudioPlayerProvider() {
    _service.playerStateStream.listen(_onPlayerStateChanged);
  }

  void _onPlayerStateChanged(PlayerState state) {
    isPlaying = state.playing;
    isLoading = state.processingState == ProcessingState.loading ||
        state.processingState == ProcessingState.buffering;

    if (state.processingState == ProcessingState.completed) {
      currentUrl = null;
      isPlaying = false;
      isLoading = false;
    }

    notifyListeners();
  }

  Future<void> toggle(String url) async {
    final secureUrl = url.startsWith('http://')
        ? url.replaceFirst('http://', 'https://')
        : url;
    try {
      if (currentUrl == secureUrl && isPlaying) {
        await _service.pause();
        return;
      }

      currentUrl = secureUrl;
      isLoading = true;
      notifyListeners();

      await _service.play(secureUrl);
    } catch (_) {
      currentUrl = null;
      isPlaying = false;
      isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  bool isCurrentTrack(String url) {
    return currentUrl == url;
  }

  Future<void> stop() async {
    await _service.stop();

    currentUrl = null;
    isPlaying = false;

    notifyListeners();
  }

  @override
  void dispose() {
    _service.stop();
    super.dispose();
  }
}
