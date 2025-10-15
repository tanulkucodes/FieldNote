import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
class Failure with _$Failure {
  const factory Failure.serverError([String? message]) = ServerFailure;
  const factory Failure.cacheError([String? message]) = CacheFailure;
  const factory Failure.networkError([String? message]) = NetworkFailure;
  const factory Failure.authError([String? message]) = AuthFailure;
  const factory Failure.validationError([String? message]) = ValidationFailure;
  const factory Failure.notFoundError([String? message]) = NotFoundFailure;
  const factory Failure.unknownError([String? message]) = UnknownFailure;
}
