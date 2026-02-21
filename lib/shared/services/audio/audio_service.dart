/// Abstract audio service interface
abstract class AudioService {
  /// Initialize the audio service
  Future<void> initialize();

  /// Play an asset sound file
  Future<void> playAssetSound(String assetPath);

  /// Play a notification sound
  Future<void> playNotificationSound();

  /// Play a work complete sound
  Future<void> playWorkCompleteSound();

  /// Play a break complete sound
  Future<void> playBreakCompleteSound();

  /// Stop the current audio
  Future<void> stop();

  /// Pause the current audio
  Future<void> pause();

  /// Resume paused audio
  Future<void> resume();

  /// Set the volume (0.0 to 1.0)
  Future<void> setVolume(double volume);

  /// Get current position
  Duration getPosition();

  /// Get audio duration
  Duration getDuration();

  /// Check if audio is currently playing
  bool isPlaying();

  /// Dispose of audio resources
  Future<void> dispose();
}
