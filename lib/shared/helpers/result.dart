import 'package:flutter_provider_architecture/core/errors/failure.dart';

/// Functional Result type for operations that can succeed or fail.
///
/// Usage:
/// ```dart
/// Future<Result<User>> getUser() async {
///   try {
///     final user = await api.fetchUser();
///     return Result.success(user);
///   } catch (e) {
///     return Result.failure(ServerFailure(message: e.toString()));
///   }
/// }
///
/// // Consuming:
/// final result = await getUser();
/// result.when(
///   success: (user) => print(user.name),
///   failure: (error) => print(error.message),
/// );
/// ```
sealed class Result<T> {
  const Result._();

  /// Create a successful result.
  const factory Result.success(T data) = Success<T>;

  /// Create a failure result.
  const factory Result.failure(Failure failure) = FailureResult<T>;

  /// Whether this is a success.
  bool get isSuccess => this is Success<T>;

  /// Whether this is a failure.
  bool get isFailure => this is FailureResult<T>;

  /// Get data if success, null otherwise.
  T? get data => isSuccess ? (this as Success<T>).value : null;

  /// Get failure if error, null otherwise.
  Failure? get error => isFailure ? (this as FailureResult<T>).failure : null;

  /// Pattern match on the result.
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) {
    return switch (this) {
      Success<T>(value: final data) => success(data),
      FailureResult<T>(failure: final fail) => failure(fail),
    };
  }

  /// Map the success value.
  Result<R> map<R>(R Function(T data) transform) {
    return switch (this) {
      Success<T>(value: final data) => Result.success(transform(data)),
      FailureResult<T>(failure: final fail) => Result.failure(fail),
    };
  }

  /// FlatMap (chain) the success value.
  Future<Result<R>> flatMap<R>(Future<Result<R>> Function(T data) transform) {
    return switch (this) {
      Success<T>(value: final data) => transform(data),
      FailureResult<T>(failure: final fail) =>
        Future.value(Result<R>.failure(fail)),
    };
  }
}

/// Successful result containing data.
class Success<T> extends Result<T> {
  const Success(this.value) : super._();
  final T value;
}

/// Failed result containing a Failure.
class FailureResult<T> extends Result<T> {
  const FailureResult(this.failure) : super._();
  final Failure failure;
}
