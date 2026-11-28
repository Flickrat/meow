import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/draw_project.dart';

class ProjectRepository {
  static const String _savedProjectsKey = 'draw_cat_saved_projects_v1';

  static const List<String> templateAssets = [
    'assets/sample_projects/cat_template_01_sleepy_cat_paper_bag.json',
    'assets/sample_projects/cat_template_02_cat_with_red_yarn.json',
    'assets/sample_projects/cat_template_03_cat_on_pillows.json',
    'assets/sample_projects/cat_template_04_cat_peeking_from_tin.json',
    'assets/sample_projects/cat_template_05_cat_asleep_on_cushion.json',
    'assets/sample_projects/cat_template_06_cat_hula_hoop.json',
    'assets/sample_projects/cat_template_07_cat_and_butterfly.json',
    'assets/sample_projects/cat_template_08_heart_paws.json',
    'assets/sample_projects/cat_template_09_cat_in_red_scarf.json',
    'assets/sample_projects/cat_template_10_cat_singing.json',
    'assets/sample_projects/cat_template_11_cat_on_back.json',
    'assets/sample_projects/cat_template_13_christmas_tree_cat.json',
    'assets/sample_projects/cat_template_14_cat_and_tins.json',
    'assets/sample_projects/cat_template_15_cat_with_laptop.json',
    'assets/sample_projects/cat_template_16_pizza_cat.json',
    'assets/sample_projects/cat_template_17_cat_stretching.json',
    'assets/sample_projects/cat_template_18_cat_and_green_balls.json',
    'assets/sample_projects/cat_template_20_seated_cat.json',
    'assets/sample_projects/cat_template_21_cat_under_book.json',
    'assets/sample_projects/cat_template_22_cat_on_branch.json',
    'assets/sample_projects/cat_template_23_cat_playing_with_yarn.json',
    'assets/sample_projects/cat_template_24_superhero_cat.json',
    'assets/sample_projects/cat_template_25_cat_in_cardboard_box.json',
    'assets/sample_projects/cat_template_26_group_of_cats.json',
    'assets/sample_projects/cat_template_27_cat_in_sunglasses.json',
    'assets/sample_projects/cat_template_28_angry_cat.json',
    'assets/sample_projects/cat_template_29_sleepy_gray_cat.json',
    'assets/sample_projects/cat_template_30_orange_cat_from_behind.json',
    'assets/sample_projects/cat_template_31_cat_sleeping_on_back.json',
    'assets/sample_projects/cat_template_32_cat_bending_down.json',
    'assets/sample_projects/cat_template_33_cat_hugging_fish.json',
    'assets/sample_projects/cat_template_34_cat_lying_paws_up.json',
    'assets/sample_projects/cat_template_35_cat_looking_up.json',
    'assets/sample_projects/cat_template_36_cat_with_yarn_ball.json',
    'assets/sample_projects/cat_template_37_wide_eyed_cat.json',
    'assets/sample_projects/cat_template_38_cats_cuddling.json',
    'assets/sample_projects/cat_template_39_cat_in_toast_hood.json',
  ];

  static const List<String> backgroundAssets = [
    'assets/backgrounds/bg_1.png',
    'assets/backgrounds/bg_2.png',
    'assets/backgrounds/bg_3.png',
    'assets/backgrounds/bg_4.png',
    'assets/backgrounds/bg_5.png',
    'assets/backgrounds/bg_6.png',
    'assets/backgrounds/bg_7.png',
    'assets/backgrounds/bg_8.png',
    'assets/backgrounds/bg_9.png',
    'assets/backgrounds/bg_10.png',
    'assets/backgrounds/bg_11.png',
    'assets/backgrounds/bg_12.png',
    'assets/backgrounds/bg_13.png',
    'assets/backgrounds/bg_14.png',
    'assets/backgrounds/bg_15.png',
  ];

  static const List<String> playheadStickers = [
    'assets/playhead_stickers/playhead_sticker_hang_0.webp',
    'assets/playhead_stickers/playhead_sticker_hang_1.webp',
    'assets/playhead_stickers/playhead_sticker_hang_2.webp',
    'assets/playhead_stickers/playhead_sticker_hang_3.webp',
    'assets/playhead_stickers/playhead_sticker_peek_0.webp',
    'assets/playhead_stickers/playhead_sticker_peek_1.webp',
    'assets/playhead_stickers/playhead_sticker_peek_2.webp',
    'assets/playhead_stickers/playhead_sticker_peek_3.webp',
    'assets/playhead_stickers/playhead_sticker_peek_4.webp',
    'assets/playhead_stickers/playhead_sticker_peek_5.webp',
  ];

  List<DrawProject>? _cachedTemplates;

  Future<List<DrawProject>> loadTemplates() async {
    if (_cachedTemplates != null) return _cachedTemplates!;
    final loaded = <DrawProject>[];
    for (final path in templateAssets) {
      try {
        final raw = await rootBundle.loadString(path);
        final map = jsonDecode(raw) as Map<String, dynamic>;
        loaded.add(DrawProject.fromJson(map, isTemplate: true));
      } catch (_) {
        // Skip any unreadable template gracefully.
      }
    }
    _cachedTemplates = loaded;
    return loaded;
  }

  Future<List<DrawProject>> loadUserProjects() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_savedProjectsKey) ?? const [];
    final projects = <DrawProject>[];
    for (final item in rawList) {
      try {
        final map = jsonDecode(item) as Map<String, dynamic>;
        projects.add(DrawProject.fromJson(map));
      } catch (_) {}
    }
    projects.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return projects;
  }

  Future<void> saveUserProject(DrawProject project) async {
    final existing = await loadUserProjects();
    final now = DateTime.now().millisecondsSinceEpoch;
    final updated = project.copyWith(
      updatedAt: now,
      isTemplate: false,
    );
    final idx = existing.indexWhere((p) => p.id == updated.id);
    if (idx >= 0) {
      existing[idx] = updated;
    } else {
      existing.insert(0, updated);
    }
    await _persistList(existing);
  }

  Future<void> deleteUserProject(String id) async {
    final existing = await loadUserProjects();
    existing.removeWhere((p) => p.id == id);
    await _persistList(existing);
  }

  Future<void> _persistList(List<DrawProject> projects) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = projects.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList(_savedProjectsKey, encoded);
  }
}
