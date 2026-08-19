import 'package:shared_preferences/shared_preferences.dart';

import '../../profile/data/user_profile.dart';

class UserSession {
  static const _tokenKey = 'auth_token';
  static const _nameKey = 'profile_name';
  static const _emailKey = 'profile_email';
  static const _phoneKey = 'profile_phone';

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<String?> readToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, profile.name);
    await prefs.setString(_emailKey, profile.email);
    if (profile.phoneNumber != null && profile.phoneNumber!.isNotEmpty) {
      await prefs.setString(_phoneKey, profile.phoneNumber!);
    }
  }

  Future<UserProfile?> readProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_nameKey);
    final email = prefs.getString(_emailKey);
    if (name == null || email == null) return null;
    return UserProfile(
      id: '',
      name: name,
      email: email,
      phoneNumber: prefs.getString(_phoneKey),
    );
  }
}
