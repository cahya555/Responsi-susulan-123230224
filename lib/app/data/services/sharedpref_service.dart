import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  static const String loginKey = 'is_login';

  static Future<void> saveLogin() async {
    final pref = await SharedPreferences.getInstance();

    await pref.setBool(loginKey, true);
  }

  static Future<bool> isLogin() async {
    final pref = await SharedPreferences.getInstance();

    return pref.getBool(loginKey) ?? false;
  }

  static Future<void> logout() async {
    final pref = await SharedPreferences.getInstance();

    await pref.clear();
  }
}
