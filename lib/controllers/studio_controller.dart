import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import '../models/beat_genre.dart';
import '../models/brush_style.dart';
import '../models/cat_voice.dart';
import '../models/draw_project.dart';
import '../models/musical_scale.dart';
import '../services/cat_audio_engine.dart';
import '../services/project_repository.dart';

class NoteParticle {
  final Offset normalizedPos;
  final Color color;
  final int createdAtMs;
  final int voiceIndex;
  final String symbol;

  const NoteParticle({
    required this.normalizedPos,
    required this.color,
    required this.createdAtMs,
    required this.voiceIndex,
    required this.symbol,
  });
}

class StudioController extends ChangeNotifier {
  StudioController({
    required DrawProject initialProject,
    required ProjectRepository projectRepository,
    bool hapticsEnabled = true,
    bool showGrid = true,
  })  : _project = initialProject,
        _projectRepository = projectRepository,
        _hapticsEnabled = hapticsEnabled,
        _showGrid = showGrid,
        _selectedVoiceIndex = initialProject.selectedVoice.clamp(0, CatVoice.all.length - 1);

  final ProjectRepository _projectRepository;
  final CatAudioEngine _audio = CatAudioEngine.instance;

  DrawProject _project;
  int _currentFrameIndex = 0;
  int _selectedVoiceIndex;
  DrawTool _activeTool = DrawTool.brush;
  BrushStyle _brushStyle = BrushStyle.round;
  double _strokeWidth = 6.0;
  final bool _hapticsEnabled;
  bool _showGrid;

  DrawStroke? _activeStroke;
  Offset? _eraserCursor;
  bool _hasUnsavedChanges = false;

  final List<List<DrawStroke>> _undoStack = [];
  final List<List<DrawStroke>> _redoStack = [];

  // Playback state
  Timer? _playbackTimer;
  bool _isPlaying = false;
  double _playheadProgress = 0.0;
  int _lastTriggeredStep = -1;
  int _lastTickMs = 0;
  int _lastDrawSoundMs = 0;
  int _lastDrawRow = -1;

  // Cached step grid for current frame
  Map<int, List<StepNoteEvent>>? _cachedGrid;
  int _cachedGridFrameIndex = -1;

  // Floating particles
  final List<NoteParticle> _particles = [];
  static const List<String> _noteSymbols = ['♪', '♫', '★', '♡', '♬'];

  // Getters
  DrawProject get project => _project;
  int get currentFrameIndex => _currentFrameIndex;
  DrawFrame get currentFrame => _project.frames[_currentFrameIndex];
  List<DrawStroke> get currentStrokes => currentFrame.strokes;
  DrawStroke? get activeStroke => _activeStroke;
  Offset? get eraserCursor => _eraserCursor;
  int get selectedVoiceIndex => _selectedVoiceIndex;
  CatVoice get selectedVoice => CatVoice.byIndex(_selectedVoiceIndex);
  DrawTool get activeTool => _activeTool;
  BrushStyle get brushStyle => _brushStyle;
  double get strokeWidth => _strokeWidth;
  bool get isPlaying => _isPlaying;
  double get playheadProgress => _playheadProgress;
  int get currentStep => _lastTriggeredStep;
  bool get canUndo => _undoStack.isNotEmpty;
  bool get canRedo => _redoStack.isNotEmpty;
  bool get hasUnsavedChanges => _hasUnsavedChanges;
  bool get showGrid => _showGrid;
  List<NoteParticle> get particles => _particles;

  Map<int, List<StepNoteEvent>> get currentStepGrid {
    if (_cachedGrid == null || _cachedGridFrameIndex != _currentFrameIndex) {
      _cachedGrid = _project.buildStepGrid(_currentFrameIndex);
      _cachedGridFrameIndex = _currentFrameIndex;
    }
    return _cachedGrid!;
  }

  void _invalidateGrid() {
    _cachedGrid = null;
  }

  void _pushUndoSnapshot() {
    _undoStack.add(List<DrawStroke>.from(currentStrokes));
    if (_undoStack.length > 40) {
      _undoStack.removeAt(0);
    }
    _redoStack.clear();
  }

  void _updateCurrentFrameStrokes(List<DrawStroke> strokes) {
    final frames = List<DrawFrame>.from(_project.frames);
    frames[_currentFrameIndex] = frames[_currentFrameIndex].copyWith(strokes: strokes);
    _project = _project.copyWith(frames: frames);
    _hasUnsavedChanges = true;
    _invalidateGrid();
  }

  // --- Drawing gestures ---

