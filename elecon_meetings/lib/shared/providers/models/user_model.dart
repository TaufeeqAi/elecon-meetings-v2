// lib/shared/models/user_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String name,
    String? avatar,
    String? phone,
    required UserRole role,
    required DateTime createdAt,
    DateTime? updatedAt,
    @Default(true) bool isActive,
    Map<String, dynamic>? preferences,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

enum UserRole {
  @JsonValue('attendee')
  attendee,
  @JsonValue('manager')
  manager,
  @JsonValue('admin')
  admin,
}
