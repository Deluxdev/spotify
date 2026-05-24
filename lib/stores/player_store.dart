import 'dart:async';
import 'package:mobx/mobx.dart';
import '../models/track.dart';
import '../services/preferences_service.dart';

class PlayerStore {
  final PreferencesService preferencesService;
  PlayerStore({required this.preferencesService});

  final Observable<Track?> _currentTrack = Observable(null);
  final Observable<bool> _isPlaying = Observable(false);
  final Observable<int> _position = Observable(0);
  final Observable<bool> _videoMode = Observable(false);
  Timer? _timer;

  Track? get currentTrack => _currentTrack.value;
  bool get isPlaying => _isPlaying.value;
  int get position => _position.value;
  bool get videoMode => _videoMode.value;

  double get progress {
    final track = currentTrack;
    if (track == null || track.duracao <= 0) return 0;
    return (position / track.duracao).clamp(0, 1).toDouble();
  }

  Future<void> playTrack(Track track) async {
    runInAction(() {
      _currentTrack.value = track;
      _position.value = 0;
      _isPlaying.value = true;
      _videoMode.value = false;
    });
    await preferencesService.saveLastTrack(trackId: track.id, position: 0);
    _startTimer();
  }

  void togglePlay() {
    runInAction(() => _isPlaying.value = !_isPlaying.value);
    if (isPlaying) {
      _startTimer();
    } else {
      _stopTimer();
    }
  }

  void toggleVideoMode() {
    runInAction(() => _videoMode.value = !_videoMode.value);
  }

  void seekTo(int seconds) {
    final track = currentTrack;
    if (track == null) return;
    final safeSeconds = seconds.clamp(0, track.duracao).toInt();
    runInAction(() => _position.value = safeSeconds);
    preferencesService.saveLastTrack(trackId: track.id, position: safeSeconds);
  }

  void _startTimer() {
    _stopTimer();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final track = currentTrack;
      if (!isPlaying || track == null) return;
      if (position < track.duracao) {
        runInAction(() => _position.value++);
        preferencesService.saveLastTrack(trackId: track.id, position: position);
      } else {
        runInAction(() {
          _position.value = 0;
          _isPlaying.value = false;
        });
        _stopTimer();
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }
}
