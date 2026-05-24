import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../stores/download_store.dart';
import '../../stores/player_store.dart';
import '../player/player_screen.dart';

class LibraryScreen extends StatelessWidget {
  final DownloadStore downloadStore;
  final PlayerStore playerStore;

  const LibraryScreen(
      {super.key, required this.downloadStore, required this.playerStore});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Biblioteca'),
        actions: [
          Observer(
            builder: (_) => Row(
              children: [
                const Text('Offline'),
                Switch(
                    value: downloadStore.offlineMode,
                    onChanged: downloadStore.setOfflineMode),
              ],
            ),
          ),
        ],
      ),
      body: Observer(
        builder: (_) {
          if (downloadStore.musicasOffline.isEmpty) {
            return const Center(child: Text('Nenhuma música baixada'));
          }
          return ListView.builder(
            itemCount: downloadStore.musicasOffline.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (_, index) {
              final track = downloadStore.musicasOffline[index];
              return ListTile(
                onTap: () async {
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
                },
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(track.capaUrl,
                      width: 55, height: 55, fit: BoxFit.cover),
                ),
                title: Text(track.nome),
                subtitle: Text(
                    '${track.artista} • ${track.baixadaEm != null ? 'baixada' : 'offline'}'),
                trailing: const Icon(Icons.download_done),
              );
            },
          );
        },
      ),
    );
  }
}
