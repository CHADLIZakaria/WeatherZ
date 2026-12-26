import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences sharedPreferences;

  static Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static Future<bool> putData({required String key, required dynamic value}) async {
    if (value is bool) {
      return sharedPreferences.setBool(key, value);
    }
    if (value is String) {
      return sharedPreferences.setString(key, value);
    }
    if (value is int) {
      return sharedPreferences.setInt(key, value);
    }
    if (value is List) {
      return sharedPreferences.setStringList(key, value.map((e) => e.toString()).toList());
    }
    return sharedPreferences.setDouble(key, value);
  }

  static dynamic getData({required String key}) {
    return sharedPreferences.get(key);
  }
}
