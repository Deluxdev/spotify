import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const lastTrackIdKey = 'last_track_id';
  static const lastPositionKey = 'last_position_seconds';
  static const offlineModeKey = 'offline_mode';
  static const downloadedPlaylistsKey = 'downloaded_playlists';

  Future<void> saveLastTrack({required String trackId, required int position}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(lastTrackIdKey, trackId);
    await prefs.setInt(lastPositionKey, position);
  }

  Future<String?> getLastTrackId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(lastTrackIdKey);
  }

  Future<int> getLastPosition() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(lastPositionKey) ?? 0;
  }

  Future<void> setOfflineMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(offlineModeKey, value);
  }

  Future<bool> getOfflineMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(offlineModeKey) ?? false;
  }

  Future<void> saveDownloadedPlaylistIds(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(downloadedPlaylistsKey, ids);
  }

  Future<List<String>> getDownloadedPlaylistIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(downloadedPlaylistsKey) ?? [];
  }
}
