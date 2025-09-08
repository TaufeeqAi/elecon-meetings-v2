// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meeting_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MeetingDto _$MeetingDtoFromJson(Map<String, dynamic> json) {
  return _MeetingDto.fromJson(json);
}

/// @nodoc
mixin _$MeetingDto {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'scheduled_date')
  DateTime get scheduledDate =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'duration_minutes')
  int get durationMinutes => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<ParticipantDto> get participants =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'recording_path')
  String? get recordingPath =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'transcript_path')
  String? get transcriptPath =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'summary_text')
  String? get summaryText =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'action_items')
  List<ActionItemDto> get actionItems =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'created_at')
  DateTime get createdAt =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'created_by')
  String get createdBy => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;

  /// Serializes this MeetingDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeetingDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeetingDtoCopyWith<MeetingDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeetingDtoCopyWith<$Res> {
  factory $MeetingDtoCopyWith(
          MeetingDto value, $Res Function(MeetingDto) then) =
      _$MeetingDtoCopyWithImpl<$Res, MeetingDto>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      @JsonKey(name: 'scheduled_date') DateTime scheduledDate,
      @JsonKey(name: 'duration_minutes') int durationMinutes,
      String status,
      List<ParticipantDto> participants,
      @JsonKey(name: 'recording_path') String? recordingPath,
      @JsonKey(name: 'transcript_path') String? transcriptPath,
      @JsonKey(name: 'summary_text') String? summaryText,
      @JsonKey(name: 'action_items') List<ActionItemDto> actionItems,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt,
      @JsonKey(name: 'created_by') String createdBy,
      String type,
      Map<String, dynamic> metadata});
}

/// @nodoc
class _$MeetingDtoCopyWithImpl<$Res, $Val extends MeetingDto>
    implements $MeetingDtoCopyWith<$Res> {
  _$MeetingDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeetingDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? scheduledDate = null,
    Object? durationMinutes = null,
    Object? status = null,
    Object? participants = null,
    Object? recordingPath = freezed,
    Object? transcriptPath = freezed,
    Object? summaryText = freezed,
    Object? actionItems = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? createdBy = null,
    Object? type = null,
    Object? metadata = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      scheduledDate: null == scheduledDate
          ? _value.scheduledDate
          : scheduledDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      participants: null == participants
          ? _value.participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<ParticipantDto>,
      recordingPath: freezed == recordingPath
          ? _value.recordingPath
          : recordingPath // ignore: cast_nullable_to_non_nullable
              as String?,
      transcriptPath: freezed == transcriptPath
          ? _value.transcriptPath
          : transcriptPath // ignore: cast_nullable_to_non_nullable
              as String?,
      summaryText: freezed == summaryText
          ? _value.summaryText
          : summaryText // ignore: cast_nullable_to_non_nullable
              as String?,
      actionItems: null == actionItems
          ? _value.actionItems
          : actionItems // ignore: cast_nullable_to_non_nullable
              as List<ActionItemDto>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MeetingDtoImplCopyWith<$Res>
    implements $MeetingDtoCopyWith<$Res> {
  factory _$$MeetingDtoImplCopyWith(
          _$MeetingDtoImpl value, $Res Function(_$MeetingDtoImpl) then) =
      __$$MeetingDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      @JsonKey(name: 'scheduled_date') DateTime scheduledDate,
      @JsonKey(name: 'duration_minutes') int durationMinutes,
      String status,
      List<ParticipantDto> participants,
      @JsonKey(name: 'recording_path') String? recordingPath,
      @JsonKey(name: 'transcript_path') String? transcriptPath,
      @JsonKey(name: 'summary_text') String? summaryText,
      @JsonKey(name: 'action_items') List<ActionItemDto> actionItems,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt,
      @JsonKey(name: 'created_by') String createdBy,
      String type,
      Map<String, dynamic> metadata});
}

