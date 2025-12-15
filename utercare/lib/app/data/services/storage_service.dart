import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService extends GetxService {
  late final SharedPreferences _prefs;

  // Initialize SharedPreferences
  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  // User Token/Login Info
  String? getToken() => _prefs.getString('token');
  Future<bool> setToken(String token) => _prefs.setString('token', token);
  Future<bool> removeToken() => _prefs.remove('token');

  // User Email
  String? getUserEmail() => _prefs.getString('email');
  Future<bool> setUserEmail(String email) => _prefs.setString('email', email);

  // User Username
  String? getUsername() => _prefs.getString('username');
  Future<bool> setUsername(String username) =>
      _prefs.setString('username', username);

  //User Avatar
  String? getUserAvatar() => _prefs.getString('avatar');
  Future<bool> setUserAvatar(String avatarUrl) =>
      _prefs.setString('avatar', avatarUrl);
  Future<bool> removeUserAvatar() => _prefs.remove('avatar');

  // Check if user is logged in
  bool isLoggedIn() =>
      _prefs.containsKey('token') && _prefs.getString('token') != null;

  // Clear all user data (logout)
  Future<bool> clearUserData() async {
    await _prefs.remove('token');
    await _prefs.remove('email');
    await _prefs.remove('username');
    await _prefs.remove('avatar'); //Remove avatar
    return true;
  }
}
