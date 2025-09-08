// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'participant_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ParticipantDTO _$ParticipantDTOFromJson(Map<String, dynamic> json) {
  return _ParticipantDTO.fromJson(json);
}

/// @nodoc
mixin _$ParticipantDTO {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get role => throw _privateConstructorUsedError;
  bool get isOrganizer => throw _privateConstructorUsedError;
  bool get isAttendee => throw _privateConstructorUsedError;
  bool get hasJoined => throw _privateConstructorUsedError;
  DateTime? get joinedAt => throw _privateConstructorUsedError;
  DateTime? get leftAt => throw _privateConstructorUsedError;
  int get duration => throw _privateConstructorUsedError;
  String? get meetingId => throw _privateConstructorUsedError;

  /// Serializes this ParticipantDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParticipantDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParticipantDTOCopyWith<ParticipantDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParticipantDTOCopyWith<$Res> {
  factory $ParticipantDTOCopyWith(
          ParticipantDTO value, $Res Function(ParticipantDTO) then) =
      _$ParticipantDTOCopyWithImpl<$Res, ParticipantDTO>;
  @useResult
  $Res call(
      {String id,
      String name,
      String email,
      String? avatar,
      String? role,
      bool isOrganizer,
      bool isAttendee,
      bool hasJoined,
      DateTime? joinedAt,
      DateTime? leftAt,
      int duration,
      String? meetingId});
}

/// @nodoc
class _$ParticipantDTOCopyWithImpl<$Res, $Val extends ParticipantDTO>
    implements $ParticipantDTOCopyWith<$Res> {
  _$ParticipantDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParticipantDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? avatar = freezed,
    Object? role = freezed,
    Object? isOrganizer = null,
    Object? isAttendee = null,
    Object? hasJoined = null,
    Object? joinedAt = freezed,
    Object? leftAt = freezed,
    Object? duration = null,
    Object? meetingId = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      isOrganizer: null == isOrganizer
          ? _value.isOrganizer
          : isOrganizer // ignore: cast_nullable_to_non_nullable
              as bool,
      isAttendee: null == isAttendee
          ? _value.isAttendee
          : isAttendee // ignore: cast_nullable_to_non_nullable
              as bool,
      hasJoined: null == hasJoined
          ? _value.hasJoined
          : hasJoined // ignore: cast_nullable_to_non_nullable
              as bool,
      joinedAt: freezed == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      leftAt: freezed == leftAt
          ? _value.leftAt
          : leftAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      meetingId: freezed == meetingId
          ? _value.meetingId
          : meetingId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ParticipantDTOImplCopyWith<$Res>
    implements $ParticipantDTOCopyWith<$Res> {
  factory _$$ParticipantDTOImplCopyWith(_$ParticipantDTOImpl value,
          $Res Function(_$ParticipantDTOImpl) then) =
      __$$ParticipantDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String email,
      String? avatar,
      String? role,
      bool isOrganizer,
      bool isAttendee,
      bool hasJoined,
      DateTime? joinedAt,
      DateTime? leftAt,
      int duration,
      String? meetingId});
}

/// @nodoc
class __$$ParticipantDTOImplCopyWithImpl<$Res>
    extends _$ParticipantDTOCopyWithImpl<$Res, _$ParticipantDTOImpl>
    implements _$$ParticipantDTOImplCopyWith<$Res> {
  __$$ParticipantDTOImplCopyWithImpl(
      _$ParticipantDTOImpl _value, $Res Function(_$ParticipantDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of ParticipantDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? avatar = freezed,
    Object? role = freezed,
    Object? isOrganizer = null,
    Object? isAttendee = null,
    Object? hasJoined = null,
    Object? joinedAt = freezed,
    Object? leftAt = freezed,
    Object? duration = null,
    Object? meetingId = freezed,
  }) {
    return _then(_$ParticipantDTOImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      isOrganizer: null == isOrganizer
          ? _value.isOrganizer
          : isOrganizer // ignore: cast_nullable_to_non_nullable
              as bool,
      isAttendee: null == isAttendee
          ? _value.isAttendee
          : isAttendee // ignore: cast_nullable_to_non_nullable
              as bool,
      hasJoined: null == hasJoined
          ? _value.hasJoined
          : hasJoined // ignore: cast_nullable_to_non_nullable
              as bool,
      joinedAt: freezed == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      leftAt: freezed == leftAt
          ? _value.leftAt
          : leftAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      meetingId: freezed == meetingId
          ? _value.meetingId
          : meetingId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ParticipantDTOImpl implements _ParticipantDTO {
  const _$ParticipantDTOImpl(
      {required this.id,
      required this.name,
      required this.email,
      this.avatar,
      this.role,
      this.isOrganizer = false,
      this.isAttendee = false,
      this.hasJoined = false,
      this.joinedAt,
      this.leftAt,
      this.duration = 0,
      this.meetingId});

  factory _$ParticipantDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParticipantDTOImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String email;
  @override
  final String? avatar;
  @override
  final String? role;
  @override
  @JsonKey()
  final bool isOrganizer;
  @override
  @JsonKey()
  final bool isAttendee;
  @override
  @JsonKey()
  final bool hasJoined;
  @override
  final DateTime? joinedAt;
  @override
  final DateTime? leftAt;
  @override
  @JsonKey()
  final int duration;
  @override
  final String? meetingId;

  @override
  String toString() {
    return 'ParticipantDTO(id: $id, name: $name, email: $email, avatar: $avatar, role: $role, isOrganizer: $isOrganizer, isAttendee: $isAttendee, hasJoined: $hasJoined, joinedAt: $joinedAt, leftAt: $leftAt, duration: $duration, meetingId: $meetingId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParticipantDTOImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isOrganizer, isOrganizer) ||
                other.isOrganizer == isOrganizer) &&
            (identical(other.isAttendee, isAttendee) ||
                other.isAttendee == isAttendee) &&
            (identical(other.hasJoined, hasJoined) ||
                other.hasJoined == hasJoined) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt) &&
            (identical(other.leftAt, leftAt) || other.leftAt == leftAt) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.meetingId, meetingId) ||
                other.meetingId == meetingId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      email,
      avatar,
      role,
      isOrganizer,
      isAttendee,
      hasJoined,
      joinedAt,
      leftAt,
      duration,
      meetingId);

  /// Create a copy of ParticipantDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParticipantDTOImplCopyWith<_$ParticipantDTOImpl> get copyWith =>
      __$$ParticipantDTOImplCopyWithImpl<_$ParticipantDTOImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ParticipantDTOImplToJson(
      this,
    );
  }
}

abstract class _ParticipantDTO implements ParticipantDTO {
  const factory _ParticipantDTO(
      {required final String id,
      required final String name,
      required final String email,
      final String? avatar,
      final String? role,
      final bool isOrganizer,
      final bool isAttendee,
      final bool hasJoined,
      final DateTime? joinedAt,
      final DateTime? leftAt,
      final int duration,
      final String? meetingId}) = _$ParticipantDTOImpl;

  factory _ParticipantDTO.fromJson(Map<String, dynamic> json) =
      _$ParticipantDTOImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get email;
  @override
  String? get avatar;
  @override
  String? get role;
  @override
  bool get isOrganizer;
  @override
  bool get isAttendee;
  @override
  bool get hasJoined;
  @override
  DateTime? get joinedAt;
  @override
  DateTime? get leftAt;
  @override
  int get duration;
  @override
  String? get meetingId;

  /// Create a copy of ParticipantDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParticipantDTOImplCopyWith<_$ParticipantDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
