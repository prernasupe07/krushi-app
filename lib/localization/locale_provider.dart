import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  static final LocaleProvider _instance = LocaleProvider._internal();
  
  String _currentLanguage = 'en';
  SharedPreferences? _prefs;

  LocaleProvider._internal();

  factory LocaleProvider() {
    return _instance;
  }

  String get currentLanguage => _currentLanguage;

  /// Initialize SharedPreferences and load saved language
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    _currentLanguage = _prefs?.getString('selected_language') ?? 'en';
    notifyListeners();
  }

  /// Change language and save to SharedPreferences
  Future<void> setLanguage(String languageCode) async {
    if (_currentLanguage != languageCode) {
      _currentLanguage = languageCode;
      await _prefs?.setString('selected_language', languageCode);
      notifyListeners();
    }
  }
}