  void startStroke(Offset normalizedPoint) {
    final clamped = Offset(
      normalizedPoint.dx.clamp(0.0, 1.0),
      normalizedPoint.dy.clamp(0.0, 1.0),
    );
    if (_activeTool == DrawTool.eraser) {
      _pushUndoSnapshot();
      _eraserCursor = clamped;
      _eraseNear(clamped);
      notifyListeners();
      return;
    }

    _activeStroke = DrawStroke(
      voiceIndex: _selectedVoiceIndex,
      instrumentId: selectedVoice.instrumentId,
      tool: _activeTool,
      brushStyle: _brushStyle,
      strokeWidth: _strokeWidth,
      points: [clamped],
    );
    _playDrawFeedback(clamped, force: true);
    notifyListeners();
  }

  void updateStroke(Offset normalizedPoint) {
    final clamped = Offset(
      normalizedPoint.dx.clamp(0.0, 1.0),
      normalizedPoint.dy.clamp(0.0, 1.0),
    );

    if (_activeTool == DrawTool.eraser) {
      _eraserCursor = clamped;
      _eraseNear(clamped);
      notifyListeners();
      return;
    }

    final current = _activeStroke;
    if (current == null) return;

    if (_activeTool == DrawTool.line) {
      final start = current.points.first;
      // Interpolate points along the straight line so musical playback hits every crossed step!
      final steps = math.max(2, ((clamped - start).distance * 60).round());
      final linePoints = List<Offset>.generate(steps + 1, (i) {
        final t = i / steps;
        return Offset.lerp(start, clamped, t)!;
      });
      _activeStroke = current.copyWith(points: linePoints);
    } else {
      final last = current.points.last;
      if ((clamped - last).distance < 0.004) return;
      _activeStroke = current.copyWith(points: [...current.points, clamped]);
    }

    _playDrawFeedback(clamped);
    notifyListeners();
  }

  void endStroke() {
    if (_activeTool == DrawTool.eraser) {
      _eraserCursor = null;
      notifyListeners();
      return;
    }

    final finished = _activeStroke;
    _activeStroke = null;
    if (finished != null && finished.points.isNotEmpty) {
      _pushUndoSnapshot();
      _updateCurrentFrameStrokes([...currentStrokes, finished]);
    }
    notifyListeners();
  }

  void _eraseNear(Offset target) {
    const eraseRadius = 0.045;
    final remaining = <DrawStroke>[];
    var changed = false;

    for (final stroke in currentStrokes) {
      final hit = stroke.points.any((pt) => (pt - target).distance <= eraseRadius);
      if (hit) {
        changed = true;
      } else {
        remaining.add(stroke);
      }
    }

    if (changed) {
      _updateCurrentFrameStrokes(remaining);
    }
  }

  void _playDrawFeedback(Offset normPos, {bool force = false}) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final row = (normPos.dy * _project.rows).floor().clamp(0, _project.rows - 1);
    if (!force && (now - _lastDrawSoundMs < 95 || (row == _lastDrawRow && now - _lastDrawSoundMs < 220))) {
      return;
    }
    _lastDrawSoundMs = now;
    _lastDrawRow = row;

