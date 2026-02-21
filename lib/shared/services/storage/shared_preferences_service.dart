import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

/// SharedPreferences implementation of StorageService
class SharedPreferencesService implements StorageService {
  SharedPreferencesService._();

  static SharedPreferencesService? _instance;
  SharedPreferences? _prefs;

  /// Get singleton instance
  static SharedPreferencesService get instance {
    _instance ??= SharedPreferencesService._();
    return _instance!;
  }

  @override
  Future<void> initialize() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get _preferences {
    if (_prefs == null) {
      throw StateError('SharedPreferencesService not initialized. Call initialize() first.');
    }
    return _prefs!;
  }

  @override
  Future<void> setString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  @override
  String? getString(String key) {
    return _preferences.getString(key);
  }

  @override
  Future<void> setInt(String key, int value) async {
    await _preferences.setInt(key, value);
  }

  @override
  int? getInt(String key) {
    return _preferences.getInt(key);
  }

  @override
  Future<void> setBool(String key, bool value) async {
    await _preferences.setBool(key, value);
  }

  @override
  bool? getBool(String key) {
    return _preferences.getBool(key);
  }

  @override
  Future<void> setDouble(String key, double value) async {
    await _preferences.setDouble(key, value);
  }

  @override
  double? getDouble(String key) {
    return _preferences.getDouble(key);
  }

  @override
  Future<void> setStringList(String key, List<String> value) async {
    await _preferences.setStringList(key, value);
  }

  @override
  List<String>? getStringList(String key) {
    return _preferences.getStringList(key);
  }

  @override
  Future<void> remove(String key) async {
    await _preferences.remove(key);
  }

  @override
  bool containsKey(String key) {
    return _preferences.containsKey(key);
  }

  @override
  Future<void> clear() async {
    await _preferences.clear();
  }

  @override
  Set<String> getKeys() {
    return _preferences.getKeys();
  }
}
