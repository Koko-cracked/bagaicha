//import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageUtility {
  StorageUtility._(); // private constructor

  static SharedPreferences? _prefs;
  static final FlutterSecureStorage _secureStorage =
      const FlutterSecureStorage();

  /// Initialize SharedPreferences
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// ---------------------------
  /// String
  /// ---------------------------
  static Future<void> setString(String key, String value) async {
    await init();
    await _prefs!.setString(key, value);
  }

  static String? getString(String key) {
    if (_prefs == null) return null;
    return _prefs!.getString(key);
  }

  /// ---------------------------
  /// Integer
  /// ---------------------------
  static Future<void> setInt(String key, int value) async {
    await init();
    await _prefs!.setInt(key, value);
  }

  static int? getInt(String key) {
    if (_prefs == null) return null;
    return _prefs!.getInt(key);
  }

  /// ---------------------------
  /// Double
  /// ---------------------------
  static Future<void> setDouble(String key, double value) async {
    await init();
    await _prefs!.setDouble(key, value);
  }

  static double? getDouble(String key) {
    if (_prefs == null) return null;
    return _prefs!.getDouble(key);
  }

  /// ---------------------------
  /// Boolean
  /// ---------------------------
  static Future<void> setBool(String key, bool value) async {
    await init();
    await _prefs!.setBool(key, value);
  }

  static bool? getBool(String key) {
    if (_prefs == null) return null;
    return _prefs!.getBool(key);
  }

  /// ---------------------------
  /// List of Strings
  /// ---------------------------
  static Future<void> setStringList(String key, List<String> value) async {
    await init();
    await _prefs!.setStringList(key, value);
  }

  static List<String>? getStringList(String key) {
    if (_prefs == null) return null;
    return _prefs!.getStringList(key);
  }

  /// ---------------------------
  /// Remove / Clear
  /// ---------------------------
  static Future<void> removeKey(String key) async {
    await init();
    await _prefs!.remove(key);
  }

  static Future<void> clearAll() async {
    await init();
    await _prefs!.clear();
  }

  static bool containsKey(String key) {
    if (_prefs == null) return false;
    return _prefs!.containsKey(key);
  }

  /// ---------------------------
  /// Secure Storage (for sensitive info)
  /// ---------------------------
  static Future<void> setSecure(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  static Future<String?> getSecure(String key) async {
    return await _secureStorage.read(key: key);
  }

  static Future<void> deleteSecure(String key) async {
    await _secureStorage.delete(key: key);
  }

  static Future<void> clearSecure() async {
    await _secureStorage.deleteAll();
  }
}
