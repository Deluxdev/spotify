import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:marquee/marquee.dart';
import '../../stores/player_store.dart';

class PlayerScreen extends StatefulWidget {
  final PlayerStore playerStore;
  const PlayerScreen({super.key, required this.playerStore});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  String formatDuration(int seconds) {
    final safe = seconds < 0 ? 0 : seconds;
    final minutes = safe ~/ 60;
    final remaining = safe % 60;
    return '$minutes:${remaining.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final track = widget.playerStore.currentTrack;
        if (track == null) {
          return const Scaffold(
              body: Center(child: Text('Nenhuma música tocando')));
        }

        final isVideo = widget.playerStore.videoMode;

        return Material(
          color: Colors.transparent,
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isVideo
                    ? [Colors.deepOrange.shade900, Colors.black]
                    : [const Color(0xFF121212), Colors.black],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Expanded(
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              IconButton(
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(Icons.keyboard_arrow_down,
                                      color: Colors.white)),
                              const Spacer(),
                              Expanded(
                                flex: 3,
                                child: Text(track.album,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white)),
                              ),
                              const Spacer(),
                              const Icon(Icons.more_vert, color: Colors.white),
                            ],
                          ),
                          const SizedBox(height: 28),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            child: Center(
                              key: ValueKey(track.id),
                              child: ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(isVideo ? 24 : 14),
                                child: Image.network(
                                  track.capaUrl,
                                  width: isVideo ? 320 : 305,
                                  height: isVideo ? 430 : 305,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                          Row(
                            children: [
                              Expanded(
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 300),
                                  child: Column(
                                    key: ValueKey(track.id),
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 35,
                                        child: track.nome.length > 15
                                            ? Marquee(
                                                text: track.nome,
                                                style: const TextStyle(
                                                    fontSize: 26,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white),
                                                scrollAxis: Axis.horizontal,
                                                blankSpace: 50.0,
                                                velocity: 30.0,
                                                pauseAfterRound:
                                                    const Duration(seconds: 3),
                                                startPadding: 10.0,
                                                accelerationDuration:
                                                    const Duration(seconds: 1),
                                                accelerationCurve:
                                                    Curves.linear,
                                                decelerationDuration:
                                                    const Duration(
                                                        milliseconds: 500),
                                                decelerationCurve:
                                                    Curves.easeOut,
                                              )
                                            : Text(
                                                track.nome,
                                                style: const TextStyle(
                                                    fontSize: 26,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text('${track.artista} • ${track.album}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              color: Colors.white70,
                                              fontSize: 16)),
                                    ],
                                  ),
                                ),
                              ),
                              IconButton(
                                  onPressed: widget.playerStore.toggleVideoMode,
                                  icon: Icon(
                                      isVideo
                                          ? Icons.music_note
                                          : Icons.video_library,
                                      color: Colors.white)),
                            ],
                          ),
                          const SizedBox(height: 14),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 4,
                              thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 6),
                              overlayShape: const RoundSliderOverlayShape(
                                  overlayRadius: 14),
                              activeTrackColor: Colors.white,
                              inactiveTrackColor: Colors.white24,
                              thumbColor: Colors.white,
                            ),
                            child: Slider(
                                value: widget.playerStore.progress,
                                onChanged: (value) => widget.playerStore
                                    .seekTo((track.duracao * value).toInt())),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                    formatDuration(widget.playerStore.position),
                                    style: const TextStyle(
                                        color: Colors.white70, fontSize: 12)),
                                Text(
                                    '-${formatDuration(track.duracao - widget.playerStore.position)}',
                                    style: const TextStyle(
                                        color: Colors.white70, fontSize: 12)),
                              ],
                            ),
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              const Icon(Icons.shuffle, color: Colors.white54),
                              const Icon(Icons.skip_previous,
                                  size: 40, color: Colors.white),
                              GestureDetector(
                                onTap: widget.playerStore.togglePlay,
                                child: Container(
                                  width: 72,
                                  height: 72,
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle),
                                  child: Icon(
                                      widget.playerStore.isPlaying
                                          ? Icons.pause
                                          : Icons.play_arrow,
                                      color: Colors.black,
                                      size: 42),
                                ),
                              ),
                              const Icon(Icons.skip_next,
                                  size: 40, color: Colors.white),
                              const Icon(Icons.repeat, color: Colors.white54),
                            ],
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