    final midi = _project.scale.rowToMidi(
      row: row,
      totalRows: _project.rows,
      rootMidi: _project.rootMidi,
    );
    _audio.playCatNote(
      voice: selectedVoice,
      midi: midi,
      volume: 0.6,
      durationSec: 0.18,
    );
    _spawnParticle(normPos, selectedVoice);
  }

  void _spawnParticle(Offset normPos, CatVoice voice) {
    final now = DateTime.now().millisecondsSinceEpoch;
    _particles.add(
      NoteParticle(
        normalizedPos: normPos,
        color: voice.color,
        createdAtMs: now,
        voiceIndex: voice.index,
        symbol: _noteSymbols[(voice.index + now) % _noteSymbols.length],
      ),
    );
    if (_particles.length > 28) {
      _particles.removeRange(0, _particles.length - 28);
    }
  }

  void _pruneParticles(int nowMs) {
    _particles.removeWhere((p) => nowMs - p.createdAtMs > 650);
  }

  // --- Undo / Redo / Clear ---

  void undo() {
    if (_undoStack.isEmpty) return;
    _redoStack.add(List<DrawStroke>.from(currentStrokes));
    final prev = _undoStack.removeLast();
    _updateCurrentFrameStrokes(prev);
    if (_hapticsEnabled) HapticFeedback.lightImpact();
    notifyListeners();
  }

  void redo() {
    if (_redoStack.isEmpty) return;
    _undoStack.add(List<DrawStroke>.from(currentStrokes));
    final next = _redoStack.removeLast();
    _updateCurrentFrameStrokes(next);
    if (_hapticsEnabled) HapticFeedback.lightImpact();
    notifyListeners();
  }

  void clearCurrentFrame() {
    if (currentStrokes.isEmpty) return;
    _pushUndoSnapshot();
    _updateCurrentFrameStrokes(const []);
    if (_hapticsEnabled) HapticFeedback.mediumImpact();
    notifyListeners();
  }

  // --- Tool & Cat Voice Selection ---

  void selectVoice(int index, {bool previewSound = true}) {
    _selectedVoiceIndex = index.clamp(0, CatVoice.all.length - 1);
    if (_activeTool == DrawTool.eraser) {
      _activeTool = DrawTool.brush;
    }
    _project = _project.copyWith(selectedVoice: _selectedVoiceIndex);
    if (previewSound) {
      _audio.previewCatVoice(selectedVoice);
    }
    if (_hapticsEnabled) HapticFeedback.selectionClick();
    notifyListeners();
  }

  void selectTool(DrawTool tool) {
    _activeTool = tool;
    if (_hapticsEnabled) HapticFeedback.selectionClick();
    notifyListeners();
  }

  void selectBrushStyle(BrushStyle style) {
    _brushStyle = style;
    if (_activeTool == DrawTool.eraser) {
      _activeTool = DrawTool.brush;
    }
    notifyListeners();
  }

  void setStrokeWidth(double width) {
    _strokeWidth = width.clamp(2.5, 18.0);
    notifyListeners();
  }

  // --- Musical Settings ---

  void setBpm(double bpm) {
    _project = _project.copyWith(bpm: bpm.clamp(60.0, 220.0));
    _hasUnsavedChanges = true;
    notifyListeners();
  }

  void setScale(MusicalScale scale) {
    _project = _project.copyWith(scale: scale);
    _hasUnsavedChanges = true;
    notifyListeners();
  }

  void setRootMidi(int rootMidi) {
    _project = _project.copyWith(rootMidi: rootMidi.clamp(36, 72));
    _hasUnsavedChanges = true;
    notifyListeners();
  }

  void setSteps(int steps) {
    _project = _project.copyWith(steps: steps.clamp(8, 32));
    _hasUnsavedChanges = true;
    _invalidateGrid();
    notifyListeners();
  }

  void setBeats(BeatSettings beats) {
    _project = _project.copyWith(beats: beats);
    _hasUnsavedChanges = true;
    notifyListeners();
  }

  void setShowGrid(bool show) {
    _showGrid = show;
    notifyListeners();
  }

  void setShowFilledCells(bool show) {
    _project = _project.copyWith(showFilledCells: show);
    notifyListeners();
  }

  void setBackgroundAsset(String? asset) {
    _project = asset == null
        ? _project.copyWith(clearBackgroundAsset: true)
        : _project.copyWith(backgroundAsset: asset, clearBackgroundColor: true);
    _hasUnsavedChanges = true;
    notifyListeners();
  }

  void setBackgroundColor(Color? color) {
    _project = color == null
        ? _project.copyWith(clearBackgroundColor: true, clearBackgroundAsset: true)
        : _project.copyWith(
            backgroundColorValue: color.toARGB32(),
            clearBackgroundAsset: true,
          );
    _hasUnsavedChanges = true;
    notifyListeners();
  }

  void setPlayheadSticker(String asset) {
    _project = _project.copyWith(playheadStickerAsset: asset);
    _hasUnsavedChanges = true;
    notifyListeners();
  }

  void setTitle(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    _project = _project.copyWith(title: trimmed);
    _hasUnsavedChanges = true;
    notifyListeners();
  }

  // --- Multi-frame Timeline ---

  void selectFrame(int index) {
    if (index < 0 || index >= _project.frames.length) return;
    _currentFrameIndex = index;
    _undoStack.clear();
    _redoStack.clear();
    _invalidateGrid();
    notifyListeners();
  }

  void addFrame({bool duplicateCurrent = false}) {
    final newFrame = DrawFrame(
      id: const Uuid().v4(),
      strokes: duplicateCurrent ? List<DrawStroke>.from(currentStrokes) : const [],
    );
    final frames = [..._project.frames, newFrame];
    _project = _project.copyWith(frames: frames);
    _currentFrameIndex = frames.length - 1;
    _undoStack.clear();
    _redoStack.clear();
    _hasUnsavedChanges = true;
    _invalidateGrid();
    notifyListeners();
  }

  void deleteFrame(int index) {
    if (_project.frames.length <= 1) return;
    final frames = List<DrawFrame>.from(_project.frames)..removeAt(index);
    _project = _project.copyWith(frames: frames);
    _currentFrameIndex = _currentFrameIndex.clamp(0, frames.length - 1);
    _undoStack.clear();
    _redoStack.clear();
    _hasUnsavedChanges = true;
    _invalidateGrid();
    notifyListeners();
  }

  // --- Playback Engine ---

  void togglePlayback() {
    if (_isPlaying) {
      stopPlayback();
    } else {
      startPlayback();
    }
  }

  void startPlayback() {
    if (_isPlaying) return;
    _isPlaying = true;
    _lastTriggeredStep = -1;
    _lastTickMs = DateTime.now().millisecondsSinceEpoch;
    _playbackTimer?.cancel();
    _playbackTimer = Timer.periodic(const Duration(milliseconds: 16), _onPlaybackTick);
    notifyListeners();
  }

  void stopPlayback() {
    _isPlaying = false;
    _playbackTimer?.cancel();
    _playbackTimer = null;
    _playheadProgress = 0.0;
    _lastTriggeredStep = -1;
    _particles.clear();
    notifyListeners();
  }

  void _onPlaybackTick(Timer timer) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final dtSec = (now - _lastTickMs) / 1000.0;
    _lastTickMs = now;

    // 2 steps per beat (eighth notes) -> feels lively and matches 24-step templates at 120 BPM (~6s loop)
    final stepsPerSec = (_project.bpm / 60.0) * 2.0;
    final loopDurationSec = _project.steps / stepsPerSec;
    _playheadProgress += dtSec / loopDurationSec;

    if (_playheadProgress >= 1.0) {
      _playheadProgress -= 1.0;
      _lastTriggeredStep = -1;
      // Advance to next frame if multi-frame song
      if (_project.frames.length > 1) {
        _currentFrameIndex = (_currentFrameIndex + 1) % _project.frames.length;
        _invalidateGrid();
      }
    }

    final step = (_playheadProgress * _project.steps).floor().clamp(0, _project.steps - 1);
    if (step != _lastTriggeredStep) {
      _lastTriggeredStep = step;
      _triggerStep(step);
    }

    _pruneParticles(now);
    notifyListeners();
  }

  void _triggerStep(int step) {
    final events = currentStepGrid[step];
    if (events != null && events.isNotEmpty) {
      for (final ev in events) {
        final voice = CatVoice.byIndex(ev.voiceIndex);
        final midi = _project.scale.rowToMidi(
          row: ev.row,
          totalRows: _project.rows,
          rootMidi: _project.rootMidi,
        );
        _audio.playCatNote(
          voice: voice,
          midi: midi,
          volume: 0.72 / math.sqrt(events.length),
          durationSec: 0.24,
        );
        _spawnParticle(Offset(ev.normX, ev.normY), voice);
      }
    }

    // Optional accompaniment beats
    final beats = _project.beats;
    if (beats.drum) {
      final pattern = beats.genre.drumPattern;
      final hit = pattern[step % pattern.length];
      if (hit > 0) {
        _audio.playDrumHit(hit, volume: 0.50);
      }
    }
    if (beats.bass && step % 4 == 0) {
      final chordDegrees = [0, 0, 3, 4];
      final deg = chordDegrees[(step ~/ 4) % chordDegrees.length];
      final intervals = _project.scale.intervals;
      final semi = intervals[deg % intervals.length];
      _audio.playAccompanimentNote(
        midi: (_project.rootMidi - 12 + semi).clamp(32, 60),
        isBass: true,
        volume: 0.45,
      );
    }
    if (beats.arpeggio && step % 2 == 0) {
      final intervals = _project.scale.intervals;
      final semi = intervals[(step ~/ 2) % intervals.length];
      _audio.playAccompanimentNote(
        midi: (_project.rootMidi + 12 + semi).clamp(48, 84),
        isBass: false,
        volume: 0.32,
      );
    }
  }

  // --- Save ---

  Future<DrawProject> saveProject({String? newTitle}) async {
    final toSave = _project.copyWith(
      id: _project.isTemplate ? const Uuid().v4() : _project.id,
      title: newTitle ?? _project.title,
      isTemplate: false,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
    );
    await _projectRepository.saveUserProject(toSave);
    _project = toSave;
    _hasUnsavedChanges = false;
    notifyListeners();
    return toSave;
  }

  @override
  void dispose() {
    _playbackTimer?.cancel();
    super.dispose();
  }
}
