import 'package:flutter/material.dart';

import '../models/draw_project.dart';
import '../theme/app_theme.dart';

class ProjectThumbnail extends StatelessWidget {
  final DrawProject project;
  final double borderRadius;

  const ProjectThumbnail({
    super.key,
    required this.project,
    this.borderRadius = 16,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = project.backgroundColorValue != null
        ? Color(project.backgroundColorValue!)
        : AppColors.paperSurface;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        color: bgColor,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (project.backgroundAsset != null)
              Opacity(
                opacity: 0.75,
                child: Image.asset(
                  project.backgroundAsset!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            CustomPaint(
              painter: _ThumbnailPainter(strokes: project.firstFrameStrokes),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThumbnailPainter extends CustomPainter {
  final List<DrawStroke> strokes;

  const _ThumbnailPainter({required this.strokes});

  @override
  void paint(Canvas canvas, Size size) {
    // Subtle graph paper backdrop
    final gridPaint = Paint()
      ..color = AppColors.paperGrid.withValues(alpha: 0.5)
      ..strokeWidth = 0.6;
    const cols = 8;
    const rows = 8;
    for (var i = 1; i < cols; i++) {
      final x = size.width * (i / cols);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (var j = 1; j < rows; j++) {
      final y = size.height * (j / rows);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final strokeScale = (size.shortestSide / 240.0).clamp(0.45, 1.4);
    for (final stroke in strokes) {
      if (stroke.points.isEmpty) continue;
      final paint = Paint()
        ..color = stroke.voice.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = (stroke.strokeWidth * strokeScale).clamp(1.6, 5.0)
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      if (stroke.points.length == 1) {
        final p = stroke.points.first;
        canvas.drawCircle(
          Offset(p.dx * size.width, p.dy * size.height),
          paint.strokeWidth * 0.6,
          paint..style = PaintingStyle.fill,
        );
        continue;
      }

      final path = Path()
        ..moveTo(
          stroke.points.first.dx * size.width,
          stroke.points.first.dy * size.height,
        );
      for (var i = 1; i < stroke.points.length; i++) {
        path.lineTo(
          stroke.points[i].dx * size.width,
          stroke.points[i].dy * size.height,
        );
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ThumbnailPainter oldDelegate) =>
      oldDelegate.strokes != strokes;
}
