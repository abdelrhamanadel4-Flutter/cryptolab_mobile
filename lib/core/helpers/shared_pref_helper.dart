import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Wrapper around local persistence, matching the reference project pattern.
class SharedPrefHelper {
  SharedPrefHelper._();

  static const String languageKey = 'app_language';
  static const String themeKey = 'app_theme';
  static const String onboardingKey = 'onboarding_done';

  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
  );

  static Future<void> setData(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  static Future<void> setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  static Future<bool?> getBool(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key);
  }

  static Future<void> removeData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  static Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  /// Chat keys are secrets on the device, so they use secure storage rather
  /// than SharedPreferences and are never written to Firestore.
  static Future<void> setSecret(String key, String value) =>
      _secureStorage.write(key: key, value: value);

  static Future<String?> getSecret(String key) => _secureStorage.read(key: key);

  static Future<void> deleteSecret(String key) =>
      _secureStorage.delete(key: key);
}
