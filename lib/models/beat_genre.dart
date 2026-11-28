enum BeatGenre {
  pop('POP', 'Pop', [1, 0, 0, 0, 2, 0, 1, 0, 1, 0, 0, 0, 2, 0, 3, 0]),
  lofi('LOFI', 'Lo-Fi', [1, 0, 3, 0, 2, 0, 0, 3, 0, 1, 3, 0, 2, 0, 3, 0]),
  rock('ROCK', 'Rock', [1, 3, 1, 3, 2, 3, 0, 3, 1, 3, 1, 3, 2, 3, 1, 3]),
  techno('TECHNO', 'Techno', [1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 2]),
  edm('EDM', 'EDM', [1, 0, 3, 3, 2, 0, 3, 0, 1, 0, 3, 3, 2, 3, 3, 2]);

  final String id;
  final String label;
  /// 16-step pattern: 0 = rest, 1 = kick, 2 = snare, 3 = hi-hat
  final List<int> drumPattern;

  const BeatGenre(this.id, this.label, this.drumPattern);

  static BeatGenre fromId(String? id) {
    for (final g in BeatGenre.values) {
      if (g.id == id?.toUpperCase()) return g;
    }
    return BeatGenre.pop;
  }
}

class BeatSettings {
  final bool bass;
  final bool drum;
  final bool arpeggio;
  final BeatGenre genre;

  const BeatSettings({
    this.bass = false,
    this.drum = false,
    this.arpeggio = false,
    this.genre = BeatGenre.pop,
  });

  BeatSettings copyWith({
    bool? bass,
    bool? drum,
    bool? arpeggio,
    BeatGenre? genre,
  }) {
    return BeatSettings(
      bass: bass ?? this.bass,
      drum: drum ?? this.drum,
      arpeggio: arpeggio ?? this.arpeggio,
      genre: genre ?? this.genre,
    );
  }

  Map<String, dynamic> toJson() => {
        'bass': bass,
        'drum': drum,
        'arpeggio': arpeggio,
        'genre': genre.id,
      };

  factory BeatSettings.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const BeatSettings();
    return BeatSettings(
      bass: json['bass'] == true,
      drum: json['drum'] == true,
      arpeggio: json['arpeggio'] == true,
      genre: BeatGenre.fromId(json['genre'] as String?),
    );
  }
}
