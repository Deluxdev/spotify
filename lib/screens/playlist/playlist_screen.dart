import 'package:flutter/material.dart';
import '../../models/playlist.dart';
import '../../stores/download_store.dart';
import '../../stores/player_store.dart';
import 'playlist_detail_screen.dart';

class PlaylistScreen extends StatelessWidget {
  final List<Playlist> playlists;
  final PlayerStore playerStore;
  final DownloadStore downloadStore;

  const PlaylistScreen({super.key, required this.playlists, required this.playerStore, required this.downloadStore});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Playlists')),
      body: ListView.builder(
        itemCount: playlists.length,
        itemBuilder: (_, index) {
          final playlist = playlists[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(playlist.capaUrl, width: 56, height: 56, fit: BoxFit.cover),
            ),
            title: Text(playlist.titulo),
            subtitle: Text(playlist.descricao),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => PlaylistDetailScreen(playlist: playlist, playerStore: playerStore, downloadStore: downloadStore)),
            ),
          );
        },
      ),
    );
  }
}
