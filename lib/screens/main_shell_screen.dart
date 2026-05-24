import 'package:flutter/material.dart';
import '../repositories/music_repository.dart';
import '../services/download_service.dart';
import '../services/preferences_service.dart';
import '../stores/download_store.dart';
import '../stores/player_store.dart';
import '../stores/playlist_store.dart';
import 'home/home_screen.dart';
import 'library/library_screen.dart';
import 'search/search_screen.dart';
import 'player/player_screen.dart';
import '../widgets/player_bar.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int currentIndex = 0;
  late final PlaylistStore playlistStore;
  late final PlayerStore playerStore;
  late final DownloadStore downloadStore;

  @override
  void initState() {
    super.initState();
    final preferencesService = PreferencesService();
    playlistStore = PlaylistStore(repository: MusicRepository());
    playerStore = PlayerStore(preferencesService: preferencesService);
    downloadStore = DownloadStore(
      downloadService: DownloadService(),
      preferencesService: preferencesService,
    );
    playlistStore.loadPlaylists();
    downloadStore.init();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
          playlistStore: playlistStore,
          playerStore: playerStore,
          downloadStore: downloadStore),
      SearchScreen(
          playlistStore: playlistStore,
          playerStore: playerStore,
          downloadStore: downloadStore),
      LibraryScreen(downloadStore: downloadStore, playerStore: playerStore),
    ];

    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PlayerBar(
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
          BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (value) => setState(() => currentIndex = value),
            backgroundColor: Colors.black,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home_filled), label: 'Início'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.search), label: 'Buscar'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.library_music_outlined),
                  label: 'Sua Biblioteca'),
            ],
          ),
        ],
      ),
    );
  }
}
