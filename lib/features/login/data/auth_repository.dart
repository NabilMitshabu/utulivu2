import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_models.dart';

class AuthRepository {

  AuthRepository({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? 'http://192.168.1.134:8089';
  final http.Client _client;
  final String _baseUrl;

  Future<AuthResponse> login({required String email, required String password}) async {
    final Uri uri = Uri.parse('$_baseUrl/api/login');

    try {
      final http.Response response = await _client.post(
        uri,
        headers: const {'Content-Type': 'application/json'},
        body: jsonEncode(<String, String>{
          'email': email,
          'password': password,
        }),
      );

      final dynamic decoded = response.body.isEmpty ? null : jsonDecode(response.body);
      final Map<String, dynamic> json = decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AuthException(_messageFromJson(json, response.statusCode));
      }

      return AuthResponse.fromJson(json);
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException(
        'Impossible de contacter le serveur de connexion. Vérifie l’adresse IP et le port.',
      );
    }
  }

  String _messageFromJson(Map<String, dynamic> json, int statusCode) {
    final String? message = json['message'] as String?;
    if (message != null && message.trim().isNotEmpty) return message;
    final String? error = json['error'] as String?;
    if (error != null && error.trim().isNotEmpty) return error;
    return 'Connexion impossible ($statusCode).';
  }
}

class AuthException implements Exception {
  AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}
