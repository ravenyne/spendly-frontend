import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceService {
  final SharedPreferences _preferences;

  SharedPreferenceService(this._preferences);

  static const String _themeKey = 'is_dark_mode';

  Future<void> saveTheme(bool isDarkMode) async {
    await _preferences.setBool(_themeKey, isDarkMode);
  }

  bool isDarkMode() {
    return _preferences.getBool(_themeKey) ?? false;
  }
}
