import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static Future<void> saveUserData({
    required String token,
    required String username,
    required String email,
    required String name,
    required String nationalId,
    required String entityId,
    required String phoneNumber,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    await prefs.setString('username', username);
    await prefs.setString('email', email);
    await prefs.setString('name', name);
    await prefs.setString('nationalId', nationalId);
    await prefs.setString('entityId', entityId);
    await prefs.setString('phoneNumber', phoneNumber);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  static Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('email');
  }

  static Future<String?> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('name');
  }

  static Future<String?> getNationalId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('nationalId');
  }

  static Future<String?> getEntityId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('entityId');
  }

  static Future<String?> getPhoneNumber() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('phoneNumber');
  }

  static Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('username');
    await prefs.remove('email');
    await prefs.remove('name');
    await prefs.remove('nationalId');
    await prefs.remove('entityId');
    await prefs.remove('phoneNumber');
  }
}
