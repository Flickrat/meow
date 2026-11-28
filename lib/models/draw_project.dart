import 'dart:ui';

import 'package:uuid/uuid.dart';

import 'beat_genre.dart';
import 'brush_style.dart';
import 'cat_voice.dart';
import 'musical_scale.dart';

class DrawStroke {
  final int voiceIndex;
  final String instrumentId;
  final DrawTool tool;
  final BrushStyle brushStyle;
  final double strokeWidth;
  /// Normalized canvas coordinates in [0.0, 1.0].
  final List<Offset> points;

  const DrawStroke({
    required this.voiceIndex,
    required this.instrumentId,
    this.tool = DrawTool.brush,
    this.brushStyle = BrushStyle.round,
    this.strokeWidth = 6.0,
    required this.points,
  });

  CatVoice get voice => CatVoice.byIndex(voiceIndex);

  DrawStroke copyWith({
    int? voiceIndex,
    String? instrumentId,
    DrawTool? tool,
    BrushStyle? brushStyle,
    double? strokeWidth,
    List<Offset>? points,
  }) {
    return DrawStroke(
      voiceIndex: voiceIndex ?? this.voiceIndex,
      instrumentId: instrumentId ?? this.instrumentId,
      tool: tool ?? this.tool,
      brushStyle: brushStyle ?? this.brushStyle,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      points: points ?? this.points,
    );
  }

  Map<String, dynamic> toJson() => {
        'instrument': instrumentId,
        'voice': voiceIndex,
        'tool': tool.id,
        'brushStyle': brushStyle.id,
        'strokeWidth': strokeWidth,
        'points': points
            .map((p) => [
                  double.parse(p.dx.toStringAsFixed(4)),
                  double.parse(p.dy.toStringAsFixed(4)),
                ])
            .toList(),
      };

  factory DrawStroke.fromJson(Map<String, dynamic> json) {
    final instrument = json['instrument'] as String? ?? 'SF_MARIMBA';
    final rawVoice = json['voice'];
    final voiceIdx = rawVoice is num
        ? rawVoice.toInt()
        : CatVoice.byInstrumentId(instrument).index;
    final rawPoints = (json['points'] as List<dynamic>? ?? const []);
    final parsedPoints = <Offset>[];
    for (final pt in rawPoints) {
      if (pt is List && pt.length >= 2) {
        final x = (pt[0] as num).toDouble().clamp(0.0, 1.0);
        final y = (pt[1] as num).toDouble().clamp(0.0, 1.0);
        parsedPoints.add(Offset(x, y));
      }
    }
    return DrawStroke(
      voiceIndex: voiceIdx,
      instrumentId: instrument,
      tool: DrawTool.fromId(json['tool'] as String?),
      brushStyle: BrushStyle.fromId(json['brushStyle'] as String?),
      strokeWidth: (json['strokeWidth'] as num?)?.toDouble() ?? 5.5,
      points: parsedPoints,
    );
  }
}

class DrawFrame {
  final String id;
  final List<DrawStroke> strokes;

  const DrawFrame({
    required this.id,
    required this.strokes,
  });

  DrawFrame copyWith({
    String? id,
    List<DrawStroke>? strokes,
  }) {
    return DrawFrame(
      id: id ?? this.id,
      strokes: strokes ?? this.strokes,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'strokes': strokes.map((s) => s.toJson()).toList(),
      };

  factory DrawFrame.fromJson(Map<String, dynamic> json) {
    final rawStrokes = json['strokes'] as List<dynamic>? ?? const [];
    return DrawFrame(
      id: json['id'] as String? ?? const Uuid().v4(),
      strokes: rawStrokes
          .whereType<Map<String, dynamic>>()
          .map(DrawStroke.fromJson)
          .toList(),
    );
  }
}

class StepNoteEvent {
  final int step;
  final int row;
  final int voiceIndex;
  final double normX;
  final double normY;

