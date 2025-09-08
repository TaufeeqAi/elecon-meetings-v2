// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generate_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ReportParams {
  ReportType get type => throw _privateConstructorUsedError;
  ReportConfig get config => throw _privateConstructorUsedError;

  /// Create a copy of ReportParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportParamsCopyWith<ReportParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportParamsCopyWith<$Res> {
  factory $ReportParamsCopyWith(
          ReportParams value, $Res Function(ReportParams) then) =
      _$ReportParamsCopyWithImpl<$Res, ReportParams>;
  @useResult
  $Res call({ReportType type, ReportConfig config});

  $ReportConfigCopyWith<$Res> get config;
}

/// @nodoc
class _$ReportParamsCopyWithImpl<$Res, $Val extends ReportParams>
    implements $ReportParamsCopyWith<$Res> {
  _$ReportParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? config = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ReportType,
      config: null == config
          ? _value.config
          : config // ignore: cast_nullable_to_non_nullable
              as ReportConfig,
    ) as $Val);
  }

  /// Create a copy of ReportParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportConfigCopyWith<$Res> get config {
    return $ReportConfigCopyWith<$Res>(_value.config, (value) {
      return _then(_value.copyWith(config: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReportParamsImplCopyWith<$Res>
    implements $ReportParamsCopyWith<$Res> {
  factory _$$ReportParamsImplCopyWith(
          _$ReportParamsImpl value, $Res Function(_$ReportParamsImpl) then) =
      __$$ReportParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ReportType type, ReportConfig config});

  @override
  $ReportConfigCopyWith<$Res> get config;
}

/// @nodoc
class __$$ReportParamsImplCopyWithImpl<$Res>
    extends _$ReportParamsCopyWithImpl<$Res, _$ReportParamsImpl>
    implements _$$ReportParamsImplCopyWith<$Res> {
  __$$ReportParamsImplCopyWithImpl(
      _$ReportParamsImpl _value, $Res Function(_$ReportParamsImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReportParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? config = null,
  }) {
    return _then(_$ReportParamsImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ReportType,
      config: null == config
          ? _value.config
          : config // ignore: cast_nullable_to_non_nullable
              as ReportConfig,
    ));
  }
}

/// @nodoc

class _$ReportParamsImpl implements _ReportParams {
  const _$ReportParamsImpl({required this.type, required this.config});

  @override
  final ReportType type;
  @override
  final ReportConfig config;

  @override
  String toString() {
    return 'ReportParams(type: $type, config: $config)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportParamsImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.config, config) || other.config == config));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type, config);

  /// Create a copy of ReportParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportParamsImplCopyWith<_$ReportParamsImpl> get copyWith =>
      __$$ReportParamsImplCopyWithImpl<_$ReportParamsImpl>(this, _$identity);
}

abstract class _ReportParams implements ReportParams {
  const factory _ReportParams(
      {required final ReportType type,
      required final ReportConfig config}) = _$ReportParamsImpl;

  @override
  ReportType get type;
  @override
  ReportConfig get config;

  /// Create a copy of ReportParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportParamsImplCopyWith<_$ReportParamsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
