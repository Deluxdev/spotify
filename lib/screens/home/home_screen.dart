import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../models/playlist.dart';
import '../../stores/download_store.dart';
import '../../stores/player_store.dart';
import '../../stores/playlist_store.dart';
import '../playlist/playlist_detail_screen.dart';
import 'widgets/category_tabs.dart';
import 'widgets/horizontal_playlist_section.dart';
import 'widgets/top_playlist_grid.dart';

class HomeScreen extends StatelessWidget {
  final PlaylistStore playlistStore;
  final PlayerStore playerStore;
  final DownloadStore downloadStore;

  const HomeScreen({super.key, required this.playlistStore, required this.playerStore, required this.downloadStore});

  void _openPlaylist(BuildContext context, Playlist playlist) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlaylistDetailScreen(playlist: playlist, playerStore: playerStore, downloadStore: downloadStore),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: SafeArea(
          child: Observer(
            builder: (_) {
              if (playlistStore.loading) return const Center(child: CircularProgressIndicator());
              if (playlistStore.error != null) return Center(child: Text(playlistStore.error!));
              if (playlistStore.playlists.isEmpty) return const Center(child: Text('Nenhuma playlist encontrada'));

              final playlists = playlistStore.playlists.toList();
              final podcastPlaylists = playlists.where((p) => p.titulo.toLowerCase().contains('podcast')).toList();
              final musicPlaylists = playlists.where((p) => !p.titulo.toLowerCase().contains('podcast')).toList();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Row(
                      children: [
                        const CircleAvatar(backgroundColor: Colors.purple, child: Text('E')),
                        const SizedBox(width: 12),
                        const Expanded(child: CategoryTabs()),
                        IconButton(onPressed: playlistStore.loadPlaylists, icon: const Icon(Icons.refresh)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _HomeContent(playlists: playlists, onTap: (p) => _openPlaylist(context, p)),
                        _HomeContent(playlists: musicPlaylists, onTap: (p) => _openPlaylist(context, p)),
                        _HomeContent(playlists: podcastPlaylists.isEmpty ? playlists : podcastPlaylists, onTap: (p) => _openPlaylist(context, p)),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  final List<Playlist> playlists;
  final Function(Playlist) onTap;

  const _HomeContent({required this.playlists, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: TopPlaylistGrid(playlists: playlists.take(6).toList(), onTap: onTap)),
        SliverToBoxAdapter(child: HorizontalPlaylistSection(title: 'Suas músicas estão com saudade', playlists: playlists, onTap: onTap)),
        SliverToBoxAdapter(child: HorizontalPlaylistSection(title: 'Seus mixes por artista', playlists: playlists.reversed.toList(), onTap: onTap)),
        const SliverToBoxAdapter(child: SizedBox(height: 18)),
      ],
    );
  }
}
