/// Base Exception classes cho Data Layer
/// Exception được throw từ DataSource và catch ở Repository
/// Repository sẽ convert Exception thành Failure
library;

/// Server Exception - Lỗi từ Firebase/Backend
/// Throw khi có lỗi từ server (HTTP error, Firebase error)
class ServerException implements Exception {
  final String message;

  ServerException(this.message);

  @override
  String toString() => 'ServerException: $message';
}

/// Cache Exception - Lỗi từ Local Storage
/// Throw khi không đọc/ghi được cache (Hive error)
class CacheException implements Exception {
  final String message;

  CacheException(this.message);

  @override
  String toString() => 'CacheException: $message';
}

/// Network Exception - Lỗi mạng
/// Throw khi không có kết nối internet
class NetworkException implements Exception {
  final String message;

  NetworkException(this.message);

  @override
  String toString() => 'NetworkException: $message';
}

/// Authentication Exception - Lỗi xác thực
/// Throw khi có lỗi authentication (sai password, token expired)
class AuthenticationException implements Exception {
  final String message;

  AuthenticationException(this.message);

  @override
  String toString() => 'AuthenticationException: $message';
}
