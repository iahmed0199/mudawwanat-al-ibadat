import 'package:equatable/equatable.dart';
import 'package:mudawanat_aleibadat/src/core/errors/failures.dart';

/// A type-safe result that can represent either success (Right) or failure (Left)
/// 
/// This is a simplified Either pattern commonly used in functional programming.
/// Use [Result.success] for successful operations and [Result.failure] for failures.
sealed class Result<T> extends Equatable {
  const Result();

  /// Creates a successful result with data
  const factory Result.success(T data) = Success<T>;

  /// Creates a failed result with a failure
  const factory Result.failure(Failure failure) = FailureResult<T>;

  /// Returns true if the result is successful
  bool get isSuccess => this is Success<T>;

  /// Returns true if the result is a failure
  bool get isFailure => this is FailureResult<T>;

  /// Gets the data if successful, otherwise null
  T? get dataOrNull => switch (this) {
        Success<T>(:final data) => data,
        FailureResult<T>() => null,
      };

  /// Gets the failure if failed, otherwise null
  Failure? get failureOrNull => switch (this) {
        Success<T>() => null,
        FailureResult<T>(:final failure) => failure,
      };

  /// Maps the success value to a new type
  Result<R> map<R>(R Function(T) mapper) {
    return switch (this) {
      Success<T>(:final data) => Result.success(mapper(data)),
      FailureResult<T>(:final failure) => Result.failure(failure),
    };
  }

  /// Maps the failure to a new failure type
  Result<T> mapFailure(Failure Function(Failure) mapper) {
    return switch (this) {
      Success<T>() => this,
      FailureResult<T>(:final failure) => Result.failure(mapper(failure)),
    };
  }

  /// Executes a function if the result is successful
  Result<T> onSuccess(void Function(T) action) {
    if (this is Success<T>) {
      action((this as Success<T>).data);
    }
    return this;
  }

  /// Executes a function if the result is a failure
  Result<T> onFailure(void Function(Failure) action) {
    if (this is FailureResult<T>) {
      action((this as FailureResult<T>).failure);
    }
    return this;
  }

  @override
  List<Object?> get props => [isSuccess, dataOrNull, failureOrNull];
}

/// Represents a successful result
final class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);

  @override
  List<Object?> get props => [data];
}

/// Represents a failed result
final class FailureResult<T> extends Result<T> {
  final Failure failure;

  const FailureResult(this.failure);

  @override
  List<Object?> get props => [failure];
}