  const StepNoteEvent({
    required this.step,
    required this.row,
    required this.voiceIndex,
    required this.normX,
    required this.normY,
  });
}

class DrawProject {
  final String id;
  final String title;
  final int createdAt;
  final int updatedAt;
  final int steps;
  final int rows;
  final double bpm;
  final int rootMidi;
  final MusicalScale scale;
  final BeatSettings beats;
  final bool showFilledCells;
  final int selectedVoice;
  final String? backgroundAsset;
  final int? backgroundColorValue;
  final String playheadStickerAsset;
  final List<DrawFrame> frames;
  final bool isTemplate;

  const DrawProject({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    this.steps = 24,
    this.rows = 32,
    this.bpm = 120.0,
    this.rootMidi = 48,
    this.scale = MusicalScale.pentatonic,
    this.beats = const BeatSettings(),
    this.showFilledCells = false,
    this.selectedVoice = 0,
    this.backgroundAsset,
    this.backgroundColorValue,
    this.playheadStickerAsset = 'assets/playhead_stickers/playhead_sticker_hang_0.webp',
    required this.frames,
    this.isTemplate = false,
  });

  factory DrawProject.empty({String title = 'My Cat Song'}) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return DrawProject(
      id: const Uuid().v4(),
      title: title,
      createdAt: now,
      updatedAt: now,
      frames: [
        DrawFrame(id: const Uuid().v4(), strokes: const []),
      ],
    );
  }

  List<DrawStroke> get firstFrameStrokes =>
      frames.isEmpty ? const [] : frames.first.strokes;

  DrawProject copyWith({
    String? id,
    String? title,
    int? createdAt,
    int? updatedAt,
    int? steps,
    int? rows,
    double? bpm,
    int? rootMidi,
    MusicalScale? scale,
    BeatSettings? beats,
    bool? showFilledCells,
    int? selectedVoice,
    String? backgroundAsset,
    bool clearBackgroundAsset = false,
    int? backgroundColorValue,
    bool clearBackgroundColor = false,
    String? playheadStickerAsset,
    List<DrawFrame>? frames,
    bool? isTemplate,
  }) {
    return DrawProject(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      steps: steps ?? this.steps,
      rows: rows ?? this.rows,
      bpm: bpm ?? this.bpm,
      rootMidi: rootMidi ?? this.rootMidi,
      scale: scale ?? this.scale,
      beats: beats ?? this.beats,
      showFilledCells: showFilledCells ?? this.showFilledCells,
      selectedVoice: selectedVoice ?? this.selectedVoice,
      backgroundAsset:
          clearBackgroundAsset ? null : (backgroundAsset ?? this.backgroundAsset),
      backgroundColorValue: clearBackgroundColor
          ? null
          : (backgroundColorValue ?? this.backgroundColorValue),
      playheadStickerAsset: playheadStickerAsset ?? this.playheadStickerAsset,
      frames: frames ?? this.frames,
      isTemplate: isTemplate ?? this.isTemplate,
    );
  }

