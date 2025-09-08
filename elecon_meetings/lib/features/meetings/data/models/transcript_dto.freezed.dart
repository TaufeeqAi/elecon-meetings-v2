// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transcript_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TranscriptDTO _$TranscriptDTOFromJson(Map<String, dynamic> json) {
  return _TranscriptDTO.fromJson(json);
}

/// @nodoc
mixin _$TranscriptDTO {
  String get id => throw _privateConstructorUsedError;
  String get meetingId => throw _privateConstructorUsedError;
  List<TranscriptSegment> get segments => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TranscriptDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TranscriptDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TranscriptDTOCopyWith<TranscriptDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TranscriptDTOCopyWith<$Res> {
  factory $TranscriptDTOCopyWith(
          TranscriptDTO value, $Res Function(TranscriptDTO) then) =
      _$TranscriptDTOCopyWithImpl<$Res, TranscriptDTO>;
  @useResult
  $Res call(
      {String id,
      String meetingId,
      List<TranscriptSegment> segments,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$TranscriptDTOCopyWithImpl<$Res, $Val extends TranscriptDTO>
    implements $TranscriptDTOCopyWith<$Res> {
  _$TranscriptDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TranscriptDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meetingId = null,
    Object? segments = null,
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
      segments: null == segments
          ? _value.segments
          : segments // ignore: cast_nullable_to_non_nullable
              as List<TranscriptSegment>,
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
abstract class _$$TranscriptDTOImplCopyWith<$Res>
    implements $TranscriptDTOCopyWith<$Res> {
  factory _$$TranscriptDTOImplCopyWith(
          _$TranscriptDTOImpl value, $Res Function(_$TranscriptDTOImpl) then) =
      __$$TranscriptDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String meetingId,
      List<TranscriptSegment> segments,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$TranscriptDTOImplCopyWithImpl<$Res>
    extends _$TranscriptDTOCopyWithImpl<$Res, _$TranscriptDTOImpl>
    implements _$$TranscriptDTOImplCopyWith<$Res> {
  __$$TranscriptDTOImplCopyWithImpl(
      _$TranscriptDTOImpl _value, $Res Function(_$TranscriptDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of TranscriptDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meetingId = null,
    Object? segments = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$TranscriptDTOImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      meetingId: null == meetingId
          ? _value.meetingId
          : meetingId // ignore: cast_nullable_to_non_nullable
              as String,
      segments: null == segments
          ? _value._segments
          : segments // ignore: cast_nullable_to_non_nullable
              as List<TranscriptSegment>,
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
class _$TranscriptDTOImpl implements _TranscriptDTO {
  const _$TranscriptDTOImpl(
      {required this.id,
      required this.meetingId,
      required final List<TranscriptSegment> segments,
      this.createdAt,
      this.updatedAt})
      : _segments = segments;

  factory _$TranscriptDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$TranscriptDTOImplFromJson(json);

  @override
  final String id;
  @override
  final String meetingId;
  final List<TranscriptSegment> _segments;
  @override
  List<TranscriptSegment> get segments {
    if (_segments is EqualUnmodifiableListView) return _segments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_segments);
  }

  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TranscriptDTO(id: $id, meetingId: $meetingId, segments: $segments, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TranscriptDTOImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.meetingId, meetingId) ||
                other.meetingId == meetingId) &&
            const DeepCollectionEquality().equals(other._segments, _segments) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, meetingId,
      const DeepCollectionEquality().hash(_segments), createdAt, updatedAt);

  /// Create a copy of TranscriptDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TranscriptDTOImplCopyWith<_$TranscriptDTOImpl> get copyWith =>
      __$$TranscriptDTOImplCopyWithImpl<_$TranscriptDTOImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TranscriptDTOImplToJson(
      this,
    );
  }
}

abstract class _TranscriptDTO implements TranscriptDTO {
  const factory _TranscriptDTO(
      {required final String id,
      required final String meetingId,
      required final List<TranscriptSegment> segments,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$TranscriptDTOImpl;

  factory _TranscriptDTO.fromJson(Map<String, dynamic> json) =
      _$TranscriptDTOImpl.fromJson;

  @override
  String get id;
  @override
  String get meetingId;
  @override
  List<TranscriptSegment> get segments;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of TranscriptDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TranscriptDTOImplCopyWith<_$TranscriptDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TranscriptSegment _$TranscriptSegmentFromJson(Map<String, dynamic> json) {
  return _TranscriptSegment.fromJson(json);
}

/// @nodoc
mixin _$TranscriptSegment {
  String get id => throw _privateConstructorUsedError;
  String get speakerId => throw _privateConstructorUsedError;
  String get speakerName => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;

  /// Serializes this TranscriptSegment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TranscriptSegment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TranscriptSegmentCopyWith<TranscriptSegment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TranscriptSegmentCopyWith<$Res> {
  factory $TranscriptSegmentCopyWith(
          TranscriptSegment value, $Res Function(TranscriptSegment) then) =
      _$TranscriptSegmentCopyWithImpl<$Res, TranscriptSegment>;
  @useResult
  $Res call(
      {String id,
      String speakerId,
      String speakerName,
      String text,
      DateTime timestamp,
      double confidence});
}

/// @nodoc
class _$TranscriptSegmentCopyWithImpl<$Res, $Val extends TranscriptSegment>
    implements $TranscriptSegmentCopyWith<$Res> {
  _$TranscriptSegmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TranscriptSegment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? speakerId = null,
    Object? speakerName = null,
    Object? text = null,
    Object? timestamp = null,
    Object? confidence = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      speakerId: null == speakerId
          ? _value.speakerId
          : speakerId // ignore: cast_nullable_to_non_nullable
              as String,
      speakerName: null == speakerName
          ? _value.speakerName
          : speakerName // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TranscriptSegmentImplCopyWith<$Res>
    implements $TranscriptSegmentCopyWith<$Res> {
  factory _$$TranscriptSegmentImplCopyWith(_$TranscriptSegmentImpl value,
          $Res Function(_$TranscriptSegmentImpl) then) =
      __$$TranscriptSegmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String speakerId,
      String speakerName,
      String text,
      DateTime timestamp,
      double confidence});
}

/// @nodoc
class __$$TranscriptSegmentImplCopyWithImpl<$Res>
    extends _$TranscriptSegmentCopyWithImpl<$Res, _$TranscriptSegmentImpl>
    implements _$$TranscriptSegmentImplCopyWith<$Res> {
  __$$TranscriptSegmentImplCopyWithImpl(_$TranscriptSegmentImpl _value,
      $Res Function(_$TranscriptSegmentImpl) _then)
      : super(_value, _then);

  /// Create a copy of TranscriptSegment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? speakerId = null,
    Object? speakerName = null,
    Object? text = null,
    Object? timestamp = null,
    Object? confidence = null,
  }) {
    return _then(_$TranscriptSegmentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      speakerId: null == speakerId
          ? _value.speakerId
          : speakerId // ignore: cast_nullable_to_non_nullable
              as String,
      speakerName: null == speakerName
          ? _value.speakerName
          : speakerName // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TranscriptSegmentImpl implements _TranscriptSegment {
  const _$TranscriptSegmentImpl(
      {required this.id,
      required this.speakerId,
      required this.speakerName,
      required this.text,
      required this.timestamp,
      this.confidence = 0});

  factory _$TranscriptSegmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$TranscriptSegmentImplFromJson(json);

  @override
  final String id;
  @override
  final String speakerId;
  @override
  final String speakerName;
  @override
  final String text;
  @override
  final DateTime timestamp;
  @override
  @JsonKey()
  final double confidence;

  @override
  String toString() {
    return 'TranscriptSegment(id: $id, speakerId: $speakerId, speakerName: $speakerName, text: $text, timestamp: $timestamp, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TranscriptSegmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.speakerId, speakerId) ||
                other.speakerId == speakerId) &&
            (identical(other.speakerName, speakerName) ||
                other.speakerName == speakerName) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, speakerId, speakerName, text, timestamp, confidence);

  /// Create a copy of TranscriptSegment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TranscriptSegmentImplCopyWith<_$TranscriptSegmentImpl> get copyWith =>
      __$$TranscriptSegmentImplCopyWithImpl<_$TranscriptSegmentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TranscriptSegmentImplToJson(
      this,
    );
  }
}

abstract class _TranscriptSegment implements TranscriptSegment {
  const factory _TranscriptSegment(
      {required final String id,
      required final String speakerId,
      required final String speakerName,
      required final String text,
      required final DateTime timestamp,
      final double confidence}) = _$TranscriptSegmentImpl;

  factory _TranscriptSegment.fromJson(Map<String, dynamic> json) =
      _$TranscriptSegmentImpl.fromJson;

  @override
  String get id;
  @override
  String get speakerId;
  @override
  String get speakerName;
  @override
  String get text;
  @override
  DateTime get timestamp;
  @override
  double get confidence;

  /// Create a copy of TranscriptSegment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TranscriptSegmentImplCopyWith<_$TranscriptSegmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
