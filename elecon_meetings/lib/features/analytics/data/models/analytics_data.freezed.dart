// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnalyticsData _$AnalyticsDataFromJson(Map<String, dynamic> json) {
  return _AnalyticsData.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsData {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  List<ChartDataPoint> get data => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  AnalyticsType get type => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;

  /// Serializes this AnalyticsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsDataCopyWith<AnalyticsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsDataCopyWith<$Res> {
  factory $AnalyticsDataCopyWith(
          AnalyticsData value, $Res Function(AnalyticsData) then) =
      _$AnalyticsDataCopyWithImpl<$Res, AnalyticsData>;
  @useResult
  $Res call(
      {String id,
      String title,
      List<ChartDataPoint> data,
      DateTime createdAt,
      DateTime updatedAt,
      AnalyticsType type,
      Map<String, dynamic> metadata});
}

/// @nodoc
class _$AnalyticsDataCopyWithImpl<$Res, $Val extends AnalyticsData>
    implements $AnalyticsDataCopyWith<$Res> {
  _$AnalyticsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? data = null,
    Object? createdAt = null,
    Object? updatedAt = null,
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
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ChartDataPoint>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AnalyticsType,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnalyticsDataImplCopyWith<$Res>
    implements $AnalyticsDataCopyWith<$Res> {
  factory _$$AnalyticsDataImplCopyWith(
          _$AnalyticsDataImpl value, $Res Function(_$AnalyticsDataImpl) then) =
      __$$AnalyticsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      List<ChartDataPoint> data,
      DateTime createdAt,
      DateTime updatedAt,
      AnalyticsType type,
      Map<String, dynamic> metadata});
}

