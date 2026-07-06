/// A network/operation result that is always one of two things:
/// a [Success] holding data, or a [Failure] holding an error.
///
/// Why use this instead of try/catch?
/// Because the function's return type itself ("this returns a
/// Result<User>") tells the caller "this can fail, you must handle it" —
/// instead of hoping they remember to wrap the call in try/catch.
sealed class Result<T> {
  const Result();

  factory Result.success(T data) => Success(data);

  factory Result.failure(AppFailure failure) => Failure(failure);

  /// True if this is a [Success].
  bool get isSuccess => this is Success<T>;

  /// True if this is a [Failure].
  bool get isFailure => this is Failure<T>;

  /// The main way to use a Result: provide one function for each case.
  /// Dart forces you to handle both — you cannot forget the error case.
  ///
  /// Example:
  /// result.when(
  ///   onSuccess: (user) => print('Hello ${user.name}'),
  ///   onFailure: (failure) => print('Error: ${failure.message}'),
  /// );
  R when<R>({required R Function(T data) onSuccess, required R Function(AppFailure failure) onFailure}) {
    return switch (this) {
      Success(:final data) => onSuccess(data),
      Failure(:final failure) => onFailure(failure),
    };
  }

  /// Returns the data on success. On failure, runs [orElse] to produce
  /// a fallback value instead. Useful when you just need *a* value and
  /// don't care to branch your UI on success vs failure.
  T getOrElse(T Function(AppFailure failure) orElse) {
    return switch (this) {
      Success(:final data) => data,
      Failure(:final failure) => orElse(failure),
    };
  }

  /// Transforms the data inside a Success, leaves a Failure untouched.
  /// Useful for converting "raw API model" into "UI-ready model" without
  /// an extra if/else.
  Result<R> map<R>(R Function(T data) transform) {
    return switch (this) {
      Success(:final data) => Result.success(transform(data)),
      Failure(:final failure) => Result.failure(failure),
    };
  }
}

/// The "it worked" case. Holds the actual data.
final class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);
}

/// The "it failed" case. Holds the error details.
final class Failure<T> extends Result<T> {
  final AppFailure failure;

  const Failure(this.failure);
}

/// Plain error info: a message to show, an optional HTTP status code,
/// and the original exception in case you need to log/debug it.
class AppFailure {
  final String message;
  final int? statusCode;
  final Object? originalException;

  const AppFailure({required this.message, this.statusCode, this.originalException});

  @override
  String toString() => 'AppFailure(message: $message, statusCode: $statusCode)';
}
