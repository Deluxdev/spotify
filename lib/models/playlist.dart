import 'track.dart';

class Playlist {
  final String id;
  final String titulo;
  final String descricao;
  final String capaUrl;
  final String autor;
  final List<Track> tracks;

  Playlist({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.capaUrl,
    required this.autor,
    required this.tracks,
  });

  factory Playlist.fromJson(Map<String, dynamic> json) {
    return Playlist(
      id: json['id'] ?? '',
      titulo: json['titulo'] ?? '',
      descricao: json['descricao'] ?? '',
      capaUrl: json['capaUrl'] ?? '',
      autor: json['autor'] ?? '',
      tracks: (json['tracks'] as List<dynamic>? ?? [])
          .map((item) => Track.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'descricao': descricao,
      'capaUrl': capaUrl,
      'autor': autor,
      'tracks': tracks.map((track) => track.toJson()).toList(),
    };
  }
}
