// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_meeting_analytics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AnalyticsParams {
  DateRange get dateRange => throw _privateConstructorUsedError;
  List<String>? get filters => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  AnalyticsType? get type => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsParamsCopyWith<AnalyticsParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsParamsCopyWith<$Res> {
  factory $AnalyticsParamsCopyWith(
          AnalyticsParams value, $Res Function(AnalyticsParams) then) =
      _$AnalyticsParamsCopyWithImpl<$Res, AnalyticsParams>;
  @useResult
  $Res call(
      {DateRange dateRange,
      List<String>? filters,
      String? userId,
      AnalyticsType? type});

  $DateRangeCopyWith<$Res> get dateRange;
}

/// @nodoc
class _$AnalyticsParamsCopyWithImpl<$Res, $Val extends AnalyticsParams>
    implements $AnalyticsParamsCopyWith<$Res> {
  _$AnalyticsParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dateRange = null,
    Object? filters = freezed,
    Object? userId = freezed,
    Object? type = freezed,
  }) {
    return _then(_value.copyWith(
      dateRange: null == dateRange
          ? _value.dateRange
          : dateRange // ignore: cast_nullable_to_non_nullable
              as DateRange,
      filters: freezed == filters
          ? _value.filters
          : filters // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AnalyticsType?,
    ) as $Val);
  }

  /// Create a copy of AnalyticsParams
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
abstract class _$$AnalyticsParamsImplCopyWith<$Res>
    implements $AnalyticsParamsCopyWith<$Res> {
  factory _$$AnalyticsParamsImplCopyWith(_$AnalyticsParamsImpl value,
          $Res Function(_$AnalyticsParamsImpl) then) =
      __$$AnalyticsParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateRange dateRange,
      List<String>? filters,
      String? userId,
      AnalyticsType? type});

  @override
  $DateRangeCopyWith<$Res> get dateRange;
}

/// @nodoc
class __$$AnalyticsParamsImplCopyWithImpl<$Res>
    extends _$AnalyticsParamsCopyWithImpl<$Res, _$AnalyticsParamsImpl>
    implements _$$AnalyticsParamsImplCopyWith<$Res> {
  __$$AnalyticsParamsImplCopyWithImpl(
      _$AnalyticsParamsImpl _value, $Res Function(_$AnalyticsParamsImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dateRange = null,
    Object? filters = freezed,
    Object? userId = freezed,
    Object? type = freezed,
  }) {
    return _then(_$AnalyticsParamsImpl(
      dateRange: null == dateRange
          ? _value.dateRange
          : dateRange // ignore: cast_nullable_to_non_nullable
              as DateRange,
      filters: freezed == filters
          ? _value._filters
          : filters // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AnalyticsType?,
    ));
  }
}

/// @nodoc

class _$AnalyticsParamsImpl implements _AnalyticsParams {
  const _$AnalyticsParamsImpl(
      {required this.dateRange,
      final List<String>? filters,
      this.userId,
      this.type})
      : _filters = filters;

  @override
  final DateRange dateRange;
  final List<String>? _filters;
  @override
  List<String>? get filters {
    final value = _filters;
    if (value == null) return null;
    if (_filters is EqualUnmodifiableListView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? userId;
  @override
  final AnalyticsType? type;

  @override
  String toString() {
    return 'AnalyticsParams(dateRange: $dateRange, filters: $filters, userId: $userId, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsParamsImpl &&
            (identical(other.dateRange, dateRange) ||
                other.dateRange == dateRange) &&
            const DeepCollectionEquality().equals(other._filters, _filters) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dateRange,
      const DeepCollectionEquality().hash(_filters), userId, type);

  /// Create a copy of AnalyticsParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsParamsImplCopyWith<_$AnalyticsParamsImpl> get copyWith =>
      __$$AnalyticsParamsImplCopyWithImpl<_$AnalyticsParamsImpl>(
          this, _$identity);
}

abstract class _AnalyticsParams implements AnalyticsParams {
  const factory _AnalyticsParams(
      {required final DateRange dateRange,
      final List<String>? filters,
      final String? userId,
      final AnalyticsType? type}) = _$AnalyticsParamsImpl;

  @override
  DateRange get dateRange;
  @override
  List<String>? get filters;
  @override
  String? get userId;
  @override
  AnalyticsType? get type;

  /// Create a copy of AnalyticsParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsParamsImplCopyWith<_$AnalyticsParamsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
