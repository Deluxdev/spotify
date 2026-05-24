import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/track.dart';

class DownloadService {
  static const storageKey = 'musicas_baixadas';

  Future<List<Track>> readDownloadedTracks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final content = prefs.getString(storageKey);
      
      if (content == null || content.isEmpty) return [];
      
      final List<dynamic> data = jsonDecode(content);
      return data.map((item) => Track.fromJson(item)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveTrack(Track track) async {
    final tracks = await readDownloadedTracks();
    if (!tracks.any((item) => item.id == track.id)) {
      tracks.add(track.copyWith(baixadaEm: DateTime.now()));
    }
    await _saveToStorage(tracks);
  }

  Future<void> saveTracks(List<Track> tracksToSave) async {
    final currentTracks = await readDownloadedTracks();
    for (final track in tracksToSave) {
      if (!currentTracks.any((item) => item.id == track.id)) {
        currentTracks.add(track.copyWith(baixadaEm: DateTime.now()));
      }
    }
    await _saveToStorage(currentTracks);
  }

  Future<void> _saveToStorage(List<Track> tracks) async {
    final prefs = await SharedPreferences.getInstance();
    final content = jsonEncode(tracks.map((item) => item.toJson()).toList());
    await prefs.setString(storageKey, content);
  }
}
