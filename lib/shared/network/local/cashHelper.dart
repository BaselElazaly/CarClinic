import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // حفظ String
  static Future<bool> saveString({required String key, required String value}) async {
    return await _prefs!.setString(key, value);
  }

  // استرجاع String
  static String? getString({required String key}) {
    return _prefs!.getString(key);
  }

  // حفظ bool
  static Future<bool> saveBool({required String key, required bool value}) async {
    return await _prefs!.setBool(key, value);
  }

  // استرجاع bool
  static bool getBool({required String key}) {
    return _prefs!.getBool(key) ?? false;
  }

  static Future<bool> removeData({required String key}) async {
    return await _prefs!.remove(key);
  }
}
