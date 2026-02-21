import 'package:equatable/equatable.dart';

/// Base failure class for error handling
abstract class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  List<Object?> get props => [message, code];
}

/// Server/Network failure
class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code});
}

/// Cache/Storage failure
class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code});
}

/// Validation failure
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.code});
}

/// Permission failure
class PermissionFailure extends Failure {
  const PermissionFailure(super.message, {super.code});
}

/// Not found failure
class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message, {super.code});
}

/// Unknown/unexpected failure
class UnknownFailure extends Failure {
  const UnknownFailure(super.message, {super.code});
}
