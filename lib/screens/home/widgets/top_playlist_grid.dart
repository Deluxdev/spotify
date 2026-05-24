import 'package:flutter/material.dart';
import '../../../models/playlist.dart';

class TopPlaylistGrid extends StatelessWidget {
  final List<Playlist> playlists;
  final Function(Playlist) onTap;

  const TopPlaylistGrid({super.key, required this.playlists, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: playlists.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2.85,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (_, index) {
          final playlist = playlists[index];
          return GestureDetector(
            onTap: () => onTap(playlist),
            child: Container(
              decoration: BoxDecoration(color: const Color(0xFF282828), borderRadius: BorderRadius.circular(8)),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(left: Radius.circular(8)),
                    child: Hero(
                      tag: 'playlist_image_${playlist.id}',
                      child: Image.network(playlist.capaUrl, width: 58, height: 58, fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(playlist.titulo, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700))),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
