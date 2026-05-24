import 'package:mobx/mobx.dart';
import '../models/playlist.dart';
import '../repositories/music_repository.dart';

class PlaylistStore {
  final MusicRepository repository;
  PlaylistStore({required this.repository});

  final Observable<bool> _loading = Observable(false);
  final Observable<String?> _error = Observable(null);
  final Observable<bool> _success = Observable(false);
  final ObservableList<Playlist> playlists = ObservableList<Playlist>();

  bool get loading => _loading.value;
  String? get error => _error.value;
  bool get success => _success.value;

  Future<void> loadPlaylists() async {
    runInAction(() {
      _loading.value = true;
      _error.value = null;
      _success.value = false;
    });
    try {
      final result = await repository.fetchPlaylists();
      runInAction(() {
        playlists.clear();
        playlists.addAll(result);
        _success.value = true;
      });
    } catch (e) {
      runInAction(() {
        _error.value = e.toString();
        _success.value = false;
      });
    } finally {
      runInAction(() => _loading.value = false);
    }
  }
}
