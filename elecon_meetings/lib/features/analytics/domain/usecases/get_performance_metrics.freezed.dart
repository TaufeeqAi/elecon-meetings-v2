// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_performance_metrics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MetricsParams {
  String get userId => throw _privateConstructorUsedError;
  DateRange get dateRange => throw _privateConstructorUsedError;
  List<String>? get metricTypes => throw _privateConstructorUsedError;

  /// Create a copy of MetricsParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetricsParamsCopyWith<MetricsParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetricsParamsCopyWith<$Res> {
  factory $MetricsParamsCopyWith(
          MetricsParams value, $Res Function(MetricsParams) then) =
      _$MetricsParamsCopyWithImpl<$Res, MetricsParams>;
  @useResult
  $Res call({String userId, DateRange dateRange, List<String>? metricTypes});

  $DateRangeCopyWith<$Res> get dateRange;
}

/// @nodoc
class _$MetricsParamsCopyWithImpl<$Res, $Val extends MetricsParams>
    implements $MetricsParamsCopyWith<$Res> {
  _$MetricsParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MetricsParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? dateRange = null,
    Object? metricTypes = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      dateRange: null == dateRange
          ? _value.dateRange
          : dateRange // ignore: cast_nullable_to_non_nullable
              as DateRange,
      metricTypes: freezed == metricTypes
          ? _value.metricTypes
          : metricTypes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ) as $Val);
  }

  /// Create a copy of MetricsParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DateRangeCopyWith<$Res> get dateRange {
    return $DateRangeCopyWith<$Res>(_value.dateRange, (value) {
      return _then(_value.copyWith(dateRange: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MetricsParamsImplCopyWith<$Res>
    implements $MetricsParamsCopyWith<$Res> {
  factory _$$MetricsParamsImplCopyWith(
          _$MetricsParamsImpl value, $Res Function(_$MetricsParamsImpl) then) =
      __$$MetricsParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String userId, DateRange dateRange, List<String>? metricTypes});

  @override
  $DateRangeCopyWith<$Res> get dateRange;
}

/// @nodoc
class __$$MetricsParamsImplCopyWithImpl<$Res>
    extends _$MetricsParamsCopyWithImpl<$Res, _$MetricsParamsImpl>
    implements _$$MetricsParamsImplCopyWith<$Res> {
  __$$MetricsParamsImplCopyWithImpl(
      _$MetricsParamsImpl _value, $Res Function(_$MetricsParamsImpl) _then)
      : super(_value, _then);

  /// Create a copy of MetricsParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? dateRange = null,
    Object? metricTypes = freezed,
  }) {
    return _then(_$MetricsParamsImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      dateRange: null == dateRange
          ? _value.dateRange
          : dateRange // ignore: cast_nullable_to_non_nullable
              as DateRange,
      metricTypes: freezed == metricTypes
          ? _value._metricTypes
          : metricTypes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// @nodoc

class _$MetricsParamsImpl implements _MetricsParams {
  const _$MetricsParamsImpl(
      {required this.userId,
      required this.dateRange,
      final List<String>? metricTypes})
      : _metricTypes = metricTypes;

  @override
  final String userId;
  @override
  final DateRange dateRange;
  final List<String>? _metricTypes;
  @override
  List<String>? get metricTypes {
    final value = _metricTypes;
    if (value == null) return null;
    if (_metricTypes is EqualUnmodifiableListView) return _metricTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'MetricsParams(userId: $userId, dateRange: $dateRange, metricTypes: $metricTypes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetricsParamsImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.dateRange, dateRange) ||
                other.dateRange == dateRange) &&
            const DeepCollectionEquality()
                .equals(other._metricTypes, _metricTypes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, dateRange,
      const DeepCollectionEquality().hash(_metricTypes));

  /// Create a copy of MetricsParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetricsParamsImplCopyWith<_$MetricsParamsImpl> get copyWith =>
      __$$MetricsParamsImplCopyWithImpl<_$MetricsParamsImpl>(this, _$identity);
}

abstract class _MetricsParams implements MetricsParams {
  const factory _MetricsParams(
      {required final String userId,
      required final DateRange dateRange,
      final List<String>? metricTypes}) = _$MetricsParamsImpl;

  @override
  String get userId;
  @override
  DateRange get dateRange;
  @override
  List<String>? get metricTypes;

  /// Create a copy of MetricsParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetricsParamsImplCopyWith<_$MetricsParamsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$InsightsParams {
  String get userId => throw _privateConstructorUsedError;
  AnalyticsType get type => throw _privateConstructorUsedError;
  int? get limit => throw _privateConstructorUsedError;

  /// Create a copy of InsightsParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InsightsParamsCopyWith<InsightsParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InsightsParamsCopyWith<$Res> {
  factory $InsightsParamsCopyWith(
          InsightsParams value, $Res Function(InsightsParams) then) =
      _$InsightsParamsCopyWithImpl<$Res, InsightsParams>;
  @useResult
  $Res call({String userId, AnalyticsType type, int? limit});
}

/// @nodoc
class _$InsightsParamsCopyWithImpl<$Res, $Val extends InsightsParams>
    implements $InsightsParamsCopyWith<$Res> {
  _$InsightsParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InsightsParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? type = null,
    Object? limit = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AnalyticsType,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InsightsParamsImplCopyWith<$Res>
    implements $InsightsParamsCopyWith<$Res> {
  factory _$$InsightsParamsImplCopyWith(_$InsightsParamsImpl value,
          $Res Function(_$InsightsParamsImpl) then) =
      __$$InsightsParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String userId, AnalyticsType type, int? limit});
}

/// @nodoc
class __$$InsightsParamsImplCopyWithImpl<$Res>
    extends _$InsightsParamsCopyWithImpl<$Res, _$InsightsParamsImpl>
    implements _$$InsightsParamsImplCopyWith<$Res> {
  __$$InsightsParamsImplCopyWithImpl(
      _$InsightsParamsImpl _value, $Res Function(_$InsightsParamsImpl) _then)
      : super(_value, _then);

  /// Create a copy of InsightsParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? type = null,
    Object? limit = freezed,
  }) {
    return _then(_$InsightsParamsImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AnalyticsType,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$InsightsParamsImpl implements _InsightsParams {
  const _$InsightsParamsImpl(
      {required this.userId, required this.type, this.limit});

  @override
  final String userId;
  @override
  final AnalyticsType type;
  @override
  final int? limit;

  @override
  String toString() {
    return 'InsightsParams(userId: $userId, type: $type, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InsightsParamsImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, type, limit);

  /// Create a copy of InsightsParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InsightsParamsImplCopyWith<_$InsightsParamsImpl> get copyWith =>
      __$$InsightsParamsImplCopyWithImpl<_$InsightsParamsImpl>(
          this, _$identity);
}

abstract class _InsightsParams implements InsightsParams {
  const factory _InsightsParams(
      {required final String userId,
      required final AnalyticsType type,
      final int? limit}) = _$InsightsParamsImpl;

  @override
  String get userId;
  @override
  AnalyticsType get type;
  @override
  int? get limit;

  /// Create a copy of InsightsParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InsightsParamsImplCopyWith<_$InsightsParamsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
