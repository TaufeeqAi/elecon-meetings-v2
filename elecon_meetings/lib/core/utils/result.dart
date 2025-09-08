// lib/core/utils/result.dart
sealed class Result<T> {
  const Result();

  factory Result.success(T data) = Success<T>;
  factory Result.failure(Exception error) = Failure<T>;

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  // ignore: annotate_overrides
  T? get data => switch (this) {
        Success<T> success => success.data,
        Failure<T> _ => null,
      };

  // ignore: annotate_overrides
  Exception? get error => switch (this) {
        Success<T> _ => null,
        Failure<T> failure => failure.error,
      };

  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(Exception error) onFailure,
  }) {
    return switch (this) {
      Success<T> success => onSuccess(success.data),
      Failure<T> failure => onFailure(failure.error),
    };
  }

  Result<R> map<R>(R Function(T) mapper) {
    return switch (this) {
      Success<T> success => Result.success(mapper(success.data)),
      Failure<T> failure => Result.failure(failure.error),
    };
  }

  Result<R> flatMap<R>(Result<R> Function(T) mapper) {
    return switch (this) {
      Success<T> success => mapper(success.data),
      Failure<T> failure => Result.failure(failure.error),
    };
  }
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Success &&
          runtimeType == other.runtimeType &&
          data == other.data;

  @override
  int get hashCode => data.hashCode;

  @override
  String toString() => 'Success(data: $data)';
}

class Failure<T> extends Result<T> {
  final Exception error;
  const Failure(this.error);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure &&
          runtimeType == other.runtimeType &&
          error == other.error;

  @override
  int get hashCode => error.hashCode;

  @override
  String toString() => 'Failure(error: $error)';
}

// Extension methods for convenience
extension ResultExtensions<T> on Result<T> {
  T getOrThrow() {
    return switch (this) {
      Success<T> success => success.data,
      Failure<T> failure => throw failure.error,
    };
  }

  T getOrElse(T Function() defaultValue) {
    return switch (this) {
      Success<T> success => success.data,
      Failure<T> _ => defaultValue(),
    };
  }

  T? getOrNull() {
    return switch (this) {
      Success<T> success => success.data,
      Failure<T> _ => null,
    };
  }
}
