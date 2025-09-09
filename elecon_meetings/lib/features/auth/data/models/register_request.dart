// lib/features/auth/data/models/register_request.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_request.freezed.dart';
part 'register_request.g.dart';

@freezed
class RegisterRequest with _$RegisterRequest {
  const factory RegisterRequest({
    required String email,
    required String password,
    @JsonKey(name: 'full_name') required String fullName,
    @JsonKey(name: 'organization_name') required String organizationName,
    @JsonKey(name: 'confirm_password') required String confirmPassword,
    required String username,
    @Default('attendee') String role,
    String? phoneNumber,
    @JsonKey(name: 'department_id') String? departmentId,
  }) = _RegisterRequest;

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);
}
