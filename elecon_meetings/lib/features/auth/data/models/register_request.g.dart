// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegisterRequestImpl _$$RegisterRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$RegisterRequestImpl(
      email: json['email'] as String,
      password: json['password'] as String,
      fullName: json['full_name'] as String,
      organizationName: json['organization_name'] as String,
      confirmPassword: json['confirm_password'] as String,
      username: json['username'] as String,
      role: json['role'] as String? ?? 'attendee',
      phoneNumber: json['phoneNumber'] as String?,
      departmentId: json['department_id'] as String?,
    );

Map<String, dynamic> _$$RegisterRequestImplToJson(
        _$RegisterRequestImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'full_name': instance.fullName,
      'organization_name': instance.organizationName,
      'confirm_password': instance.confirmPassword,
      'username': instance.username,
      'role': instance.role,
      'phoneNumber': instance.phoneNumber,
      'department_id': instance.departmentId,
    };
