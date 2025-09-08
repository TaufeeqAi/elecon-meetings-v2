// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ActionItemDTO _$ActionItemDTOFromJson(Map<String, dynamic> json) {
  return _ActionItemDTO.fromJson(json);
}

/// @nodoc
mixin _$ActionItemDTO {
  String get id => throw _privateConstructorUsedError;
  String get meetingId => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get assigneeId => throw _privateConstructorUsedError;
  String? get assigneeName => throw _privateConstructorUsedError;
  DateTime? get dueDate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get priority => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ActionItemDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActionItemDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActionItemDTOCopyWith<ActionItemDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActionItemDTOCopyWith<$Res> {
  factory $ActionItemDTOCopyWith(
          ActionItemDTO value, $Res Function(ActionItemDTO) then) =
      _$ActionItemDTOCopyWithImpl<$Res, ActionItemDTO>;
  @useResult
  $Res call(
      {String id,
      String meetingId,
      String description,
      String? assigneeId,
      String? assigneeName,
      DateTime? dueDate,
      String status,
      String? priority,
      String? category,
      List<String> tags,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$ActionItemDTOCopyWithImpl<$Res, $Val extends ActionItemDTO>
    implements $ActionItemDTOCopyWith<$Res> {
  _$ActionItemDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActionItemDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meetingId = null,
    Object? description = null,
    Object? assigneeId = freezed,
    Object? assigneeName = freezed,
    Object? dueDate = freezed,
    Object? status = null,
    Object? priority = freezed,
    Object? category = freezed,
    Object? tags = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      meetingId: null == meetingId
          ? _value.meetingId
          : meetingId // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      assigneeId: freezed == assigneeId
          ? _value.assigneeId
          : assigneeId // ignore: cast_nullable_to_non_nullable
              as String?,
      assigneeName: freezed == assigneeName
          ? _value.assigneeName
          : assigneeName // ignore: cast_nullable_to_non_nullable
              as String?,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ActionItemDTOImplCopyWith<$Res>
    implements $ActionItemDTOCopyWith<$Res> {
  factory _$$ActionItemDTOImplCopyWith(
          _$ActionItemDTOImpl value, $Res Function(_$ActionItemDTOImpl) then) =
      __$$ActionItemDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String meetingId,
      String description,
      String? assigneeId,
      String? assigneeName,
      DateTime? dueDate,
      String status,
      String? priority,
      String? category,
      List<String> tags,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$ActionItemDTOImplCopyWithImpl<$Res>
    extends _$ActionItemDTOCopyWithImpl<$Res, _$ActionItemDTOImpl>
    implements _$$ActionItemDTOImplCopyWith<$Res> {
  __$$ActionItemDTOImplCopyWithImpl(
      _$ActionItemDTOImpl _value, $Res Function(_$ActionItemDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of ActionItemDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meetingId = null,
    Object? description = null,
    Object? assigneeId = freezed,
    Object? assigneeName = freezed,
    Object? dueDate = freezed,
    Object? status = null,
    Object? priority = freezed,
    Object? category = freezed,
    Object? tags = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ActionItemDTOImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      meetingId: null == meetingId
          ? _value.meetingId
          : meetingId // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      assigneeId: freezed == assigneeId
          ? _value.assigneeId
          : assigneeId // ignore: cast_nullable_to_non_nullable
              as String?,
      assigneeName: freezed == assigneeName
          ? _value.assigneeName
          : assigneeName // ignore: cast_nullable_to_non_nullable
              as String?,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ActionItemDTOImpl implements _ActionItemDTO {
  const _$ActionItemDTOImpl(
      {required this.id,
      required this.meetingId,
      required this.description,
      this.assigneeId,
      this.assigneeName,
      this.dueDate,
      this.status = 'pending',
      this.priority,
      this.category,
      final List<String> tags = const [],
      this.createdAt,
      this.updatedAt})
      : _tags = tags;

  factory _$ActionItemDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActionItemDTOImplFromJson(json);

  @override
  final String id;
  @override
  final String meetingId;
  @override
  final String description;
  @override
  final String? assigneeId;
  @override
  final String? assigneeName;
  @override
  final DateTime? dueDate;
  @override
  @JsonKey()
  final String status;
  @override
  final String? priority;
  @override
  final String? category;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ActionItemDTO(id: $id, meetingId: $meetingId, description: $description, assigneeId: $assigneeId, assigneeName: $assigneeName, dueDate: $dueDate, status: $status, priority: $priority, category: $category, tags: $tags, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActionItemDTOImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.meetingId, meetingId) ||
                other.meetingId == meetingId) &&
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
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      meetingId,
      description,
      assigneeId,
      assigneeName,
      dueDate,
      status,
      priority,
      category,
      const DeepCollectionEquality().hash(_tags),
      createdAt,
      updatedAt);

  /// Create a copy of ActionItemDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActionItemDTOImplCopyWith<_$ActionItemDTOImpl> get copyWith =>
      __$$ActionItemDTOImplCopyWithImpl<_$ActionItemDTOImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActionItemDTOImplToJson(
      this,
    );
  }
}

abstract class _ActionItemDTO implements ActionItemDTO {
  const factory _ActionItemDTO(
      {required final String id,
      required final String meetingId,
      required final String description,
      final String? assigneeId,
      final String? assigneeName,
      final DateTime? dueDate,
      final String status,
      final String? priority,
      final String? category,
      final List<String> tags,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$ActionItemDTOImpl;

  factory _ActionItemDTO.fromJson(Map<String, dynamic> json) =
      _$ActionItemDTOImpl.fromJson;

  @override
  String get id;
  @override
  String get meetingId;
  @override
  String get description;
  @override
  String? get assigneeId;
  @override
  String? get assigneeName;
  @override
  DateTime? get dueDate;
  @override
  String get status;
  @override
  String? get priority;
  @override
  String? get category;
  @override
  List<String> get tags;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of ActionItemDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActionItemDTOImplCopyWith<_$ActionItemDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
