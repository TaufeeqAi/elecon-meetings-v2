// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meeting_flow_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MeetingFlowStep _$MeetingFlowStepFromJson(Map<String, dynamic> json) {
  return _MeetingFlowStep.fromJson(json);
}

/// @nodoc
mixin _$MeetingFlowStep {
  String get name => throw _privateConstructorUsedError;
  int get duration => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<String>? get participants => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;

  /// Serializes this MeetingFlowStep to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeetingFlowStep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeetingFlowStepCopyWith<MeetingFlowStep> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeetingFlowStepCopyWith<$Res> {
  factory $MeetingFlowStepCopyWith(
          MeetingFlowStep value, $Res Function(MeetingFlowStep) then) =
      _$MeetingFlowStepCopyWithImpl<$Res, MeetingFlowStep>;
  @useResult
  $Res call(
      {String name,
      int duration,
      int order,
      String? description,
      List<String>? participants,
      Map<String, dynamic> metadata});
}

/// @nodoc
class _$MeetingFlowStepCopyWithImpl<$Res, $Val extends MeetingFlowStep>
    implements $MeetingFlowStepCopyWith<$Res> {
  _$MeetingFlowStepCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeetingFlowStep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? duration = null,
    Object? order = null,
    Object? description = freezed,
    Object? participants = freezed,
    Object? metadata = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      participants: freezed == participants
          ? _value.participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MeetingFlowStepImplCopyWith<$Res>
    implements $MeetingFlowStepCopyWith<$Res> {
  factory _$$MeetingFlowStepImplCopyWith(_$MeetingFlowStepImpl value,
          $Res Function(_$MeetingFlowStepImpl) then) =
      __$$MeetingFlowStepImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      int duration,
      int order,
      String? description,
      List<String>? participants,
      Map<String, dynamic> metadata});
}

/// @nodoc
class __$$MeetingFlowStepImplCopyWithImpl<$Res>
    extends _$MeetingFlowStepCopyWithImpl<$Res, _$MeetingFlowStepImpl>
    implements _$$MeetingFlowStepImplCopyWith<$Res> {
  __$$MeetingFlowStepImplCopyWithImpl(
      _$MeetingFlowStepImpl _value, $Res Function(_$MeetingFlowStepImpl) _then)
      : super(_value, _then);

  /// Create a copy of MeetingFlowStep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? duration = null,
    Object? order = null,
    Object? description = freezed,
    Object? participants = freezed,
    Object? metadata = null,
  }) {
    return _then(_$MeetingFlowStepImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      participants: freezed == participants
          ? _value._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      metadata: null == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeetingFlowStepImpl implements _MeetingFlowStep {
  const _$MeetingFlowStepImpl(
      {required this.name,
      required this.duration,
      required this.order,
      this.description,
      final List<String>? participants,
      final Map<String, dynamic> metadata = const {}})
      : _participants = participants,
        _metadata = metadata;

  factory _$MeetingFlowStepImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeetingFlowStepImplFromJson(json);

  @override
  final String name;
  @override
  final int duration;
  @override
  final int order;
  @override
  final String? description;
  final List<String>? _participants;
  @override
  List<String>? get participants {
    final value = _participants;
    if (value == null) return null;
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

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
    return 'MeetingFlowStep(name: $name, duration: $duration, order: $order, description: $description, participants: $participants, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeetingFlowStepImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      name,
      duration,
      order,
      description,
      const DeepCollectionEquality().hash(_participants),
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of MeetingFlowStep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeetingFlowStepImplCopyWith<_$MeetingFlowStepImpl> get copyWith =>
      __$$MeetingFlowStepImplCopyWithImpl<_$MeetingFlowStepImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeetingFlowStepImplToJson(
      this,
    );
  }
}

abstract class _MeetingFlowStep implements MeetingFlowStep {
  const factory _MeetingFlowStep(
      {required final String name,
      required final int duration,
      required final int order,
      final String? description,
      final List<String>? participants,
      final Map<String, dynamic> metadata}) = _$MeetingFlowStepImpl;

  factory _MeetingFlowStep.fromJson(Map<String, dynamic> json) =
      _$MeetingFlowStepImpl.fromJson;

  @override
  String get name;
  @override
  int get duration;
  @override
  int get order;
  @override
  String? get description;
  @override
  List<String>? get participants;
  @override
  Map<String, dynamic> get metadata;

  /// Create a copy of MeetingFlowStep
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeetingFlowStepImplCopyWith<_$MeetingFlowStepImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
