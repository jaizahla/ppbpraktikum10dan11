import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const String keyUsername = 'username';
  static const String keyIsLoggedIn = 'is_logged_in';

  // SIMPAN DATA LOGIN
  static Future<void> saveUser(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyUsername, username);
    await prefs.setBool(keyIsLoggedIn, true);
  }

  // CEK APAKAH SUDAH LOGIN
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyIsLoggedIn) ?? false;
  }

  // AMBIL USERNAME
  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUsername);
  }

  // LOGOUT — INI BAGIAN YANG DIBENERIN
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyUsername);          // Hapus username
    await prefs.setBool(keyIsLoggedIn, false); // Set login = false
  }
}
