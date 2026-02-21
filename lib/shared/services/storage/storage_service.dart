/// Abstract storage service interface
abstract class StorageService {
  /// Initialize the storage service
  Future<void> initialize();

  /// Save a string value
  Future<void> setString(String key, String value);

  /// Get a string value
  String? getString(String key);

  /// Save an integer value
  Future<void> setInt(String key, int value);

  /// Get an integer value
  int? getInt(String key);

  /// Save a boolean value
  Future<void> setBool(String key, bool value);

  /// Get a boolean value
  bool? getBool(String key);

  /// Save a double value
  Future<void> setDouble(String key, double value);

  /// Get a double value
  double? getDouble(String key);

  /// Save a string list
  Future<void> setStringList(String key, List<String> value);

  /// Get a string list
  List<String>? getStringList(String key);

  /// Remove a value
  Future<void> remove(String key);

  /// Check if a key exists
  bool containsKey(String key);

  /// Clear all values
  Future<void> clear();

  /// Get all keys
  Set<String> getKeys();
}
