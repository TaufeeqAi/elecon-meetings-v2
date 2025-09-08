// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'metrics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MetricsEntity _$MetricsEntityFromJson(Map<String, dynamic> json) {
  return _MetricsEntity.fromJson(json);
}

/// @nodoc
mixin _$MetricsEntity {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get currentValue => throw _privateConstructorUsedError;
  double get previousValue => throw _privateConstructorUsedError;
  double get targetValue => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  MetricTrend get trend => throw _privateConstructorUsedError;
  List<HistoricalDataPoint> get history => throw _privateConstructorUsedError;
  double get changePercentage => throw _privateConstructorUsedError;

  /// Serializes this MetricsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MetricsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetricsEntityCopyWith<MetricsEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetricsEntityCopyWith<$Res> {
  factory $MetricsEntityCopyWith(
          MetricsEntity value, $Res Function(MetricsEntity) then) =
      _$MetricsEntityCopyWithImpl<$Res, MetricsEntity>;
  @useResult
  $Res call(
      {String id,
      String name,
      double currentValue,
      double previousValue,
      double targetValue,
      String unit,
      MetricTrend trend,
      List<HistoricalDataPoint> history,
      double changePercentage});
}

/// @nodoc
class _$MetricsEntityCopyWithImpl<$Res, $Val extends MetricsEntity>
    implements $MetricsEntityCopyWith<$Res> {
  _$MetricsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MetricsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currentValue = null,
    Object? previousValue = null,
    Object? targetValue = null,
    Object? unit = null,
    Object? trend = null,
    Object? history = null,
    Object? changePercentage = null,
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
      currentValue: null == currentValue
          ? _value.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      previousValue: null == previousValue
          ? _value.previousValue
          : previousValue // ignore: cast_nullable_to_non_nullable
              as double,
      targetValue: null == targetValue
          ? _value.targetValue
          : targetValue // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      trend: null == trend
          ? _value.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as MetricTrend,
      history: null == history
          ? _value.history
          : history // ignore: cast_nullable_to_non_nullable
              as List<HistoricalDataPoint>,
      changePercentage: null == changePercentage
          ? _value.changePercentage
          : changePercentage // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MetricsEntityImplCopyWith<$Res>
    implements $MetricsEntityCopyWith<$Res> {
  factory _$$MetricsEntityImplCopyWith(
          _$MetricsEntityImpl value, $Res Function(_$MetricsEntityImpl) then) =
      __$$MetricsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      double currentValue,
      double previousValue,
      double targetValue,
      String unit,
      MetricTrend trend,
      List<HistoricalDataPoint> history,
      double changePercentage});
}

/// @nodoc
class __$$MetricsEntityImplCopyWithImpl<$Res>
    extends _$MetricsEntityCopyWithImpl<$Res, _$MetricsEntityImpl>
    implements _$$MetricsEntityImplCopyWith<$Res> {
  __$$MetricsEntityImplCopyWithImpl(
      _$MetricsEntityImpl _value, $Res Function(_$MetricsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of MetricsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currentValue = null,
    Object? previousValue = null,
    Object? targetValue = null,
    Object? unit = null,
    Object? trend = null,
    Object? history = null,
    Object? changePercentage = null,
  }) {
    return _then(_$MetricsEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      currentValue: null == currentValue
          ? _value.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      previousValue: null == previousValue
          ? _value.previousValue
          : previousValue // ignore: cast_nullable_to_non_nullable
              as double,
      targetValue: null == targetValue
          ? _value.targetValue
          : targetValue // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      trend: null == trend
          ? _value.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as MetricTrend,
      history: null == history
          ? _value._history
          : history // ignore: cast_nullable_to_non_nullable
              as List<HistoricalDataPoint>,
      changePercentage: null == changePercentage
          ? _value.changePercentage
          : changePercentage // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MetricsEntityImpl implements _MetricsEntity {
  const _$MetricsEntityImpl(
      {required this.id,
      required this.name,
      required this.currentValue,
      required this.previousValue,
      required this.targetValue,
      required this.unit,
      required this.trend,
      required final List<HistoricalDataPoint> history,
      this.changePercentage = 0.0})
      : _history = history;

  factory _$MetricsEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetricsEntityImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final double currentValue;
  @override
  final double previousValue;
  @override
  final double targetValue;
  @override
  final String unit;
  @override
  final MetricTrend trend;
  final List<HistoricalDataPoint> _history;
  @override
  List<HistoricalDataPoint> get history {
    if (_history is EqualUnmodifiableListView) return _history;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_history);
  }

  @override
  @JsonKey()
  final double changePercentage;

  @override
  String toString() {
    return 'MetricsEntity(id: $id, name: $name, currentValue: $currentValue, previousValue: $previousValue, targetValue: $targetValue, unit: $unit, trend: $trend, history: $history, changePercentage: $changePercentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetricsEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.previousValue, previousValue) ||
                other.previousValue == previousValue) &&
            (identical(other.targetValue, targetValue) ||
                other.targetValue == targetValue) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.trend, trend) || other.trend == trend) &&
            const DeepCollectionEquality().equals(other._history, _history) &&
            (identical(other.changePercentage, changePercentage) ||
                other.changePercentage == changePercentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      currentValue,
      previousValue,
      targetValue,
      unit,
      trend,
      const DeepCollectionEquality().hash(_history),
      changePercentage);

  /// Create a copy of MetricsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetricsEntityImplCopyWith<_$MetricsEntityImpl> get copyWith =>
      __$$MetricsEntityImplCopyWithImpl<_$MetricsEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetricsEntityImplToJson(
      this,
    );
  }
}

abstract class _MetricsEntity implements MetricsEntity {
  const factory _MetricsEntity(
      {required final String id,
      required final String name,
      required final double currentValue,
      required final double previousValue,
      required final double targetValue,
      required final String unit,
      required final MetricTrend trend,
      required final List<HistoricalDataPoint> history,
      final double changePercentage}) = _$MetricsEntityImpl;

  factory _MetricsEntity.fromJson(Map<String, dynamic> json) =
      _$MetricsEntityImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  double get currentValue;
  @override
  double get previousValue;
  @override
  double get targetValue;
  @override
  String get unit;
  @override
  MetricTrend get trend;
  @override
  List<HistoricalDataPoint> get history;
  @override
  double get changePercentage;

  /// Create a copy of MetricsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetricsEntityImplCopyWith<_$MetricsEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
