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
    required String username,
    @JsonKey(name: 'full_name') String? fullName,
    @JsonKey(name: 'organization_name') String? organizationName,
    String? role,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(name: 'avatar_url') String? profileImageUrl,
    @JsonKey(name: 'department_id') String? departmentId,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? lastLoginAt,
    Map<String, dynamic>? preferences,
  }) = _UserDto;

  const UserDto._();

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);

  UserEntity toEntity() => UserEntity(
    id: id,
    email: email,
    firstName: _extractFirstName(fullName) ?? username ?? '',
    lastName: _extractLastName(fullName) ?? '',
    organizationName: organizationName ?? 'Elecon',
    role: role != null ? UserRole.fromString(role!) : UserRole.attendee,
    phoneNumber: phoneNumber,
    profileImageUrl: profileImageUrl,
    departmentId: departmentId,
    isActive: isActive,
    createdAt: createdAt ?? DateTime.now(),
    lastLoginAt: lastLoginAt,
    preferences: preferences ?? {},
  );

  String? _extractFirstName(String? fullName) {
    if (fullName == null || fullName.isEmpty) return null;
    final parts = fullName.trim().split(' ');
    return parts.isNotEmpty ? parts[0] : null;
  }

  String? _extractLastName(String? fullName) {
    if (fullName == null || fullName.isEmpty) return null;
    final parts = fullName.trim().split(' ');
    return parts.length > 1 ? parts.sublist(1).join(' ') : '';
  }
}
