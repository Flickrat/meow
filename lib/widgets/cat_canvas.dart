import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../controllers/studio_controller.dart';
import '../models/brush_style.dart';
import '../models/cat_voice.dart';
import '../models/draw_project.dart';
import '../theme/app_theme.dart';

class CatCanvas extends StatelessWidget {
  final StudioController controller;

  const CatCanvas({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final project = controller.project;
        final bgColor = project.backgroundColorValue != null
            ? Color(project.backgroundColorValue!)
            : AppColors.paperSurface;

        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;
            final playheadX = controller.playheadProgress * width;

            return ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Container(
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border, width: 2),
                ),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onPanStart: (details) {
                    final norm = Offset(
                      details.localPosition.dx / width,
                      details.localPosition.dy / height,
                    );
                    controller.startStroke(norm);
                  },
                  onPanUpdate: (details) {
                    final norm = Offset(
                      details.localPosition.dx / width,
                      details.localPosition.dy / height,
                    );
                    controller.updateStroke(norm);
                  },
                  onPanEnd: (_) => controller.endStroke(),
                  onPanCancel: () => controller.endStroke(),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (project.backgroundAsset != null)
                        Opacity(
                          opacity: 0.92,
                          child: Image.asset(
                            project.backgroundAsset!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => const SizedBox.shrink(),
                          ),
                        ),
                      CustomPaint(
                        painter: _CatCanvasPainter(
                          strokes: controller.currentStrokes,
                          activeStroke: controller.activeStroke,
                          steps: project.steps,
                          rows: project.rows,
                          showGrid: controller.showGrid,
                          showFilledCells: project.showFilledCells,
                          stepGrid: controller.currentStepGrid,
                          isPlaying: controller.isPlaying,
                          playheadProgress: controller.playheadProgress,
                          currentStep: controller.currentStep,
                          particles: controller.particles,
                          eraserCursor: controller.eraserCursor,
                        ),
                      ),
                      if (controller.isPlaying)
                        Positioned(
                          left: (playheadX - 24).clamp(4.0, math.max(4.0, width - 52)),
                          top: 4,
                          child: IgnorePointer(
                            child: SizedBox(
                              width: 48,
                              height: 48,
                              child: Image.asset(
                                project.playheadStickerAsset,
                                fit: BoxFit.contain,
                                errorBuilder: (_, _, _) => const Icon(
                                  Icons.music_note_rounded,
                                  color: AppColors.playheadLine,
                                  size: 32,
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (controller.currentStrokes.isEmpty &&
                          controller.activeStroke == null)
                        IgnorePointer(
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.paperSurface.withValues(alpha: 0.86),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: const Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.gesture_rounded,
                                    color: AppColors.accentOrange,
                                    size: 32,
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Draw a cat to make music!',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.ink,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Higher lines = higher meow pitch',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.inkMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _CatCanvasPainter extends CustomPainter {
  final List<DrawStroke> strokes;
  final DrawStroke? activeStroke;
  final int steps;
  final int rows;
  final bool showGrid;
  final bool showFilledCells;
  final Map<int, List<StepNoteEvent>> stepGrid;
  final bool isPlaying;
  final double playheadProgress;
  final int currentStep;
  final List<NoteParticle> particles;
  final Offset? eraserCursor;

  _CatCanvasPainter({
    required this.strokes,
    required this.activeStroke,
    required this.steps,
    required this.rows,
    required this.showGrid,
    required this.showFilledCells,
    required this.stepGrid,
    required this.isPlaying,
    required this.playheadProgress,
    required this.currentStep,
    required this.particles,
    required this.eraserCursor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (showGrid) {
      _drawGrid(canvas, size);
    }
    if (showFilledCells) {
      _drawFilledCells(canvas, size);
    }

    for (final stroke in strokes) {
      _drawStroke(canvas, size, stroke);
    }
    if (activeStroke != null) {
      _drawStroke(canvas, size, activeStroke!);
    }

    if (isPlaying) {
      _drawPlayhead(canvas, size);
    }

    if (particles.isNotEmpty) {
      _drawParticles(canvas, size);
    }

    if (eraserCursor != null) {
      final c = Offset(eraserCursor!.dx * size.width, eraserCursor!.dy * size.height);
      final radius = 0.045 * size.shortestSide;
      canvas.drawCircle(
        c,
        radius,
        Paint()
          ..color = AppColors.accentCoral.withValues(alpha: 0.16)
          ..style = PaintingStyle.fill,
      );
      canvas.drawCircle(
        c,
        radius,
        Paint()
          ..color = AppColors.accentCoral
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  void _drawGrid(Canvas canvas, Size size) {
    final stepW = size.width / steps;
    final rowH = size.height / rows;

    final minorPaint = Paint()
      ..color = AppColors.paperGrid.withValues(alpha: 0.55)
      ..strokeWidth = 0.8;
    final majorPaint = Paint()
      ..color = AppColors.paperGrid.withValues(alpha: 0.95)
      ..strokeWidth = 1.3;

    for (var s = 1; s < steps; s++) {
      final x = s * stepW;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        s % 4 == 0 ? majorPaint : minorPaint,
      );
    }

    for (var r = 1; r < rows; r++) {
      final y = r * rowH;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        r % 4 == 0 ? majorPaint : minorPaint,
      );
    }
  }

  void _drawFilledCells(Canvas canvas, Size size) {
    final stepW = size.width / steps;
    final rowH = size.height / rows;
    for (final entry in stepGrid.entries) {
      final isNow = isPlaying && entry.key == currentStep;
      for (final ev in entry.value) {
        final color = CatVoice.byIndex(ev.voiceIndex).color;
        final rect = Rect.fromLTWH(
          ev.step * stepW + 1,
          ev.row * rowH + 1,
          stepW - 2,
          rowH - 2,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, const Radius.circular(4)),
          Paint()
            ..color = color.withValues(alpha: isNow ? 0.65 : 0.25)
            ..style = PaintingStyle.fill,
        );
      }
    }
  }

  void _drawStroke(Canvas canvas, Size size, DrawStroke stroke) {
    if (stroke.points.isEmpty) return;
    final color = stroke.voice.color;
    final style = stroke.brushStyle;
    final width = stroke.strokeWidth * style.widthMultiplier;

    final pts = stroke.points
        .map((p) => Offset(p.dx * size.width, p.dy * size.height))
        .toList();

    if (pts.length == 1) {
      canvas.drawCircle(
        pts.first,
        width * 0.55,
        Paint()
          ..color = color.withValues(alpha: style.opacity)
          ..style = PaintingStyle.fill,
      );
      return;
    }

    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length - 1; i++) {
      final mid = Offset(
        (pts[i].dx + pts[i + 1].dx) * 0.5,
        (pts[i].dy + pts[i + 1].dy) * 0.5,
      );
      path.quadraticBezierTo(pts[i].dx, pts[i].dy, mid.dx, mid.dy);
    }
    path.lineTo(pts.last.dx, pts.last.dy);

    if (style.hasGlow) {
      canvas.drawPath(
        path,
        Paint()
          ..color = color.withValues(alpha: 0.4)
          ..style = PaintingStyle.stroke
          ..strokeWidth = width * 2.2
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }

    if (style == BrushStyle.crayon) {
      // Soft textured outer pass for crayon feel
      canvas.drawPath(
        path,
        Paint()
          ..color = color.withValues(alpha: 0.35)
          ..style = PaintingStyle.stroke
          ..strokeWidth = width * 1.35
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = color.withValues(alpha: style.opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void _drawPlayhead(Canvas canvas, Size size) {
    final x = playheadProgress * size.width;
    final stepW = size.width / steps;

    // Soft highlight band for active step
    if (currentStep >= 0) {
      canvas.drawRect(
        Rect.fromLTWH(currentStep * stepW, 0, stepW, size.height),
        Paint()..color = AppColors.playheadLine.withValues(alpha: 0.08),
      );
    }

    // Playhead vertical line
    canvas.drawLine(
      Offset(x, 0),
      Offset(x, size.height),
      Paint()
        ..color = AppColors.playheadLine.withValues(alpha: 0.88)
        ..strokeWidth = 2.6,
    );
  }

  void _drawParticles(Canvas canvas, Size size) {
    final now = DateTime.now().millisecondsSinceEpoch;
    for (final p in particles) {
      final age = ((now - p.createdAtMs) / 650.0).clamp(0.0, 1.0);
      final alpha = (1.0 - age).clamp(0.0, 1.0);
      final cx = p.normalizedPos.dx * size.width;
      final cy = p.normalizedPos.dy * size.height - age * 26.0;

      // Expanding ripple ring
      canvas.drawCircle(
        Offset(cx, p.normalizedPos.dy * size.height),
        6.0 + age * 18.0,
        Paint()
          ..color = p.color.withValues(alpha: alpha * 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2,
      );

      // Floating musical note glyph
      final tp = TextPainter(
        text: TextSpan(
          text: p.symbol,
          style: TextStyle(
            color: p.color.withValues(alpha: alpha),
            fontSize: 16 + age * 4,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(cx - tp.width / 2, cy - tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(covariant _CatCanvasPainter oldDelegate) => true;
}
