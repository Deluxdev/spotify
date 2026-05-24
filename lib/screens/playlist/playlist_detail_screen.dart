import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../models/playlist.dart';
import '../../models/track.dart';
import '../../stores/download_store.dart';
import '../../stores/player_store.dart';
import '../../widgets/player_bar.dart';
import '../player/player_screen.dart';

class PlaylistDetailScreen extends StatelessWidget {
  final Playlist playlist;
  final PlayerStore playerStore;
  final DownloadStore downloadStore;

  const PlaylistDetailScreen(
      {super.key,
      required this.playlist,
      required this.playerStore,
      required this.downloadStore});

  Future<void> _openPlayer(BuildContext context, Track track) async {
    await playerStore.playTrack(track);
    if (!context.mounted) return;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      elevation: 0,
      builder: (_) => PlayerScreen(playerStore: playerStore),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      bottomNavigationBar: PlayerBar(
        playerStore: playerStore,
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            useRootNavigator: true,
            useSafeArea: false,
            backgroundColor: Colors.transparent,
            barrierColor: Colors.black.withValues(alpha: 0.5),
            elevation: 0,
            builder: (_) => PlayerScreen(playerStore: playerStore),
          );
        },
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 460,
            pinned: true,
            backgroundColor:
                const Color(0xFF404828), // Tom de verde oliva escuro
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF505838), Color(0xFF121212)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                child: const Row(
                                  children: [
                                    Icon(Icons.search,
                                        color: Colors.white, size: 20),
                                    SizedBox(width: 8),
                                    Text('Encontrar nesta página',
                                        style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 14)),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              height: 40,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              alignment: Alignment.center,
                              child: const Text('Classificar',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      Center(
                        child: Container(
                          width: 240,
                          height: 240,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.5),
                                blurRadius: 40,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Hero(
                            tag: 'playlist_image_${playlist.id}',
                            child: Image.network(playlist.capaUrl,
                                fit: BoxFit.cover),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              playlist.descricao,
                              style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  height: 1.4),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF1DB954),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.star,
                                      size: 12, color: Colors.black),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  playlist.autor,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              '603.188 salvamentos • 2h 27m',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Observer(
              builder: (_) {
                final downloaded =
                    downloadStore.isPlaylistDownloaded(playlist.id);
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle,
                          color: Colors.green[400], size: 28),
                      const SizedBox(width: 20),
                      IconButton(
                        onPressed: downloadStore.baixando
                            ? null
                            : () => downloadStore.downloadPlaylist(playlist),
                        icon: Icon(
                          downloaded
                              ? Icons.download_done
                              : Icons.download_for_offline_outlined,
                          color: downloaded ? Colors.green : Colors.white70,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.more_vert,
                          color: Colors.white70, size: 28),
                      const Spacer(),
                      const Icon(Icons.shuffle,
                          color: Colors.white70, size: 28),
                      const SizedBox(width: 16),
                      GestureDetector(
                        onTap: playlist.tracks.isEmpty
                            ? null
                            : () => _openPlayer(context, playlist.tracks.first),
                        child: Container(
                          width: 56,
                          height: 56,
                          decoration: const BoxDecoration(
                            color: Color(0xFF1DB954),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.play_arrow,
                              color: Colors.black, size: 32),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: Text(
                'Músicas',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SliverList.builder(
            itemCount: playlist.tracks.length,
            itemBuilder: (_, index) {
              final track = playlist.tracks[index];
              return Observer(
                builder: (_) => ListTile(
                  onTap: () => _openPlayer(context, track),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(track.capaUrl,
                        width: 55, height: 55, fit: BoxFit.cover),
                  ),
                  title: Text(track.nome),
                  subtitle: Text('${track.artista} • ${track.album}'),
                  trailing: IconButton(
                    icon: Icon(downloadStore.isTrackDownloaded(track.id)
                        ? Icons.download_done
                        : Icons.download),
                    onPressed: () => downloadStore.downloadTrack(track),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
