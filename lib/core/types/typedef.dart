// lib/core/types/typedefs.dart
import 'package:fpdart/fpdart.dart';

/// A type alias for future-returning functions that return either a Failure or a successful result.
typedef FutureEither<T> = Future<Either<Failure, T>>;
typedef FutureVoid = FutureEither<void>;

class Failure {
  final String message;
  final int statusCode;
  const Failure(this.message, this.statusCode);

  @override
  String toString() => message;
}
