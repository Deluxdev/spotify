import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../models/playlist.dart';

class MusicRepository {
  final String? endpoint;

  MusicRepository({this.endpoint});

  Future<List<Playlist>> fetchPlaylists() async {
    try {
      if (endpoint != null && endpoint!.isNotEmpty) {
        final response = await http.get(Uri.parse(endpoint!));
        if (response.statusCode == 200) {
          final List<dynamic> data = jsonDecode(response.body);
          return data.map((item) => Playlist.fromJson(item)).toList();
        }
        throw Exception('Erro HTTP: ${response.statusCode}');
      }
      final jsonString = await rootBundle.loadString('assets/mock/playlists.json');
      final List<dynamic> data = jsonDecode(jsonString);
      return data.map((item) => Playlist.fromJson(item)).toList();
    } catch (e) {
      throw Exception('Erro ao carregar playlists: $e');
    }
  }
}
