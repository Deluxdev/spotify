import 'package:flutter/material.dart';
import '../../../models/playlist.dart';
import '../../../widgets/music_card.dart';

class HorizontalPlaylistSection extends StatelessWidget {
  final String title;
  final List<Playlist> playlists;
  final Function(Playlist) onTap;

  const HorizontalPlaylistSection(
      {super.key,
      required this.title,
      required this.playlists,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
          child: Text(title,
              style:
                  const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 245,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: playlists.length,
            itemBuilder: (_, index) {
              final playlist = playlists[index];
              return MusicCard(
                title: playlist.titulo,
                subtitle: playlist.descricao,
                imageUrl: playlist.capaUrl,
                onTap: () => onTap(playlist),
                // Removido heroTag duplicado para evitar erro no subtree
              );
            },
          ),
        ),
      ],
    );
  }
}
