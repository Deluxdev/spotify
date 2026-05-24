import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../models/playlist.dart';
import '../../stores/download_store.dart';
import '../../stores/player_store.dart';
import '../../stores/playlist_store.dart';
import '../playlist/playlist_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final PlaylistStore playlistStore;
  final PlayerStore playerStore;
  final DownloadStore downloadStore;

  const SearchScreen(
      {super.key,
      required this.playlistStore,
      required this.playerStore,
      required this.downloadStore});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  void _openPlaylist(Playlist playlist) {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => PlaylistDetailScreen(
              playlist: playlist,
              playerStore: widget.playerStore,
              downloadStore: widget.downloadStore)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: (value) => setState(() => query = value.toLowerCase()),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white12,
                prefixIcon: const Icon(Icons.search),
                hintText: 'Artistas, músicas e playlists',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Observer(
                builder: (_) {
                  if (query.isEmpty) {
                    return GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      physics: const BouncingScrollPhysics(),
                      children: List.generate(8, (index) {
                        return Container(
                          decoration: BoxDecoration(
                              color: Colors
                                  .primaries[index % Colors.primaries.length]
                                  .shade700,
                              borderRadius: BorderRadius.circular(18)),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Align(
                                alignment: Alignment.topLeft,
                                child: Text('Categoria ${index + 1}',
                                    style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold))),
                          ),
                        );
                      }),
                    );
                  }

                  final results =
                      widget.playlistStore.playlists.where((playlist) {
                    final inPlaylist =
                        playlist.titulo.toLowerCase().contains(query) ||
                            playlist.descricao.toLowerCase().contains(query);
                    final inTrack = playlist.tracks.any((t) =>
                        t.nome.toLowerCase().contains(query) ||
                        t.artista.toLowerCase().contains(query));
                    return inPlaylist || inTrack;
                  }).toList();

                  if (results.isEmpty) {
                    return const Center(
                        child: Text('Nenhum resultado encontrado'));
                  }

                  return ListView.builder(
                    itemCount: results.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (_, index) {
                      final playlist = results[index];
                      return ListTile(
                        onTap: () => _openPlaylist(playlist),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(playlist.capaUrl,
                              width: 55, height: 55, fit: BoxFit.cover),
                        ),
                        title: Text(playlist.titulo),
                        subtitle: Text(playlist.descricao),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
