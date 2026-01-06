import 'package:equatable/equatable.dart';
import 'user_model.dart';

class AuthResponseModel extends Equatable {
  final bool success;
  final String message;
  final AuthData? data;

  const AuthResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      // Backend returns: { success, message, data: { user: {...}, token: '...' } }
      data: json['data'] != null ? AuthData.fromJson(json['data']) : null,
    );
  }

  @override
  List<Object?> get props => [success, message, data];
}

class AuthData extends Equatable {
  final String id;
  final String name;
  final String email;
  final String role;
  final String token;

  const AuthData({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.token,
  });

  factory AuthData.fromJson(Map<String, dynamic> json) {
    // Expecting shape: { user: { id/_id, name, email, role }, token }
    final userJson = (json['user'] ?? {}) as Map<String, dynamic>;
    return AuthData(
      id: (userJson['id'] ?? userJson['_id'] ?? '') as String,
      name: (userJson['name'] ?? '') as String,
      email: (userJson['email'] ?? '') as String,
      role: (userJson['role'] ?? 'user') as String,
      token: (json['token'] ?? '') as String,
    );
  }

  UserModel toUserModel() {
    return UserModel(
      id: id,
      name: name,
      email: email,
      role: role,
      isActive: true,
      createdAt: DateTime.now(),
    );
  }

  @override
  List<Object?> get props => [id, name, email, role, token];
}