import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:myapp/l10n/en.dart';
import 'package:myapp/l10n/hi.dart';
import 'package:myapp/l10n/kn.dart';

class TranslationService with ChangeNotifier {
  Locale _currentLocale = const Locale('en');
  bool _isInitialized = false;

  final Map<String, Map<String, String>> _translations = {
    'en': en,
    'hi': hi,
    'kn': kn,
  };

  Locale get currentLocale => _currentLocale;
  bool get isInitialized => _isInitialized;

  Future<void> initialize() async {
    if (_isInitialized) return;
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString('languageCode');
    if (languageCode != null && _translations.containsKey(languageCode)) {
      _currentLocale = Locale(languageCode);
    }
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    if (_translations.containsKey(locale.languageCode)) {
      _currentLocale = locale;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('languageCode', locale.languageCode);
      notifyListeners();
    }
  }

  String translate(String key, {Map<String, String>? args}) {
    // Fallback to English if a key is missing in the current language
    String text = _translations[_currentLocale.languageCode]?[key] ?? _translations['en']?[key] ?? key;

    if (args != null) {
      args.forEach((argKey, argValue) {
        text = text.replaceAll('{$argKey}', argValue);
      });
    }
    return text;
  }
}