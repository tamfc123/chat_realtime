import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

/// AuthState - Base class for all auth states
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// AuthInitial - Initial state
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// AuthLoading - Loading state (login/register in progress)
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Authenticated - User is logged in
class Authenticated extends AuthState {
  final UserEntity user;

  const Authenticated(this.user);

  @override
  List<Object?> get props => [user];
}

/// Unauthenticated - User is not logged in
class Unauthenticated extends AuthState {
  const Unauthenticated();
}

/// AuthError - Error occurred during auth operation
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}