  /// Quantizes all strokes in [frameIndex] into a map of `step -> List<StepNoteEvent>`.
  /// Deduplicates dense points so each voice plays at most a clean musical chord per step.
  Map<int, List<StepNoteEvent>> buildStepGrid(int frameIndex) {
    if (frameIndex < 0 || frameIndex >= frames.length) return const {};
    final strokes = frames[frameIndex].strokes;
    final grid = <int, List<StepNoteEvent>>{};
    final seen = <String>{};

    for (final stroke in strokes) {
      if (stroke.tool == DrawTool.eraser || stroke.points.isEmpty) continue;
      final stepBuckets = <int, List<Offset>>{};
      for (final pt in stroke.points) {
        final step = (pt.dx * steps).floor().clamp(0, steps - 1);
        stepBuckets.putIfAbsent(step, () => <Offset>[]).add(pt);
      }
      for (final entry in stepBuckets.entries) {
        final step = entry.key;
        final pts = entry.value;
        // Pick the representative midpoint of this stroke inside this step column.
        final rep = pts[pts.length ~/ 2];
        final row = (rep.dy * rows).floor().clamp(0, rows - 1);
        final key = '$step:${stroke.voiceIndex}:${row ~/ 2}';
        if (seen.add(key)) {
          grid.putIfAbsent(step, () => <StepNoteEvent>[]).add(
                StepNoteEvent(
                  step: step,
                  row: row,
                  voiceIndex: stroke.voiceIndex,
                  normX: rep.dx,
                  normY: rep.dy,
                ),
              );
        }
      }
    }

    // Cap polyphony per step to 4 voices so busy templates sound musical and crisp.
    for (final entry in grid.entries) {
      if (entry.value.length > 4) {
        entry.value.sort((a, b) => a.row.compareTo(b.row));
        final thinned = <StepNoteEvent>[
          entry.value.first,
          entry.value[entry.value.length ~/ 3],
          entry.value[(entry.value.length * 2) ~/ 3],
          entry.value.last,
        ];
        grid[entry.key] = thinned;
      }
    }

    return grid;
  }

  Map<String, dynamic> toJson() => {
        'version': 1,
        'id': id,
        'title': title,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
        'steps': steps,
        'rows': rows,
        'bpm': bpm,
        'rootMidi': rootMidi,
        'scale': scale.id,
        'beats': beats.toJson(),
        'showFilledCells': showFilledCells,
        'selectedVoice': selectedVoice,
        'backgroundAsset': backgroundAsset,
        'backgroundColorValue': backgroundColorValue,
        'playheadStickerAsset': playheadStickerAsset,
        'frames': frames.map((f) => f.toJson()).toList(),
      };

  factory DrawProject.fromJson(
    Map<String, dynamic> json, {
    bool isTemplate = false,
  }) {
    final rawFrames = json['frames'] as List<dynamic>?;
    List<DrawFrame> parsedFrames;
    if (rawFrames != null && rawFrames.isNotEmpty) {
      parsedFrames = rawFrames
          .whereType<Map<String, dynamic>>()
          .map(DrawFrame.fromJson)
          .toList();
    } else {
      final rawStrokes = json['strokes'] as List<dynamic>? ?? const [];
      parsedFrames = [
        DrawFrame(
          id: const Uuid().v4(),
          strokes: rawStrokes
              .whereType<Map<String, dynamic>>()
              .map(DrawStroke.fromJson)
              .toList(),
        ),
      ];
    }

    return DrawProject(
      id: json['id'] as String? ?? const Uuid().v4(),
      title: json['title'] as String? ?? 'Cat Melody',
      createdAt: (json['createdAt'] as num?)?.toInt() ??
          DateTime.now().millisecondsSinceEpoch,
      updatedAt: (json['updatedAt'] as num?)?.toInt() ??
          DateTime.now().millisecondsSinceEpoch,
      steps: (json['steps'] as num?)?.toInt() ?? 24,
      rows: (json['rows'] as num?)?.toInt() ?? 32,
      bpm: (json['bpm'] as num?)?.toDouble() ?? 120.0,
      rootMidi: (json['rootMidi'] as num?)?.toInt() ?? 48,
      scale: MusicalScale.fromId(json['scale'] as String?),
      beats: BeatSettings.fromJson(json['beats'] as Map<String, dynamic>?),
      showFilledCells: json['showFilledCells'] == true,
      selectedVoice: (json['selectedVoice'] as num?)?.toInt() ?? 0,
      backgroundAsset: json['backgroundAsset'] as String?,
      backgroundColorValue: (json['backgroundColorValue'] as num?)?.toInt(),
      playheadStickerAsset: json['playheadStickerAsset'] as String? ??
          'assets/playhead_stickers/playhead_sticker_hang_0.webp',
      frames: parsedFrames,
      isTemplate: isTemplate,
    );
  }
}