/// @nodoc
class __$$MeetingDtoImplCopyWithImpl<$Res>
    extends _$MeetingDtoCopyWithImpl<$Res, _$MeetingDtoImpl>
    implements _$$MeetingDtoImplCopyWith<$Res> {
  __$$MeetingDtoImplCopyWithImpl(
      _$MeetingDtoImpl _value, $Res Function(_$MeetingDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of MeetingDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? scheduledDate = null,
    Object? durationMinutes = null,
    Object? status = null,
    Object? participants = null,
    Object? recordingPath = freezed,
    Object? transcriptPath = freezed,
    Object? summaryText = freezed,
    Object? actionItems = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? createdBy = null,
    Object? type = null,
    Object? metadata = null,
  }) {
    return _then(_$MeetingDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      scheduledDate: null == scheduledDate
          ? _value.scheduledDate
          : scheduledDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      participants: null == participants
          ? _value._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<ParticipantDto>,
      recordingPath: freezed == recordingPath
          ? _value.recordingPath
          : recordingPath // ignore: cast_nullable_to_non_nullable
              as String?,
      transcriptPath: freezed == transcriptPath
          ? _value.transcriptPath
          : transcriptPath // ignore: cast_nullable_to_non_nullable
              as String?,
      summaryText: freezed == summaryText
          ? _value.summaryText
          : summaryText // ignore: cast_nullable_to_non_nullable
              as String?,
      actionItems: null == actionItems
          ? _value._actionItems
          : actionItems // ignore: cast_nullable_to_non_nullable
              as List<ActionItemDto>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: null == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeetingDtoImpl implements _MeetingDto {
  const _$MeetingDtoImpl(
      {required this.id,
      required this.title,
      required this.description,
      @JsonKey(name: 'scheduled_date') required this.scheduledDate,
      @JsonKey(name: 'duration_minutes') required this.durationMinutes,
      required this.status,
      final List<ParticipantDto> participants = const [],
      @JsonKey(name: 'recording_path') this.recordingPath,
      @JsonKey(name: 'transcript_path') this.transcriptPath,
      @JsonKey(name: 'summary_text') this.summaryText,
      @JsonKey(name: 'action_items')
      final List<ActionItemDto> actionItems = const [],
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt,
      @JsonKey(name: 'created_by') required this.createdBy,
      required this.type,
      final Map<String, dynamic> metadata = const {}})
      : _participants = participants,
        _actionItems = actionItems,
        _metadata = metadata;

  factory _$MeetingDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeetingDtoImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'scheduled_date')
  final DateTime scheduledDate;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'duration_minutes')
  final int durationMinutes;
  @override
  final String status;
  final List<ParticipantDto> _participants;
  @override
  @JsonKey()
  List<ParticipantDto> get participants {
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_participants);
  }

// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'recording_path')
  final String? recordingPath;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'transcript_path')
  final String? transcriptPath;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'summary_text')
  final String? summaryText;
// ignore: invalid_annotation_target
  final List<ActionItemDto> _actionItems;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'action_items')
  List<ActionItemDto> get actionItems {
    if (_actionItems is EqualUnmodifiableListView) return _actionItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_actionItems);
  }

// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'created_by')
  final String createdBy;
  @override
  final String type;
  final Map<String, dynamic> _metadata;
  @override
  @JsonKey()
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  @override
  String toString() {
    return 'MeetingDto(id: $id, title: $title, description: $description, scheduledDate: $scheduledDate, durationMinutes: $durationMinutes, status: $status, participants: $participants, recordingPath: $recordingPath, transcriptPath: $transcriptPath, summaryText: $summaryText, actionItems: $actionItems, createdAt: $createdAt, updatedAt: $updatedAt, createdBy: $createdBy, type: $type, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeetingDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.scheduledDate, scheduledDate) ||
                other.scheduledDate == scheduledDate) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants) &&
            (identical(other.recordingPath, recordingPath) ||
                other.recordingPath == recordingPath) &&
            (identical(other.transcriptPath, transcriptPath) ||
                other.transcriptPath == transcriptPath) &&
            (identical(other.summaryText, summaryText) ||
                other.summaryText == summaryText) &&
            const DeepCollectionEquality()
                .equals(other._actionItems, _actionItems) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      scheduledDate,
      durationMinutes,
      status,
      const DeepCollectionEquality().hash(_participants),
      recordingPath,
      transcriptPath,
      summaryText,
      const DeepCollectionEquality().hash(_actionItems),
      createdAt,
      updatedAt,
      createdBy,
      type,
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of MeetingDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeetingDtoImplCopyWith<_$MeetingDtoImpl> get copyWith =>
      __$$MeetingDtoImplCopyWithImpl<_$MeetingDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeetingDtoImplToJson(
      this,
    );
  }
}

