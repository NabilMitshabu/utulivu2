class AuthUser {
  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String name;
  final String email;
  final String? phoneNumber;
  final DateTime? emailVerifiedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      phoneNumber: json['phone_number'] as String?,
      emailVerifiedAt: DateTime.tryParse((json['email_verified_at'] as String?) ?? ''),
      createdAt: DateTime.tryParse((json['created_at'] as String?) ?? ''),
      updatedAt: DateTime.tryParse((json['updated_at'] as String?) ?? ''),
    );
  }
}

class AuthResponse {
  const AuthResponse({
    required this.success,
    required this.message,
    required this.user,
    required this.token,
  });

  final bool success;
  final String message;
  final AuthUser? user;
  final String? token;

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic>? data = json['data'] as Map<String, dynamic>?;
    final Map<String, dynamic>? userJson = data?['user'] as Map<String, dynamic>?;

    return AuthResponse(
      success: json['success'] as bool? ?? false,
      message: (json['message'] as String?) ?? '',
      user: userJson == null ? null : AuthUser.fromJson(userJson),
      token: data?['token'] as String?,
    );
  }
}

