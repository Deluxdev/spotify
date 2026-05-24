import 'package:flutter/material.dart';
import '../models/playlist.dart';

class PlaylistTile extends StatelessWidget {
  final Playlist playlist;
  final VoidCallback onTap;

  const PlaylistTile({super.key, required this.playlist, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(playlist.capaUrl, width: 55, height: 55, fit: BoxFit.cover),
      ),
      title: Text(playlist.titulo),
      subtitle: Text(playlist.descricao),
    );
  }
}
