import 'package:just_audio/just_audio.dart';
import 'audio_service.dart';

/// Audio service implementation using just_audio
class JustAudioService implements AudioService {
  JustAudioService._();

  static final JustAudioService _instance = JustAudioService._internal();
  factory JustAudioService() => _instance;
  JustAudioService._internal();

  final AudioPlayer _player = AudioPlayer();
  bool _initialized = false;

  @override
  Future<void> initialize() async {
    if (_initialized) return;

    // Set default volume
    await _player.setVolume(0.7);

    _initialized = true;
  }

  @override
  Future<void> playAssetSound(String assetPath) async {
    try {
      // Stop any currently playing audio
      if (_player.playing) {
        await _player.stop();
      }

      // Load and play the new sound
      await _player.setAsset(assetPath);
      await _player.play();
    } catch (e) {
      // Handle error - could log to error tracking service
      rethrow;
    }
  }

  @override
  Future<void> playNotificationSound() async {
    await playAssetSound('assets/audio/notification.mp3');
  }

  @override
  Future<void> playWorkCompleteSound() async {
    await playAssetSound('assets/audio/work_complete.mp3');
  }

  @override
  Future<void> playBreakCompleteSound() async {
    await playAssetSound('assets/audio/break_complete.mp3');
  }

  @override
  Future<void> stop() async {
    await _player.stop();
  }

  @override
  Future<void> pause() async {
    await _player.pause();
  }

  @override
  Future<void> resume() async {
    await _player.play();
  }

  @override
  Future<void> setVolume(double volume) async {
    // Clamp volume between 0.0 and 1.0
    final clampedVolume = volume.clamp(0.0, 1.0);
    await _player.setVolume(clampedVolume);
  }

  @override
  Duration getPosition() {
    return _player.position;
  }

  @override
  Duration getDuration() {
    return _player.duration ?? Duration.zero;
  }

  @override
  bool isPlaying() {
    return _player.playing;
  }

  @override
  Future<void> dispose() async {
    await _player.dispose();
  }

  /// Stream of player state changes
  Stream<PlayerState> get playerStateStream => _player.playerStateStream;

  /// Stream of position changes
  Stream<Duration> get positionStream => _player.positionStream;

  /// Stream of buffered position changes
  Stream<Duration?> get bufferedPositionStream => _player.bufferedPositionStream;
}