/// @nodoc
class __$$AnalyticsDataImplCopyWithImpl<$Res>
    extends _$AnalyticsDataCopyWithImpl<$Res, _$AnalyticsDataImpl>
    implements _$$AnalyticsDataImplCopyWith<$Res> {
  __$$AnalyticsDataImplCopyWithImpl(
      _$AnalyticsDataImpl _value, $Res Function(_$AnalyticsDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? data = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? type = null,
    Object? metadata = null,
  }) {
    return _then(_$AnalyticsDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ChartDataPoint>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AnalyticsType,
      metadata: null == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsDataImpl implements _AnalyticsData {
  const _$AnalyticsDataImpl(
      {required this.id,
      required this.title,
      required final List<ChartDataPoint> data,
      required this.createdAt,
      required this.updatedAt,
      required this.type,
      final Map<String, dynamic> metadata = const {}})
      : _data = data,
        _metadata = metadata;

  factory _$AnalyticsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalyticsDataImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  final List<ChartDataPoint> _data;
  @override
  List<ChartDataPoint> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final AnalyticsType type;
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
    return 'AnalyticsData(id: $id, title: $title, data: $data, createdAt: $createdAt, updatedAt: $updatedAt, type: $type, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      const DeepCollectionEquality().hash(_data),
      createdAt,
      updatedAt,
      type,
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of AnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsDataImplCopyWith<_$AnalyticsDataImpl> get copyWith =>
      __$$AnalyticsDataImplCopyWithImpl<_$AnalyticsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsDataImplToJson(
      this,
    );
  }
}

abstract class _AnalyticsData implements AnalyticsData {
  const factory _AnalyticsData(
      {required final String id,
      required final String title,
      required final List<ChartDataPoint> data,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      required final AnalyticsType type,
      final Map<String, dynamic> metadata}) = _$AnalyticsDataImpl;

  factory _AnalyticsData.fromJson(Map<String, dynamic> json) =
      _$AnalyticsDataImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  List<ChartDataPoint> get data;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  AnalyticsType get type;
  @override
  Map<String, dynamic> get metadata;

  /// Create a copy of AnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsDataImplCopyWith<_$AnalyticsDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChartDataPoint _$ChartDataPointFromJson(Map<String, dynamic> json) {
  return _ChartDataPoint.fromJson(json);
}

/// @nodoc
mixin _$ChartDataPoint {
  String get label => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get subcategory => throw _privateConstructorUsedError;
  Map<String, dynamic> get additionalData => throw _privateConstructorUsedError;

  /// Serializes this ChartDataPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChartDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChartDataPointCopyWith<ChartDataPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChartDataPointCopyWith<$Res> {
  factory $ChartDataPointCopyWith(
          ChartDataPoint value, $Res Function(ChartDataPoint) then) =
      _$ChartDataPointCopyWithImpl<$Res, ChartDataPoint>;
  @useResult
  $Res call(
      {String label,
      double value,
      DateTime timestamp,
      String? category,
      String? subcategory,
      Map<String, dynamic> additionalData});
}

/// @nodoc
class _$ChartDataPointCopyWithImpl<$Res, $Val extends ChartDataPoint>
    implements $ChartDataPointCopyWith<$Res> {
  _$ChartDataPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChartDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
    Object? timestamp = null,
    Object? category = freezed,
    Object? subcategory = freezed,
    Object? additionalData = null,
  }) {
    return _then(_value.copyWith(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      subcategory: freezed == subcategory
          ? _value.subcategory
          : subcategory // ignore: cast_nullable_to_non_nullable
              as String?,
      additionalData: null == additionalData
          ? _value.additionalData
          : additionalData // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChartDataPointImplCopyWith<$Res>
    implements $ChartDataPointCopyWith<$Res> {
  factory _$$ChartDataPointImplCopyWith(_$ChartDataPointImpl value,
          $Res Function(_$ChartDataPointImpl) then) =
      __$$ChartDataPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String label,
      double value,
      DateTime timestamp,
      String? category,
      String? subcategory,
      Map<String, dynamic> additionalData});
}

/// @nodoc
class __$$ChartDataPointImplCopyWithImpl<$Res>
    extends _$ChartDataPointCopyWithImpl<$Res, _$ChartDataPointImpl>
    implements _$$ChartDataPointImplCopyWith<$Res> {
  __$$ChartDataPointImplCopyWithImpl(
      _$ChartDataPointImpl _value, $Res Function(_$ChartDataPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChartDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
    Object? timestamp = null,
    Object? category = freezed,
    Object? subcategory = freezed,
    Object? additionalData = null,
  }) {
    return _then(_$ChartDataPointImpl(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      subcategory: freezed == subcategory
          ? _value.subcategory
          : subcategory // ignore: cast_nullable_to_non_nullable
              as String?,
      additionalData: null == additionalData
          ? _value._additionalData
          : additionalData // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChartDataPointImpl implements _ChartDataPoint {
  const _$ChartDataPointImpl(
      {required this.label,
      required this.value,
      required this.timestamp,
      this.category,
      this.subcategory,
      final Map<String, dynamic> additionalData = const {}})
      : _additionalData = additionalData;

  factory _$ChartDataPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChartDataPointImplFromJson(json);

  @override
  final String label;
  @override
  final double value;
  @override
  final DateTime timestamp;
  @override
  final String? category;
  @override
  final String? subcategory;
  final Map<String, dynamic> _additionalData;
  @override
  @JsonKey()
  Map<String, dynamic> get additionalData {
    if (_additionalData is EqualUnmodifiableMapView) return _additionalData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_additionalData);
  }

  @override
  String toString() {
    return 'ChartDataPoint(label: $label, value: $value, timestamp: $timestamp, category: $category, subcategory: $subcategory, additionalData: $additionalData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChartDataPointImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.subcategory, subcategory) ||
                other.subcategory == subcategory) &&
            const DeepCollectionEquality()
                .equals(other._additionalData, _additionalData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      label,
      value,
      timestamp,
      category,
      subcategory,
      const DeepCollectionEquality().hash(_additionalData));

  /// Create a copy of ChartDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChartDataPointImplCopyWith<_$ChartDataPointImpl> get copyWith =>
      __$$ChartDataPointImplCopyWithImpl<_$ChartDataPointImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChartDataPointImplToJson(
      this,
    );
  }
}

abstract class _ChartDataPoint implements ChartDataPoint {
  const factory _ChartDataPoint(
      {required final String label,
      required final double value,
      required final DateTime timestamp,
      final String? category,
      final String? subcategory,
      final Map<String, dynamic> additionalData}) = _$ChartDataPointImpl;

  factory _ChartDataPoint.fromJson(Map<String, dynamic> json) =
      _$ChartDataPointImpl.fromJson;

  @override
  String get label;
  @override
  double get value;
  @override
  DateTime get timestamp;
  @override
  String? get category;
  @override
  String? get subcategory;
  @override
  Map<String, dynamic> get additionalData;

  /// Create a copy of ChartDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChartDataPointImplCopyWith<_$ChartDataPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MetricsModel _$MetricsModelFromJson(Map<String, dynamic> json) {
  return _MetricsModel.fromJson(json);
}

/// @nodoc
mixin _$MetricsModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get currentValue => throw _privateConstructorUsedError;
  double get previousValue => throw _privateConstructorUsedError;
  double get targetValue => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  MetricTrend get trend => throw _privateConstructorUsedError;
  List<HistoricalDataPoint> get history => throw _privateConstructorUsedError;
  double get changePercentage => throw _privateConstructorUsedError;

  /// Serializes this MetricsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MetricsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetricsModelCopyWith<MetricsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetricsModelCopyWith<$Res> {
  factory $MetricsModelCopyWith(
          MetricsModel value, $Res Function(MetricsModel) then) =
      _$MetricsModelCopyWithImpl<$Res, MetricsModel>;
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
class _$MetricsModelCopyWithImpl<$Res, $Val extends MetricsModel>
    implements $MetricsModelCopyWith<$Res> {
  _$MetricsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MetricsModel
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
abstract class _$$MetricsModelImplCopyWith<$Res>
    implements $MetricsModelCopyWith<$Res> {
  factory _$$MetricsModelImplCopyWith(
          _$MetricsModelImpl value, $Res Function(_$MetricsModelImpl) then) =
      __$$MetricsModelImplCopyWithImpl<$Res>;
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
class __$$MetricsModelImplCopyWithImpl<$Res>
    extends _$MetricsModelCopyWithImpl<$Res, _$MetricsModelImpl>
    implements _$$MetricsModelImplCopyWith<$Res> {
  __$$MetricsModelImplCopyWithImpl(
      _$MetricsModelImpl _value, $Res Function(_$MetricsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MetricsModel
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
    return _then(_$MetricsModelImpl(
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
class _$MetricsModelImpl implements _MetricsModel {
  const _$MetricsModelImpl(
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

  factory _$MetricsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetricsModelImplFromJson(json);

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
    return 'MetricsModel(id: $id, name: $name, currentValue: $currentValue, previousValue: $previousValue, targetValue: $targetValue, unit: $unit, trend: $trend, history: $history, changePercentage: $changePercentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetricsModelImpl &&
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

  /// Create a copy of MetricsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetricsModelImplCopyWith<_$MetricsModelImpl> get copyWith =>
      __$$MetricsModelImplCopyWithImpl<_$MetricsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetricsModelImplToJson(
      this,
    );
  }
}

abstract class _MetricsModel implements MetricsModel {
  const factory _MetricsModel(
      {required final String id,
      required final String name,
      required final double currentValue,
      required final double previousValue,
      required final double targetValue,
      required final String unit,
      required final MetricTrend trend,
      required final List<HistoricalDataPoint> history,
      final double changePercentage}) = _$MetricsModelImpl;

  factory _MetricsModel.fromJson(Map<String, dynamic> json) =
      _$MetricsModelImpl.fromJson;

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

  /// Create a copy of MetricsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetricsModelImplCopyWith<_$MetricsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HistoricalDataPoint _$HistoricalDataPointFromJson(Map<String, dynamic> json) {
  return _HistoricalDataPoint.fromJson(json);
}

/// @nodoc
mixin _$HistoricalDataPoint {
  DateTime get timestamp => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this HistoricalDataPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoricalDataPointCopyWith<HistoricalDataPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoricalDataPointCopyWith<$Res> {
  factory $HistoricalDataPointCopyWith(
          HistoricalDataPoint value, $Res Function(HistoricalDataPoint) then) =
      _$HistoricalDataPointCopyWithImpl<$Res, HistoricalDataPoint>;
  @useResult
  $Res call({DateTime timestamp, double value, String? note});
}

/// @nodoc
class _$HistoricalDataPointCopyWithImpl<$Res, $Val extends HistoricalDataPoint>
    implements $HistoricalDataPointCopyWith<$Res> {
  _$HistoricalDataPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? value = null,
    Object? note = freezed,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoricalDataPointImplCopyWith<$Res>
    implements $HistoricalDataPointCopyWith<$Res> {
  factory _$$HistoricalDataPointImplCopyWith(_$HistoricalDataPointImpl value,
          $Res Function(_$HistoricalDataPointImpl) then) =
      __$$HistoricalDataPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime timestamp, double value, String? note});
}

/// @nodoc
class __$$HistoricalDataPointImplCopyWithImpl<$Res>
    extends _$HistoricalDataPointCopyWithImpl<$Res, _$HistoricalDataPointImpl>
    implements _$$HistoricalDataPointImplCopyWith<$Res> {
  __$$HistoricalDataPointImplCopyWithImpl(_$HistoricalDataPointImpl _value,
      $Res Function(_$HistoricalDataPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? value = null,
    Object? note = freezed,
  }) {
    return _then(_$HistoricalDataPointImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoricalDataPointImpl implements _HistoricalDataPoint {
  const _$HistoricalDataPointImpl(
      {required this.timestamp, required this.value, this.note});

  factory _$HistoricalDataPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoricalDataPointImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  final double value;
  @override
  final String? note;

  @override
  String toString() {
    return 'HistoricalDataPoint(timestamp: $timestamp, value: $value, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoricalDataPointImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timestamp, value, note);

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoricalDataPointImplCopyWith<_$HistoricalDataPointImpl> get copyWith =>
      __$$HistoricalDataPointImplCopyWithImpl<_$HistoricalDataPointImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoricalDataPointImplToJson(
      this,
    );
  }
}

abstract class _HistoricalDataPoint implements HistoricalDataPoint {
  const factory _HistoricalDataPoint(
      {required final DateTime timestamp,
      required final double value,
      final String? note}) = _$HistoricalDataPointImpl;

  factory _HistoricalDataPoint.fromJson(Map<String, dynamic> json) =
      _$HistoricalDataPointImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  double get value;
  @override
  String? get note;

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoricalDataPointImplCopyWith<_$HistoricalDataPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
