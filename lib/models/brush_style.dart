enum DrawTool {
  brush('BRUSH', 'Brush'),
  line('LINE', 'Line'),
  eraser('ERASER', 'Eraser');

  final String id;
  final String label;
  const DrawTool(this.id, this.label);

  static DrawTool fromId(String? id) {
    for (final t in DrawTool.values) {
      if (t.id == id?.toUpperCase()) return t;
    }
    return DrawTool.brush;
  }
}

enum BrushStyle {
  round('ROUND', 'Round', 1.0, 1.0, false),
  marker('MARKER', 'Marker', 1.45, 0.82, false),
  crayon('CRAYON', 'Crayon', 1.25, 0.92, false),
  watercolor('WATERCOLOR', 'Watercolor', 1.7, 0.45, false),
  neon('NEON', 'Neon Glow', 1.1, 1.0, true),
  fineliner('FINELINER', 'Fineliner', 0.55, 1.0, false);

  final String id;
  final String label;
  final double widthMultiplier;
  final double opacity;
  final bool hasGlow;

  const BrushStyle(
    this.id,
    this.label,
    this.widthMultiplier,
    this.opacity,
    this.hasGlow,
  );

  static BrushStyle fromId(String? id) {
    for (final s in BrushStyle.values) {
      if (s.id == id?.toUpperCase()) return s;
    }
    return BrushStyle.round;
  }
}
