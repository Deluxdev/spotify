import 'package:mobx/mobx.dart';
import '../models/playlist.dart';
import '../models/track.dart';
import '../services/download_service.dart';
import '../services/preferences_service.dart';

class DownloadStore {
  final DownloadService downloadService;
  final PreferencesService preferencesService;

  DownloadStore({required this.downloadService, required this.preferencesService});

  final Observable<bool> _baixando = Observable(false);
  final Observable<bool> _baixado = Observable(false);
  final Observable<bool> _offlineMode = Observable(false);
  final ObservableList<Track> musicasOffline = ObservableList<Track>();
  final ObservableList<String> playlistsBaixadas = ObservableList<String>();

  bool get baixando => _baixando.value;
  bool get baixado => _baixado.value;
  bool get offlineMode => _offlineMode.value;

  Future<void> init() async {
    await loadOfflineTracks();
    final ids = await preferencesService.getDownloadedPlaylistIds();
    final mode = await preferencesService.getOfflineMode();
    runInAction(() {
      playlistsBaixadas.clear();
      playlistsBaixadas.addAll(ids);
      _offlineMode.value = mode;
    });
  }

  Future<void> setOfflineMode(bool value) async {
    runInAction(() => _offlineMode.value = value);
    await preferencesService.setOfflineMode(value);
  }

  Future<void> loadOfflineTracks() async {
    final tracks = await downloadService.readDownloadedTracks();
    runInAction(() {
      musicasOffline.clear();
      musicasOffline.addAll(tracks);
    });
  }

  Future<void> downloadTrack(Track track) async {
    runInAction(() {
      _baixando.value = true;
      _baixado.value = false;
    });
    try {
      await downloadService.saveTrack(track);
      await loadOfflineTracks();
      runInAction(() => _baixado.value = true);
    } finally {
      runInAction(() => _baixando.value = false);
    }
  }

  Future<void> downloadPlaylist(Playlist playlist) async {
    runInAction(() {
      _baixando.value = true;
      _baixado.value = false;
    });
    try {
      await downloadService.saveTracks(playlist.tracks);
      if (!playlistsBaixadas.contains(playlist.id)) {
        runInAction(() => playlistsBaixadas.add(playlist.id));
      }
      await preferencesService.saveDownloadedPlaylistIds(playlistsBaixadas.toList());
      await loadOfflineTracks();
      runInAction(() => _baixado.value = true);
    } finally {
      runInAction(() => _baixando.value = false);
    }
  }

  bool isTrackDownloaded(String trackId) => musicasOffline.any((track) => track.id == trackId);
  bool isPlaylistDownloaded(String playlistId) => playlistsBaixadas.contains(playlistId);
}