abstract class _MeetingDto implements MeetingDto {
  const factory _MeetingDto(
      {required final String id,
      required final String title,
      required final String description,
      @JsonKey(name: 'scheduled_date') required final DateTime scheduledDate,
      @JsonKey(name: 'duration_minutes') required final int durationMinutes,
      required final String status,
      final List<ParticipantDto> participants,
      @JsonKey(name: 'recording_path') final String? recordingPath,
      @JsonKey(name: 'transcript_path') final String? transcriptPath,
      @JsonKey(name: 'summary_text') final String? summaryText,
      @JsonKey(name: 'action_items') final List<ActionItemDto> actionItems,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at') required final DateTime updatedAt,
      @JsonKey(name: 'created_by') required final String createdBy,
      required final String type,
      final Map<String, dynamic> metadata}) = _$MeetingDtoImpl;

  factory _MeetingDto.fromJson(Map<String, dynamic> json) =
      _$MeetingDtoImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'scheduled_date')
  DateTime get scheduledDate; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'duration_minutes')
  int get durationMinutes;
  @override
  String get status;
  @override
  List<ParticipantDto> get participants; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'recording_path')
  String? get recordingPath; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'transcript_path')
  String? get transcriptPath; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'summary_text')
  String? get summaryText; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'action_items')
  List<ActionItemDto> get actionItems; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'created_by')
  String get createdBy;
  @override
  String get type;
  @override
  Map<String, dynamic> get metadata;

  /// Create a copy of MeetingDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeetingDtoImplCopyWith<_$MeetingDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ParticipantDto _$ParticipantDtoFromJson(Map<String, dynamic> json) {
  return _ParticipantDto.fromJson(json);
}

/// @nodoc
mixin _$ParticipantDto {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get status =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'joined_at')
  DateTime? get joinedAt =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'left_at')
  DateTime? get leftAt =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'speaking_time_minutes')
  int? get speakingTimeMinutes => throw _privateConstructorUsedError;

  /// Serializes this ParticipantDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParticipantDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParticipantDtoCopyWith<ParticipantDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParticipantDtoCopyWith<$Res> {
  factory $ParticipantDtoCopyWith(
          ParticipantDto value, $Res Function(ParticipantDto) then) =
      _$ParticipantDtoCopyWithImpl<$Res, ParticipantDto>;
  @useResult
  $Res call(
      {String id,
      String name,
      String email,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      String role,
      String status,
      @JsonKey(name: 'joined_at') DateTime? joinedAt,
      @JsonKey(name: 'left_at') DateTime? leftAt,
      @JsonKey(name: 'speaking_time_minutes') int? speakingTimeMinutes});
}

/// @nodoc
class _$ParticipantDtoCopyWithImpl<$Res, $Val extends ParticipantDto>
    implements $ParticipantDtoCopyWith<$Res> {
  _$ParticipantDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParticipantDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? avatarUrl = freezed,
    Object? role = null,
    Object? status = null,
    Object? joinedAt = freezed,
    Object? leftAt = freezed,
    Object? speakingTimeMinutes = freezed,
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
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      joinedAt: freezed == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      leftAt: freezed == leftAt
          ? _value.leftAt
          : leftAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      speakingTimeMinutes: freezed == speakingTimeMinutes
          ? _value.speakingTimeMinutes
          : speakingTimeMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ParticipantDtoImplCopyWith<$Res>
    implements $ParticipantDtoCopyWith<$Res> {
  factory _$$ParticipantDtoImplCopyWith(_$ParticipantDtoImpl value,
          $Res Function(_$ParticipantDtoImpl) then) =
      __$$ParticipantDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String email,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      String role,
      String status,
      @JsonKey(name: 'joined_at') DateTime? joinedAt,
      @JsonKey(name: 'left_at') DateTime? leftAt,
      @JsonKey(name: 'speaking_time_minutes') int? speakingTimeMinutes});
}

