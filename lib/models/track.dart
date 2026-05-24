class Track {
  final String id;
  final String nome;
  final String artista;
  final String album;
  final int duracao;
  final String capaUrl;
  final DateTime? baixadaEm;

  Track({
    required this.id,
    required this.nome,
    required this.artista,
    required this.album,
    required this.duracao,
    required this.capaUrl,
    this.baixadaEm,
  });

  factory Track.fromJson(Map<String, dynamic> json) {
    return Track(
      id: json['id'] ?? '',
      nome: json['nome'] ?? '',
      artista: json['artista'] ?? '',
      album: json['album'] ?? '',
      duracao: json['duracao'] ?? 0,
      capaUrl: json['capaUrl'] ?? '',
      baixadaEm: json['baixadaEm'] != null ? DateTime.tryParse(json['baixadaEm']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'artista': artista,
      'album': album,
      'duracao': duracao,
      'capaUrl': capaUrl,
      'baixadaEm': baixadaEm?.toIso8601String(),
    };
  }

  Track copyWith({
    String? id,
    String? nome,
    String? artista,
    String? album,
    int? duracao,
    String? capaUrl,
    DateTime? baixadaEm,
  }) {
    return Track(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      artista: artista ?? this.artista,
      album: album ?? this.album,
      duracao: duracao ?? this.duracao,
      capaUrl: capaUrl ?? this.capaUrl,
      baixadaEm: baixadaEm ?? this.baixadaEm,
    );
  }
}
