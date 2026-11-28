import 'dart:math' as math;

enum MusicalScale {
  pentatonic('PENTATONIC', 'Pentatonic', [0, 2, 4, 7, 9]),
  major('MAJOR', 'Major', [0, 2, 4, 5, 7, 9, 11]),
  minor('MINOR', 'Minor', [0, 2, 3, 5, 7, 8, 10]),
  minorPentatonic('MINOR_PENTATONIC', 'Minor Penta', [0, 3, 5, 7, 10]),
  blues('BLUES', 'Blues', [0, 3, 5, 6, 7, 10]),
  dorian('DORIAN', 'Dorian', [0, 2, 3, 5, 7, 9, 10]),
  phrygian('PHRYGIAN', 'Phrygian', [0, 1, 3, 5, 7, 8, 10]),
  lydian('LYDIAN', 'Lydian', [0, 2, 4, 6, 7, 9, 11]),
  mixolydian('MIXOLYDIAN', 'Mixolydian', [0, 2, 4, 5, 7, 9, 10]),
  harmonicMinor('HARMONIC_MINOR', 'Harmonic Minor', [0, 2, 3, 5, 7, 8, 11]),
  chromatic('CHROMATIC', 'Chromatic', [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]);

  final String id;
  final String displayName;
  final List<int> intervals;

  const MusicalScale(this.id, this.displayName, this.intervals);

  static MusicalScale fromId(String? id) {
    if (id == null) return MusicalScale.pentatonic;
    for (final s in MusicalScale.values) {
      if (s.id == id.toUpperCase()) return s;
    }
    return MusicalScale.pentatonic;
  }

  /// Maps a canvas row (0 = top/highest pitch, rows-1 = bottom/lowest pitch)
  /// to a MIDI note number quantized to this scale starting at [rootMidi].
  int rowToMidi({
    required int row,
    required int totalRows,
    required int rootMidi,
  }) {
    final clampedRow = row.clamp(0, totalRows - 1);
    final degreeFromBottom = (totalRows - 1) - clampedRow;
    // Map across ~2.5 octaves so melodies stay musical and comfortable for cat voices.
    final scaledDegree =
        ((degreeFromBottom / math.max(1, totalRows - 1)) * (intervals.length * 2.2))
            .round();
    final octave = scaledDegree ~/ intervals.length;
    final step = scaledDegree % intervals.length;
    return rootMidi + octave * 12 + intervals[step];
  }

  /// Converts a MIDI note number to frequency in Hz (A4 = 69 = 440 Hz).
  static double midiToFrequency(int midi) {
    return 440.0 * math.pow(2.0, (midi - 69) / 12.0);
  }

  /// Playback rate multiplier relative to a reference MIDI note (default C4 = 60).
  static double midiToPlaybackRate(int midi, {int baseMidi = 60}) {
    final rate = math.pow(2.0, (midi - baseMidi) / 12.0).toDouble();
    return rate.clamp(0.45, 2.5);
  }

  static const List<String> noteNames = [
    'C',
    'C#',
    'D',
    'D#',
    'E',
    'F',
    'F#',
    'G',
    'G#',
    'A',
    'A#',
    'B',
  ];

  static String midiToNoteLabel(int midi) {
    final name = noteNames[midi % 12];
    final octave = (midi ~/ 12) - 1;
    return '$name$octave';
  }
}
