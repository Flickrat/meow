import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepository {
  static const _keyHaptics = 'pref_haptics';
  static const _keyShowGrid = 'pref_show_grid';
  static const _keyUseRealSamples = 'pref_use_real_samples';
  static const _keyDefaultSticker = 'pref_default_sticker';

  Future<bool> getHapticsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyHaptics) ?? true;
  }

  Future<void> setHapticsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyHaptics, enabled);
  }

  Future<bool> getShowGrid() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyShowGrid) ?? true;
  }

  Future<void> setShowGrid(bool show) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyShowGrid, show);
  }

  Future<bool> getUseRealSamples() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyUseRealSamples) ?? false;
  }

  Future<void> setUseRealSamples(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyUseRealSamples, value);
  }

  Future<String> getDefaultSticker() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyDefaultSticker) ??
        'assets/playhead_stickers/playhead_sticker_hang_0.webp';
  }

  Future<void> setDefaultSticker(String asset) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyDefaultSticker, asset);
  }
}
