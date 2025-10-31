/// Base class for all failures in the application
abstract class Failure {
  final String message;
  final StackTrace? stackTrace;

  const Failure(this.message, [this.stackTrace]);

  @override
  String toString() => message;
}

/// Failure representing a cache-related error
class CacheFailure extends Failure {
  const CacheFailure(super.message, [super.stackTrace]);
}

/// Failure representing a server/network-related error
class ServerFailure extends Failure {
  const ServerFailure(super.message, [super.stackTrace]);
}

/// Failure representing a database-related error
class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message, [super.stackTrace]);
}

/// Failure representing a local storage-related error
class LocalStorageFailure extends Failure {
  const LocalStorageFailure(super.message, [super.stackTrace]);
}

/// Failure representing a validation error
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, [super.stackTrace]);
}

/// Failure representing a general error
class GeneralFailure extends Failure {
  const GeneralFailure(super.message, [super.stackTrace]);
}


