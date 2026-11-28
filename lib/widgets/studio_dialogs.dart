import 'package:flutter/material.dart';

import '../controllers/studio_controller.dart';
import '../models/beat_genre.dart';
import '../models/brush_style.dart';
import '../models/musical_scale.dart';
import '../services/project_repository.dart';
import '../theme/app_theme.dart';

class StudioDialogs {
  static Future<void> showBpmSheet(
    BuildContext context,
    StudioController controller,
  ) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.paperSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final bpm = controller.project.bpm;
          final steps = controller.project.steps;
          return Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetHandle(),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Tempo (BPM)',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.accentOrange.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${bpm.round()} BPM',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.accentOrange,
                        ),
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: bpm,
                  min: 60,
                  max: 220,
                  divisions: 32,
                  activeColor: AppColors.accentOrange,
                  onChanged: controller.setBpm,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Loop Length (Steps)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [12, 16, 24, 32].map((s) {
                    return ChoiceChip(
                      label: Text('$s steps'),
                      selected: steps == s,
                      onSelected: (_) => controller.setSteps(s),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static Future<void> showScaleSheet(
    BuildContext context,
    StudioController controller,
  ) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.paperSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetHandle(),
                const SizedBox(height: 12),
                const Text(
                  'Musical Scale',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: MusicalScale.values.map((scale) {
                    final selected = controller.project.scale == scale;
                    return ChoiceChip(
                      label: Text(scale.displayName),
                      selected: selected,
                      onSelected: (_) {
                        controller.setScale(scale);
                        Navigator.pop(context);
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static Future<void> showKeySheet(
    BuildContext context,
    StudioController controller,
  ) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.paperSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final currentMidi = controller.project.rootMidi;
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetHandle(),
                const SizedBox(height: 12),
                Text(
                  'Root Key (${MusicalScale.midiToNoteLabel(currentMidi)})',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(12, (i) {
                    final midi = 48 + i; // C3..B3
                    final label = MusicalScale.noteNames[i];
                    return ChoiceChip(
                      label: Text(label),
                      selected: currentMidi % 12 == i,
                      onSelected: (_) {
                        controller.setRootMidi(midi);
                        Navigator.pop(context);
                      },
                    );
                  }),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static Future<void> showBeatSheet(
    BuildContext context,
    StudioController controller,
  ) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.paperSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final beats = controller.project.beats;
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetHandle(),
                const SizedBox(height: 12),
                const Text(
                  'Accompaniment Beats',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Drum Groove'),
                  subtitle: const Text('Kick, snare & hi-hat rhythm'),
                  value: beats.drum,
                  activeThumbColor: AppColors.accentOrange,
                  onChanged: (v) => controller.setBeats(beats.copyWith(drum: v)),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Bassline'),
                  subtitle: const Text('Warm low-end root progression'),
                  value: beats.bass,
                  activeThumbColor: AppColors.accentOrange,
                  onChanged: (v) => controller.setBeats(beats.copyWith(bass: v)),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Arpeggio'),
                  subtitle: const Text('Sparkly scale arpeggiator'),
                  value: beats.arpeggio,
                  activeThumbColor: AppColors.accentOrange,
                  onChanged: (v) => controller.setBeats(beats.copyWith(arpeggio: v)),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Beat Genre',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: BeatGenre.values.map((g) {
                    return ChoiceChip(
                      label: Text(g.label),
                      selected: beats.genre == g,
                      onSelected: (_) => controller.setBeats(
                        beats.copyWith(genre: g, drum: true),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static Future<void> showBrushSheet(
    BuildContext context,
    StudioController controller,
  ) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.paperSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetHandle(),
                const SizedBox(height: 12),
                const Text(
                  'Brush Style & Size',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: BrushStyle.values.map((style) {
                    return ChoiceChip(
                      label: Text(style.label),
                      selected: controller.brushStyle == style,
                      onSelected: (_) => controller.selectBrushStyle(style),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Text('Thickness', style: TextStyle(fontWeight: FontWeight.w700)),
                    Expanded(
                      child: Slider(
                        value: controller.strokeWidth,
                        min: 2.5,
                        max: 16.0,
                        activeColor: controller.selectedVoice.color,
                        onChanged: controller.setStrokeWidth,
                      ),
                    ),
                    Text('${controller.strokeWidth.round()}px'),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static Future<void> showBackgroundSheet(
    BuildContext context,
    StudioController controller,
  ) {
    const pastelColors = <Color>[
      AppColors.paperSurface,
      Color(0xFFFFF4E0),
      Color(0xFFEAF6FF),
      Color(0xFFFFEDF2),
      Color(0xFFEFF9F0),
      Color(0xFFF3EEFF),
      Color(0xFF23252D),
    ];

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.paperSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.58,
        maxChildSize: 0.82,
        builder: (context, scrollController) => ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              children: [
                _sheetHandle(),
                const SizedBox(height: 12),
                const Text(
                  'Paper & Backgrounds',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                const Text('Solid Paper Colors', style: TextStyle(fontSize: 14, color: AppColors.inkMuted)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: pastelColors.map((c) {
                    final selected = controller.project.backgroundAsset == null &&
                        (controller.project.backgroundColorValue ?? AppColors.paperSurface.toARGB32()) ==
                            c.toARGB32();
                    return GestureDetector(
                      onTap: () => controller.setBackgroundColor(c),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: c,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selected ? AppColors.accentOrange : AppColors.border,
                            width: selected ? 3 : 1.5,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                const Text('Illustrated Backgrounds', style: TextStyle(fontSize: 14, color: AppColors.inkMuted)),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: ProjectRepository.backgroundAssets.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, idx) {
                    final asset = ProjectRepository.backgroundAssets[idx];
                    final selected = controller.project.backgroundAsset == asset;
                    return GestureDetector(
                      onTap: () {
                        controller.setBackgroundAsset(asset);
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: selected ? AppColors.accentOrange : AppColors.border,
                            width: selected ? 3 : 1.5,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(11),
                          child: Image.asset(asset, fit: BoxFit.cover),
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  static Future<void> showPlayheadStickerSheet(
    BuildContext context,
    StudioController controller,
  ) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.paperSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetHandle(),
                const SizedBox(height: 12),
                const Text(
                  'Playhead Cat Sticker',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: ProjectRepository.playheadStickers.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, idx) {
                    final asset = ProjectRepository.playheadStickers[idx];
                    final selected = controller.project.playheadStickerAsset == asset;
                    return GestureDetector(
                      onTap: () {
                        controller.setPlayheadSticker(asset);
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: selected
                              ? AppColors.accentOrange.withValues(alpha: 0.16)
                              : AppColors.paperBg,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: selected ? AppColors.accentOrange : AppColors.border,
                            width: selected ? 2.5 : 1.2,
                          ),
                        ),
                        child: Image.asset(asset, fit: BoxFit.contain),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static Future<String?> showSaveProjectDialog(
    BuildContext context, {
    required String initialTitle,
  }) async {
    final textController = TextEditingController(text: initialTitle);
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.paperSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Save Cat Song'),
        content: TextField(
          controller: textController,
          autofocus: true,
          decoration: InputDecoration(
            labelText: 'Song Title',
            filled: true,
            fillColor: AppColors.paperBg,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.border),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final title = textController.text.trim();
              Navigator.pop(context, title.isEmpty ? initialTitle : title);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  static Widget _sheetHandle() {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: AppColors.border,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}
