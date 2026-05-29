import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'dart:io' show Platform;
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class SecureDeviceStorage {
  final storage = const FlutterSecureStorage();
  // TODO: is it safe?
  final SharedPreferencesAsync sharedPreferences = SharedPreferencesAsync();

  Future<String?> get(String key) {
    if (Platform.isWindows || Platform.isMacOS) {
      return sharedPreferences.getString(key);
    } else {
      return storage.read(key: key);
    }
  }

  Future<void> set(String key, String value) async {
    if (Platform.isWindows || Platform.isMacOS) {
      await sharedPreferences.setString(key, value);
    } else {
      await storage.write(key: key, value: value);
    }
  }

  Future<void> remove(String key) async {
    if (Platform.isWindows || Platform.isMacOS) {
      await sharedPreferences.remove(key);
    } else {
      await storage.delete(key: key);
    }
  }
}
