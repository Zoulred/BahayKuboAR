import 'package:audioplayers/audioplayers.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _backgroundPlayer = AudioPlayer();
  final AudioPlayer _soundEffectPlayer = AudioPlayer();
  bool _isPlaying = false;
  bool _isMuted = false;
  bool _soundsEnabled = true;

  // Background music methods
  Future<void> playBackgroundMusic() async {
    try {
      await _backgroundPlayer.setReleaseMode(ReleaseMode.loop);
      await _backgroundPlayer.play(AssetSource('audio/bahay.mp3'));
      _isPlaying = true;
    } catch (e) {
      print('Error playing background music: $e');
    }
  }

  Future<void> stopBackgroundMusic() async {
    try {
      await _backgroundPlayer.stop();
      _isPlaying = false;
    } catch (e) {
      print('Error stopping background music: $e');
    }
  }

  Future<void> pauseBackgroundMusic() async {
    try {
      await _backgroundPlayer.pause();
      _isPlaying = false;
    } catch (e) {
      print('Error pausing background music: $e');
    }
  }

  Future<void> resumeBackgroundMusic() async {
    try {
      await _backgroundPlayer.resume();
      _isPlaying = true;
    } catch (e) {
      print('Error resuming background music: $e');
    }
  }

  Future<void> setVolume(double volume) async {
    try {
      await _backgroundPlayer.setVolume(volume);
    } catch (e) {
      print('Error setting volume: $e');
    }
  }

  Future<void> toggleMute() async {
    try {
      if (_isMuted) {
        await _backgroundPlayer.setVolume(1.0);
        _isMuted = false;
      } else {
        await _backgroundPlayer.setVolume(0.0);
        _isMuted = true;
      }
    } catch (e) {
      print('Error toggling mute: $e');
    }
  }

  // Click sound methods
  Future<void> playClickSound() async {
    if (!_soundsEnabled) return;

    try {
      await _soundEffectPlayer.play(AssetSource('audio/click.mp3'));
    } catch (e) {
      print('Error playing click sound: $e');
    }
  }

  Future<void> playTapSound() async {
    if (!_soundsEnabled) return;

    try {
      await _soundEffectPlayer.play(AssetSource('audio/tap.mp3'));
    } catch (e) {
      print('Error playing tap sound: $e');
    }
  }

  Future<void> playButtonSound() async {
    if (!_soundsEnabled) return;

    try {
      await _soundEffectPlayer.play(AssetSource('audio/button.mp3'));
    } catch (e) {
      print('Error playing button sound: $e');
    }
  }

  Future<void> playSuccessSound() async {
    if (!_soundsEnabled) return;

    try {
      await _soundEffectPlayer.play(AssetSource('audio/success.mp3'));
    } catch (e) {
      print('Error playing success sound: $e');
    }
  }

  Future<void> playErrorSound() async {
    if (!_soundsEnabled) return;

    try {
      await _soundEffectPlayer.play(AssetSource('audio/error.mp3'));
    } catch (e) {
      print('Error playing error sound: $e');
    }
  }

  // Sound controls
  void enableSounds() => _soundsEnabled = true;
  void disableSounds() => _soundsEnabled = false;
  void toggleSounds() => _soundsEnabled = !_soundsEnabled;

  bool get isPlaying => _isPlaying;
  bool get isMuted => _isMuted;
  bool get soundsEnabled => _soundsEnabled;

  void dispose() {
    _backgroundPlayer.dispose();
    _soundEffectPlayer.dispose();
  }
}
