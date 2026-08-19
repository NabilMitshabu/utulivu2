import 'dart:convert';

import 'package:http/http.dart' as http;

import 'user_profile.dart';

class ProfileRepository {
  ProfileRepository({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? 'http://192.168.1.134:8089';

  final http.Client _client;
  final String _baseUrl;

  Future<UserProfile> fetchProfile(String token) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/api/profile'),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    final dynamic decoded = response.body.isEmpty ? null : jsonDecode(response.body);
    final Map<String, dynamic> json = decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(_messageFromJson(json, response.statusCode));
    }

    final Map<String, dynamic> data = json['data'] as Map<String, dynamic>;
    return UserProfile.fromJson(data);
  }

  String _messageFromJson(Map<String, dynamic> json, int statusCode) {
    final String? message = json['message'] as String?;
    if (message != null && message.trim().isNotEmpty) return message;
    return 'Profil indisponible ($statusCode).';
  }
}