/// @nodoc
class __$$ParticipantDtoImplCopyWithImpl<$Res>
    extends _$ParticipantDtoCopyWithImpl<$Res, _$ParticipantDtoImpl>
    implements _$$ParticipantDtoImplCopyWith<$Res> {
  __$$ParticipantDtoImplCopyWithImpl(
      _$ParticipantDtoImpl _value, $Res Function(_$ParticipantDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of ParticipantDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? avatarUrl = freezed,
    Object? role = null,
    Object? status = null,
    Object? joinedAt = freezed,
    Object? leftAt = freezed,
    Object? speakingTimeMinutes = freezed,
  }) {
    return _then(_$ParticipantDtoImpl(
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
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      joinedAt: freezed == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      leftAt: freezed == leftAt
          ? _value.leftAt
          : leftAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      speakingTimeMinutes: freezed == speakingTimeMinutes
          ? _value.speakingTimeMinutes
          : speakingTimeMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ParticipantDtoImpl implements _ParticipantDto {
  const _$ParticipantDtoImpl(
      {required this.id,
      required this.name,
      required this.email,
      @JsonKey(name: 'avatar_url') this.avatarUrl,
      required this.role,
      required this.status,
      @JsonKey(name: 'joined_at') this.joinedAt,
      @JsonKey(name: 'left_at') this.leftAt,
      @JsonKey(name: 'speaking_time_minutes') this.speakingTimeMinutes});

  factory _$ParticipantDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParticipantDtoImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String email;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  @override
  final String role;
  @override
  final String status;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'joined_at')
  final DateTime? joinedAt;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'left_at')
  final DateTime? leftAt;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'speaking_time_minutes')
  final int? speakingTimeMinutes;

  @override
  String toString() {
    return 'ParticipantDto(id: $id, name: $name, email: $email, avatarUrl: $avatarUrl, role: $role, status: $status, joinedAt: $joinedAt, leftAt: $leftAt, speakingTimeMinutes: $speakingTimeMinutes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParticipantDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt) &&
            (identical(other.leftAt, leftAt) || other.leftAt == leftAt) &&
            (identical(other.speakingTimeMinutes, speakingTimeMinutes) ||
                other.speakingTimeMinutes == speakingTimeMinutes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, email, avatarUrl, role,
      status, joinedAt, leftAt, speakingTimeMinutes);

  /// Create a copy of ParticipantDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParticipantDtoImplCopyWith<_$ParticipantDtoImpl> get copyWith =>
      __$$ParticipantDtoImplCopyWithImpl<_$ParticipantDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ParticipantDtoImplToJson(
      this,
    );
  }
}

abstract class _ParticipantDto implements ParticipantDto {
  const factory _ParticipantDto(
      {required final String id,
      required final String name,
      required final String email,
      @JsonKey(name: 'avatar_url') final String? avatarUrl,
      required final String role,
      required final String status,
      @JsonKey(name: 'joined_at') final DateTime? joinedAt,
      @JsonKey(name: 'left_at') final DateTime? leftAt,
      @JsonKey(name: 'speaking_time_minutes')
      final int? speakingTimeMinutes}) = _$ParticipantDtoImpl;

  factory _ParticipantDto.fromJson(Map<String, dynamic> json) =
      _$ParticipantDtoImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get email; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl;
  @override
  String get role;
  @override
  String get status; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'joined_at')
  DateTime? get joinedAt; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'left_at')
  DateTime? get leftAt; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'speaking_time_minutes')
  int? get speakingTimeMinutes;

  /// Create a copy of ParticipantDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParticipantDtoImplCopyWith<_$ParticipantDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActionItemDto _$ActionItemDtoFromJson(Map<String, dynamic> json) {
  return _ActionItemDto.fromJson(json);
}

/// @nodoc
mixin _$ActionItemDto {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'assignee_id')
  String get assigneeId =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'assignee_name')
  String get assigneeName =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'due_date')
  DateTime get dueDate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get priority =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'created_at')
  DateTime get createdAt =>
      throw _privateConstructorUsedError; // ignore: invalid_annotation_target
  @JsonKey(name: 'completed_at')
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this ActionItemDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActionItemDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActionItemDtoCopyWith<ActionItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActionItemDtoCopyWith<$Res> {
  factory $ActionItemDtoCopyWith(
          ActionItemDto value, $Res Function(ActionItemDto) then) =
      _$ActionItemDtoCopyWithImpl<$Res, ActionItemDto>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      @JsonKey(name: 'assignee_id') String assigneeId,
      @JsonKey(name: 'assignee_name') String assigneeName,
      @JsonKey(name: 'due_date') DateTime dueDate,
      String status,
      String priority,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'completed_at') DateTime? completedAt});
}

