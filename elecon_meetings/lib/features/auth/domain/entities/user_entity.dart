// lib/features/auth/domain/entities/user_entity.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_entity.freezed.dart';
part 'user_entity.g.dart';

enum UserRole {
  attendee,
  manager,
  admin;

  String get displayName => capitalizedName;

  String get capitalizedName {
    return name[0].toUpperCase() + name.substring(1);
  }

  static UserRole fromString(String role) {
    return UserRole.values.firstWhere(
      (r) => r.name == role,
      orElse: () => UserRole.attendee,
    );
  }
}

@freezed
class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String id,
    required String email,
    required String firstName,
    required String lastName,
    required String organizationName,
    required UserRole role,
    String? phoneNumber,
    String? profileImageUrl,
    String? departmentId,
    @Default(true) bool isActive,
    required DateTime createdAt,
    DateTime? lastLoginAt,
    @Default({}) Map<String, dynamic> preferences,
  }) = _UserEntity;

  factory UserEntity.fromJson(Map<String, dynamic> json) =>
      _$UserEntityFromJson(json);

  const UserEntity._();

  String get fullName => '$firstName $lastName';

  bool get isManager => role == UserRole.manager || role == UserRole.admin;

  bool get isAdmin => role == UserRole.admin;
}
