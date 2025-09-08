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
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      organizationName: json['organizationName'] as String,
      role: json['role'] as String? ?? 'attendee',
      phoneNumber: json['phoneNumber'] as String?,
      departmentId: json['departmentId'] as String?,
    );

Map<String, dynamic> _$$RegisterRequestImplToJson(
        _$RegisterRequestImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'organizationName': instance.organizationName,
      'role': instance.role,
      'phoneNumber': instance.phoneNumber,
      'departmentId': instance.departmentId,
    };
