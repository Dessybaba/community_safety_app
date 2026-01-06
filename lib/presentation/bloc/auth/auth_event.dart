import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

// Check authentication status
class AuthCheckRequested extends AuthEvent {}

// Login event
class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

// Register event
class AuthRegisterRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String? phoneNumber;

  const AuthRegisterRequested({
    required this.name,
    required this.email,
    required this.password,
    this.phoneNumber,
  });

  @override
  List<Object?> get props => [name, email, password, phoneNumber];
}

// Logout event
class AuthLogoutRequested extends AuthEvent {}

// Get current user
class AuthGetCurrentUserRequested extends AuthEvent {}