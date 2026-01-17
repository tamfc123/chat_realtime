import 'package:equatable/equatable.dart';

/// AuthEvent - Base class for all auth events
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// LoginEvent - User wants to login
class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  const LoginEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

/// RegisterEvent - User wants to register
class RegisterEvent extends AuthEvent {
  final String email;
  final String password;
  final String displayName;

  const RegisterEvent({
    required this.email,
    required this.password,
    required this.displayName,
  });

  @override
  List<Object?> get props => [email, password, displayName];
}

/// LogoutEvent - User wants to logout
class LogoutEvent extends AuthEvent {
  const LogoutEvent();
}

/// CheckAuthStatusEvent - Check if user is already logged in
class CheckAuthStatusEvent extends AuthEvent {
  const CheckAuthStatusEvent();
}
