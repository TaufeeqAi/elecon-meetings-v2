// lib/shared/models/api_response.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

@Freezed(genericArgumentFactories: true)
class ApiResponse<T> with _$ApiResponse<T> {
  const factory ApiResponse.success({
    required T data,
    String? message,
    @Default({}) Map<String, dynamic> meta,
  }) = ApiSuccess<T>;

  const factory ApiResponse.error({
    required String message,
    String? code,
    @Default({}) Map<String, dynamic> details,
  }) = ApiError<T>;

  const factory ApiResponse.loading() = ApiLoading<T>;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);
}