/// @nodoc
class _$ActionItemDtoCopyWithImpl<$Res, $Val extends ActionItemDto>
    implements $ActionItemDtoCopyWith<$Res> {
  _$ActionItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActionItemDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? assigneeId = null,
    Object? assigneeName = null,
    Object? dueDate = null,
    Object? status = null,
    Object? priority = null,
    Object? createdAt = null,
    Object? completedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      assigneeId: null == assigneeId
          ? _value.assigneeId
          : assigneeId // ignore: cast_nullable_to_non_nullable
              as String,
      assigneeName: null == assigneeName
          ? _value.assigneeName
          : assigneeName // ignore: cast_nullable_to_non_nullable
              as String,
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ActionItemDtoImplCopyWith<$Res>
    implements $ActionItemDtoCopyWith<$Res> {
  factory _$$ActionItemDtoImplCopyWith(
          _$ActionItemDtoImpl value, $Res Function(_$ActionItemDtoImpl) then) =
      __$$ActionItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      @JsonKey(name: 'assignee_id') String assigneeId,
      @JsonKey(name: 'assignee_name') String assigneeName,
      @JsonKey(name: 'due_date') DateTime dueDate,
      String status,
      String priority,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'completed_at') DateTime? completedAt});
}

/// @nodoc
class __$$ActionItemDtoImplCopyWithImpl<$Res>
    extends _$ActionItemDtoCopyWithImpl<$Res, _$ActionItemDtoImpl>
    implements _$$ActionItemDtoImplCopyWith<$Res> {
  __$$ActionItemDtoImplCopyWithImpl(
      _$ActionItemDtoImpl _value, $Res Function(_$ActionItemDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of ActionItemDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? assigneeId = null,
    Object? assigneeName = null,
    Object? dueDate = null,
    Object? status = null,
    Object? priority = null,
    Object? createdAt = null,
    Object? completedAt = freezed,
  }) {
    return _then(_$ActionItemDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      assigneeId: null == assigneeId
          ? _value.assigneeId
          : assigneeId // ignore: cast_nullable_to_non_nullable
              as String,
      assigneeName: null == assigneeName
          ? _value.assigneeName
          : assigneeName // ignore: cast_nullable_to_non_nullable
              as String,
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ActionItemDtoImpl implements _ActionItemDto {
  const _$ActionItemDtoImpl(
      {required this.id,
      required this.title,
      required this.description,
      @JsonKey(name: 'assignee_id') required this.assigneeId,
      @JsonKey(name: 'assignee_name') required this.assigneeName,
      @JsonKey(name: 'due_date') required this.dueDate,
      required this.status,
      required this.priority,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'completed_at') this.completedAt});

  factory _$ActionItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActionItemDtoImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'assignee_id')
  final String assigneeId;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'assignee_name')
  final String assigneeName;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'due_date')
  final DateTime dueDate;
  @override
  final String status;
  @override
  final String priority;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
// ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'completed_at')
  final DateTime? completedAt;

  @override
  String toString() {
    return 'ActionItemDto(id: $id, title: $title, description: $description, assigneeId: $assigneeId, assigneeName: $assigneeName, dueDate: $dueDate, status: $status, priority: $priority, createdAt: $createdAt, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActionItemDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.assigneeId, assigneeId) ||
                other.assigneeId == assigneeId) &&
            (identical(other.assigneeName, assigneeName) ||
                other.assigneeName == assigneeName) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      assigneeId,
      assigneeName,
      dueDate,
      status,
      priority,
      createdAt,
      completedAt);

  /// Create a copy of ActionItemDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActionItemDtoImplCopyWith<_$ActionItemDtoImpl> get copyWith =>
      __$$ActionItemDtoImplCopyWithImpl<_$ActionItemDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActionItemDtoImplToJson(
      this,
    );
  }
}

abstract class _ActionItemDto implements ActionItemDto {
  const factory _ActionItemDto(
          {required final String id,
          required final String title,
          required final String description,
          @JsonKey(name: 'assignee_id') required final String assigneeId,
          @JsonKey(name: 'assignee_name') required final String assigneeName,
          @JsonKey(name: 'due_date') required final DateTime dueDate,
          required final String status,
          required final String priority,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          @JsonKey(name: 'completed_at') final DateTime? completedAt}) =
      _$ActionItemDtoImpl;

  factory _ActionItemDto.fromJson(Map<String, dynamic> json) =
      _$ActionItemDtoImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'assignee_id')
  String get assigneeId; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'assignee_name')
  String get assigneeName; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'due_date')
  DateTime get dueDate;
  @override
  String get status;
  @override
  String get priority; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt; // ignore: invalid_annotation_target
  @override
  @JsonKey(name: 'completed_at')
  DateTime? get completedAt;

  /// Create a copy of ActionItemDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActionItemDtoImplCopyWith<_$ActionItemDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
