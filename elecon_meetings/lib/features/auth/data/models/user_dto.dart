// lib/features/auth/data/models/user_dto.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    required String id,
    required String email,
    required String firstName,
    required String lastName,
    required String organizationName,
    required String role,
    String? phoneNumber,
    String? profileImageUrl,
    String? departmentId,
    @Default(true) bool isActive,
    required DateTime createdAt,
    DateTime? lastLoginAt,
    Map<String, dynamic>? preferences,
  }) = _UserDto;

  const UserDto._();

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);

  UserEntity toEntity() => UserEntity(
    id: id,
    email: email,
    firstName: firstName,
    lastName: lastName,
    organizationName: organizationName,
    role: UserRole.fromString(role),
    phoneNumber: phoneNumber,
    profileImageUrl: profileImageUrl,
    departmentId: departmentId,
    isActive: isActive,
    createdAt: createdAt,
    lastLoginAt: lastLoginAt,
    preferences: preferences ?? {},
  );
}
