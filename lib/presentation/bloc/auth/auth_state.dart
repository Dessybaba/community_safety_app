import 'package:equatable/equatable.dart';
import '../../../data/models/user_model.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

// Initial state
class AuthInitial extends AuthState {}

// Loading state
class AuthLoading extends AuthState {}

// Authenticated state
class AuthAuthenticated extends AuthState {
  final UserModel user;
  final String token;

  const AuthAuthenticated({
    required this.user,
    required this.token,
  });

  @override
  List<Object?> get props => [user, token];
}

// Unauthenticated state
class AuthUnauthenticated extends AuthState {}

// Error state
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

// Success state (for registration/login feedback)
class AuthSuccess extends AuthState {
  final String message;
  final UserModel user;
  final String token;

  const AuthSuccess({
    required this.message,
    required this.user,
    required this.token,
  });

  @override
  List<Object?> get props => [message, user, token];
}