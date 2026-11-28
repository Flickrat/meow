import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguageOption {
  final String? code; // null = System Default
  final String nativeName;
  final String regionHint;

  const AppLanguageOption({
    required this.code,
    required this.nativeName,
    required this.regionHint,
  });
}

class LocaleController extends ChangeNotifier {
  static final LocaleController instance = LocaleController._();
  LocaleController._();

  static const String _prefLocaleKey = 'pref_app_locale_code';

  static const List<AppLanguageOption> options = [
    AppLanguageOption(code: null, nativeName: 'System Default', regionHint: 'Auto'),
    AppLanguageOption(code: 'en', nativeName: 'English', regionHint: 'Global'),
    AppLanguageOption(code: 'es', nativeName: 'Español', regionHint: 'LATAM / ES'),
    AppLanguageOption(code: 'pt', nativeName: 'Português', regionHint: 'Brazil / PT'),
    AppLanguageOption(code: 'ar', nativeName: 'العربية', regionHint: 'MENA'),
    AppLanguageOption(code: 'tr', nativeName: 'Türkçe', regionHint: 'MENA / TR'),
    AppLanguageOption(code: 'vi', nativeName: 'Tiếng Việt', regionHint: 'SEA'),
    AppLanguageOption(code: 'id', nativeName: 'Bahasa Indonesia', regionHint: 'SEA'),
    AppLanguageOption(code: 'th', nativeName: 'ไทย', regionHint: 'SEA'),
    AppLanguageOption(code: 'fil', nativeName: 'Filipino', regionHint: 'SEA'),
    AppLanguageOption(code: 'ms', nativeName: 'Bahasa Melayu', regionHint: 'SEA'),
    AppLanguageOption(code: 'fr', nativeName: 'Français', regionHint: 'Europe'),
    AppLanguageOption(code: 'de', nativeName: 'Deutsch', regionHint: 'Europe'),
    AppLanguageOption(code: 'it', nativeName: 'Italiano', regionHint: 'Europe'),
    AppLanguageOption(code: 'ja', nativeName: '日本語', regionHint: 'Japan'),
    AppLanguageOption(code: 'ko', nativeName: '한국어', regionHint: 'Korea'),
    AppLanguageOption(code: 'zh', nativeName: '中文', regionHint: 'Chinese'),
    AppLanguageOption(code: 'hi', nativeName: 'हिन्दी', regionHint: 'India'),
    AppLanguageOption(code: 'ru', nativeName: 'Русский', regionHint: 'CIS'),
  ];

  Locale? _locale;
  Locale? get locale => _locale;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefLocaleKey);
    if (saved != null && saved.isNotEmpty) {
      _locale = Locale(saved);
      notifyListeners();
    }
  }

  Future<void> setLocaleCode(String? code) async {
    final prefs = await SharedPreferences.getInstance();
    if (code == null || code.isEmpty) {
      _locale = null;
      await prefs.remove(_prefLocaleKey);
    } else {
      _locale = Locale(code);
      await prefs.setString(_prefLocaleKey, code);
    }
    notifyListeners();
  }
}
