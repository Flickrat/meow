import 'package:flutter/material.dart';

import '../controllers/studio_controller.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/brush_style.dart';
import '../models/draw_project.dart';
import '../models/musical_scale.dart';
import '../services/ad_service.dart';
import '../services/cat_audio_engine.dart';
import '../services/project_repository.dart';
import '../services/rate_service.dart';
import '../services/settings_repository.dart';
import '../services/vip_service.dart';
import '../theme/app_theme.dart';
import '../widgets/cat_canvas.dart';
import '../widgets/cat_voice_bar.dart';
import '../widgets/studio_dialogs.dart';
import 'paywall_screen.dart';

class StudioScreen extends StatefulWidget {
  final DrawProject project;
  final ProjectRepository projectRepository;
  final SettingsRepository settingsRepository;
  final bool autoPlay;

  const StudioScreen({
    super.key,
    required this.project,
    required this.projectRepository,
    required this.settingsRepository,
    this.autoPlay = false,
  });

  @override
  State<StudioScreen> createState() => _StudioScreenState();
}

class _StudioScreenState extends State<StudioScreen> {
  late final StudioController _controller;

  @override
  void initState() {
    super.initState();
    _controller = StudioController(
      initialProject: widget.project,
      projectRepository: widget.projectRepository,
    );
    _loadPrefs();
    if (widget.autoPlay) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.startPlayback();
      });
    }
  }

  Future<void> _loadPrefs() async {
    final showGrid = await widget.settingsRepository.getShowGrid();
    final useRealSamples = await widget.settingsRepository.getUseRealSamples();
    CatAudioEngine.instance.useRealSamples = useRealSamples;
    if (mounted) {
      _controller.setShowGrid(showGrid);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final l10n = AppLocalizations.of(context);
    final title = await StudioDialogs.showSaveProjectDialog(
      context,
      initialTitle: _controller.project.title,
    );
    if (title == null || !mounted) return;
    await _controller.saveProject(newTitle: title);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.savedToLibrary(title)),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
      ),
    );
    // App Store-compliant rate prompt after positive save milestone (throttled)
    await RateService.instance.recordPositiveActionAndMaybePrompt(context);
  }

  Future<void> _handleRewardedBonusBackground() async {
    final l10n = AppLocalizations.of(context);
    if (VipService.instance.isVip) {
      StudioDialogs.showBackgroundSheet(context, _controller);
      return;
    }

    final shown = await AdService.instance.showRewardedAd(
      onRewardEarned: () {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.rewardEarned),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.accentMint,
          ),
        );
        StudioDialogs.showBackgroundSheet(context, _controller);
      },
    );

    if (!shown && mounted) {
      // If no ad is loaded yet (e.g. offline/desktop), open sheet smoothly.
      StudioDialogs.showBackgroundSheet(context, _controller);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: Listenable.merge([_controller, VipService.instance]),
      builder: (context, _) {
        final project = _controller.project;
        final beats = project.beats;
        final anyBeatOn = beats.drum || beats.bass || beats.arpeggio;
        final isVip = VipService.instance.isVip;

        return Scaffold(
          backgroundColor: AppColors.paperBg,
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              onPressed: () {
                _controller.stopPlayback();
                Navigator.pop(context, true);
              },
            ),
            title: GestureDetector(
              onTap: _handleSave,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      project.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 17),
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.edit_rounded, size: 15, color: AppColors.inkMuted),
                ],
              ),
            ),
            actions: [
              if (!isVip)
                IconButton(
                  tooltip: l10n.vipTitle,
                  onPressed: () => PaywallScreen.show(context),
                  icon: const Icon(
                    Icons.workspace_premium_rounded,
                    color: AppColors.accentOrange,
                  ),
                ),
              IconButton(
                tooltip: 'Undo',
                onPressed: _controller.canUndo ? _controller.undo : null,
                icon: const Icon(Icons.undo_rounded),
              ),
              IconButton(
                tooltip: 'Redo',
                onPressed: _controller.canRedo ? _controller.redo : null,
                icon: const Icon(Icons.redo_rounded),
              ),
              IconButton(
                tooltip: l10n.save,
                onPressed: _handleSave,
                icon: const Icon(Icons.bookmark_add_rounded, color: AppColors.accentOrange),
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert_rounded),
                color: AppColors.paperSurface,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                onSelected: (value) {
                  switch (value) {
                    case 'bg':
                      _handleRewardedBonusBackground();
                      break;
                    case 'sticker':
                      StudioDialogs.showPlayheadStickerSheet(context, _controller);
                      break;
                    case 'grid':
                      _controller.setShowGrid(!_controller.showGrid);
                      break;
                    case 'cells':
                      _controller.setShowFilledCells(!project.showFilledCells);
                      break;
                    case 'clear':
                      _controller.clearCurrentFrame();
                      break;
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'bg',
                    child: ListTile(
                      dense: true,
                      leading: const Icon(Icons.wallpaper_rounded),
                      title: Text(isVip ? 'Background' : 'Background (${l10n.watchAdToUnlock})'),
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'sticker',
                    child: ListTile(
                      dense: true,
                      leading: Icon(Icons.pets_rounded),
                      title: Text('Playhead Cat'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'grid',
                    child: ListTile(
                      dense: true,
                      leading: Icon(
                        _controller.showGrid ? Icons.grid_on_rounded : Icons.grid_off_rounded,
                      ),
                      title: Text(_controller.showGrid ? 'Hide Grid' : 'Show Grid'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'cells',
                    child: ListTile(
                      dense: true,
                      leading: const Icon(Icons.apps_rounded),
                      title: Text(
                        project.showFilledCells ? 'Hide Note Cells' : 'Show Note Cells',
                      ),
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'clear',
                    child: ListTile(
                      dense: true,
                      leading: Icon(Icons.delete_outline_rounded, color: AppColors.accentCoral),
                      title: Text('Clear Frame', style: TextStyle(color: AppColors.accentCoral)),
                    ),
                  ),
                ],
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: Column(
              children: [
                _buildFrameStrip(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                    child: CatCanvas(controller: _controller),
                  ),
                ),
                _buildMusicControlsBar(l10n, project, anyBeatOn),
                const SizedBox(height: 6),
                _buildToolsRow(l10n),
                const SizedBox(height: 6),
                CatVoiceBar(
                  selectedIndex: _controller.selectedVoiceIndex,
                  onSelect: _controller.selectVoice,
                ),
                const SizedBox(height: 4),
                const AdBannerSlot(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFrameStrip() {
    final frames = _controller.project.frames;
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: frames.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          if (index == frames.length) {
            return ActionChip(
              avatar: const Icon(Icons.add_rounded, size: 16),
              label: const Text('Frame', style: TextStyle(fontSize: 12)),
              onPressed: () => _controller.addFrame(),
              visualDensity: VisualDensity.compact,
            );
          }
          final isSelected = index == _controller.currentFrameIndex;
          return GestureDetector(
            onLongPress: frames.length > 1
                ? () => _controller.deleteFrame(index)
                : null,
            child: ChoiceChip(
              label: Text(
                'Frame ${index + 1}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
              selected: isSelected,
              onSelected: (_) => _controller.selectFrame(index),
              visualDensity: VisualDensity.compact,
            ),
          );
        },
      ),
    );
  }

  Widget _buildMusicControlsBar(
    AppLocalizations l10n,
    DrawProject project,
    bool anyBeatOn,
  ) {
    return SizedBox(
      height: 46,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          FilledButton.icon(
            onPressed: _controller.togglePlayback,
            style: FilledButton.styleFrom(
              backgroundColor: _controller.isPlaying
                  ? AppColors.accentCoral
                  : AppColors.accentOrange,
              padding: const EdgeInsets.symmetric(horizontal: 18),
            ),
            icon: Icon(
              _controller.isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
              size: 22,
            ),
            label: Text(_controller.isPlaying ? l10n.stop : l10n.play),
          ),
          const SizedBox(width: 8),
          _pillButton(
            icon: Icons.speed_rounded,
            label: '${project.bpm.round()} BPM',
            onTap: () => StudioDialogs.showBpmSheet(context, _controller),
          ),
          const SizedBox(width: 6),
          _pillButton(
            icon: Icons.music_note_rounded,
            label: project.scale.displayName,
            onTap: () => StudioDialogs.showScaleSheet(context, _controller),
          ),
          const SizedBox(width: 6),
          _pillButton(
            icon: Icons.piano_rounded,
            label: 'Key ${MusicalScale.midiToNoteLabel(project.rootMidi)}',
            onTap: () => StudioDialogs.showKeySheet(context, _controller),
          ),
          const SizedBox(width: 6),
          _pillButton(
            icon: Icons.graphic_eq_rounded,
            label: anyBeatOn ? '${l10n.beats}: ${project.beats.genre.label}' : l10n.beats,
            highlighted: anyBeatOn,
            onTap: () => StudioDialogs.showBeatSheet(context, _controller),
          ),
        ],
      ),
    );
  }

  Widget _buildToolsRow(AppLocalizations l10n) {
    final tool = _controller.activeTool;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          _toolChip(
            icon: Icons.brush_rounded,
            label: _controller.brushStyle.label,
            selected: tool == DrawTool.brush,
            onTap: () {
              if (tool == DrawTool.brush) {
                StudioDialogs.showBrushSheet(context, _controller);
              } else {
                _controller.selectTool(DrawTool.brush);
              }
            },
          ),
          const SizedBox(width: 6),
          _toolChip(
            icon: Icons.show_chart_rounded,
            label: l10n.line,
            selected: tool == DrawTool.line,
            onTap: () => _controller.selectTool(DrawTool.line),
          ),
          const SizedBox(width: 6),
          _toolChip(
            icon: Icons.cleaning_services_rounded,
            label: l10n.eraser,
            selected: tool == DrawTool.eraser,
            onTap: () => _controller.selectTool(DrawTool.eraser),
          ),
          const Spacer(),
          IconButton(
            tooltip: 'Brush Settings',
            style: IconButton.styleFrom(
              backgroundColor: AppColors.paperSurface,
              side: const BorderSide(color: AppColors.border),
            ),
            onPressed: () => StudioDialogs.showBrushSheet(context, _controller),
            icon: const Icon(Icons.tune_rounded, size: 19),
          ),
          const SizedBox(width: 6),
          IconButton(
            tooltip: 'Playhead Cat',
            style: IconButton.styleFrom(
              backgroundColor: AppColors.paperSurface,
              side: const BorderSide(color: AppColors.border),
            ),
            onPressed: () => StudioDialogs.showPlayheadStickerSheet(context, _controller),
            icon: const Icon(Icons.pets_rounded, size: 19, color: AppColors.accentOrange),
          ),
        ],
      ),
    );
  }

  Widget _pillButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool highlighted = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: highlighted
              ? AppColors.accentMint.withValues(alpha: 0.22)
              : AppColors.paperSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: highlighted ? AppColors.accentMint : AppColors.border,
            width: 1.4,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppColors.ink),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _toolChip({
    required IconData icon,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : AppColors.paperSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? AppColors.ink : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? Colors.white : AppColors.ink,
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
