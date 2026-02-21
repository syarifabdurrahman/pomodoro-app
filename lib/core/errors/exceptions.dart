/// Base exception class for app-specific exceptions
abstract class AppException implements Exception {
  /// Human-readable error message
  final String message;

  /// Optional error code
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => message;
}

/// Server/Network exception
class ServerException extends AppException {
  const ServerException(super.message, {super.code});
}

/// Cache/Storage exception
class CacheException extends AppException {
  const CacheException(super.message, {super.code});
}

/// Validation exception
class ValidationException extends AppException {
  const ValidationException(super.message, {super.code});
}

/// Permission exception
class PermissionException extends AppException {
  const PermissionException(super.message, {super.code});
}

/// Not found exception
class NotFoundException extends AppException {
  const NotFoundException(super.message, {super.code});
}
