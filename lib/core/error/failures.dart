import 'package:equatable/equatable.dart';

/// Base class cho tất cả các Failure trong app
/// Failure được dùng để trả về lỗi từ Repository layer
/// Sử dụng Equatable để so sánh các Failure
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// Server Failure - Lỗi từ Firebase hoặc backend
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Cache Failure - Lỗi từ local storage (Hive)
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// Network Failure - Lỗi mạng
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Authentication Failure - Lỗi xác thực
class AuthenticationFailure extends Failure {
  const AuthenticationFailure(super.message);
}

/// Validation Failure - Lỗi validation input
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
