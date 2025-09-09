// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserDtoImpl _$$UserDtoImplFromJson(Map<String, dynamic> json) =>
    _$UserDtoImpl(
      id: json['id'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
      fullName: json['full_name'] as String?,
      organizationName: json['organization_name'] as String?,
      role: json['role'] as String?,
      phoneNumber: json['phone_number'] as String?,
      profileImageUrl: json['avatar_url'] as String?,
      departmentId: json['department_id'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      lastLoginAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      preferences: json['preferences'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$UserDtoImplToJson(_$UserDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
      'full_name': instance.fullName,
      'organization_name': instance.organizationName,
      'role': instance.role,
      'phone_number': instance.phoneNumber,
      'avatar_url': instance.profileImageUrl,
      'department_id': instance.departmentId,
      'is_active': instance.isActive,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.lastLoginAt?.toIso8601String(),
      'preferences': instance.preferences,
    };
