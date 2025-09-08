// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReportEntity _$ReportEntityFromJson(Map<String, dynamic> json) {
  return _ReportEntity.fromJson(json);
}

/// @nodoc
mixin _$ReportEntity {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  ReportType get type => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  List<String> get charts => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;

  /// Serializes this ReportEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportEntityCopyWith<ReportEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportEntityCopyWith<$Res> {
  factory $ReportEntityCopyWith(
          ReportEntity value, $Res Function(ReportEntity) then) =
      _$ReportEntityCopyWithImpl<$Res, ReportEntity>;
  @useResult
  $Res call(
      {String id,
      String title,
      ReportType type,
      DateTime createdAt,
      String content,
      List<String> charts,
      Map<String, dynamic> metadata});
}

/// @nodoc
class _$ReportEntityCopyWithImpl<$Res, $Val extends ReportEntity>
    implements $ReportEntityCopyWith<$Res> {
  _$ReportEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? type = null,
    Object? createdAt = null,
    Object? content = null,
    Object? charts = null,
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
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ReportType,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      charts: null == charts
          ? _value.charts
          : charts // ignore: cast_nullable_to_non_nullable
              as List<String>,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReportEntityImplCopyWith<$Res>
    implements $ReportEntityCopyWith<$Res> {
  factory _$$ReportEntityImplCopyWith(
          _$ReportEntityImpl value, $Res Function(_$ReportEntityImpl) then) =
      __$$ReportEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      ReportType type,
      DateTime createdAt,
      String content,
      List<String> charts,
      Map<String, dynamic> metadata});
}

/// @nodoc
class __$$ReportEntityImplCopyWithImpl<$Res>
    extends _$ReportEntityCopyWithImpl<$Res, _$ReportEntityImpl>
    implements _$$ReportEntityImplCopyWith<$Res> {
  __$$ReportEntityImplCopyWithImpl(
      _$ReportEntityImpl _value, $Res Function(_$ReportEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? type = null,
    Object? createdAt = null,
    Object? content = null,
    Object? charts = null,
    Object? metadata = null,
  }) {
    return _then(_$ReportEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ReportType,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      charts: null == charts
          ? _value._charts
          : charts // ignore: cast_nullable_to_non_nullable
              as List<String>,
      metadata: null == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportEntityImpl implements _ReportEntity {
  const _$ReportEntityImpl(
      {required this.id,
      required this.title,
      required this.type,
      required this.createdAt,
      required this.content,
      required final List<String> charts,
      final Map<String, dynamic> metadata = const {}})
      : _charts = charts,
        _metadata = metadata;

  factory _$ReportEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportEntityImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final ReportType type;
  @override
  final DateTime createdAt;
  @override
  final String content;
  final List<String> _charts;
  @override
  List<String> get charts {
    if (_charts is EqualUnmodifiableListView) return _charts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_charts);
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
    return 'ReportEntity(id: $id, title: $title, type: $type, createdAt: $createdAt, content: $content, charts: $charts, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._charts, _charts) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      type,
      createdAt,
      content,
      const DeepCollectionEquality().hash(_charts),
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of ReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportEntityImplCopyWith<_$ReportEntityImpl> get copyWith =>
      __$$ReportEntityImplCopyWithImpl<_$ReportEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportEntityImplToJson(
      this,
    );
  }
}

abstract class _ReportEntity implements ReportEntity {
  const factory _ReportEntity(
      {required final String id,
      required final String title,
      required final ReportType type,
      required final DateTime createdAt,
      required final String content,
      required final List<String> charts,
      final Map<String, dynamic> metadata}) = _$ReportEntityImpl;

  factory _ReportEntity.fromJson(Map<String, dynamic> json) =
      _$ReportEntityImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  ReportType get type;
  @override
  DateTime get createdAt;
  @override
  String get content;
  @override
  List<String> get charts;
  @override
  Map<String, dynamic> get metadata;

  /// Create a copy of ReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportEntityImplCopyWith<_$ReportEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReportConfig _$ReportConfigFromJson(Map<String, dynamic> json) {
  return _ReportConfig.fromJson(json);
}

/// @nodoc
mixin _$ReportConfig {
  DateRange get dateRange => throw _privateConstructorUsedError;
  List<String> get includeMetrics => throw _privateConstructorUsedError;
  String get format => throw _privateConstructorUsedError;
  String? get templateId => throw _privateConstructorUsedError;
  Map<String, dynamic> get customSettings => throw _privateConstructorUsedError;

  /// Serializes this ReportConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReportConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportConfigCopyWith<ReportConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportConfigCopyWith<$Res> {
  factory $ReportConfigCopyWith(
          ReportConfig value, $Res Function(ReportConfig) then) =
      _$ReportConfigCopyWithImpl<$Res, ReportConfig>;
  @useResult
  $Res call(
      {DateRange dateRange,
      List<String> includeMetrics,
      String format,
      String? templateId,
      Map<String, dynamic> customSettings});

  $DateRangeCopyWith<$Res> get dateRange;
}

/// @nodoc
class _$ReportConfigCopyWithImpl<$Res, $Val extends ReportConfig>
    implements $ReportConfigCopyWith<$Res> {
  _$ReportConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dateRange = null,
    Object? includeMetrics = null,
    Object? format = null,
    Object? templateId = freezed,
    Object? customSettings = null,
  }) {
    return _then(_value.copyWith(
      dateRange: null == dateRange
          ? _value.dateRange
          : dateRange // ignore: cast_nullable_to_non_nullable
              as DateRange,
      includeMetrics: null == includeMetrics
          ? _value.includeMetrics
          : includeMetrics // ignore: cast_nullable_to_non_nullable
              as List<String>,
      format: null == format
          ? _value.format
          : format // ignore: cast_nullable_to_non_nullable
              as String,
      templateId: freezed == templateId
          ? _value.templateId
          : templateId // ignore: cast_nullable_to_non_nullable
              as String?,
      customSettings: null == customSettings
          ? _value.customSettings
          : customSettings // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }

  /// Create a copy of ReportConfig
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
abstract class _$$ReportConfigImplCopyWith<$Res>
    implements $ReportConfigCopyWith<$Res> {
  factory _$$ReportConfigImplCopyWith(
          _$ReportConfigImpl value, $Res Function(_$ReportConfigImpl) then) =
      __$$ReportConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateRange dateRange,
      List<String> includeMetrics,
      String format,
      String? templateId,
      Map<String, dynamic> customSettings});

  @override
  $DateRangeCopyWith<$Res> get dateRange;
}

/// @nodoc
class __$$ReportConfigImplCopyWithImpl<$Res>
    extends _$ReportConfigCopyWithImpl<$Res, _$ReportConfigImpl>
    implements _$$ReportConfigImplCopyWith<$Res> {
  __$$ReportConfigImplCopyWithImpl(
      _$ReportConfigImpl _value, $Res Function(_$ReportConfigImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReportConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dateRange = null,
    Object? includeMetrics = null,
    Object? format = null,
    Object? templateId = freezed,
    Object? customSettings = null,
  }) {
    return _then(_$ReportConfigImpl(
      dateRange: null == dateRange
          ? _value.dateRange
          : dateRange // ignore: cast_nullable_to_non_nullable
              as DateRange,
      includeMetrics: null == includeMetrics
          ? _value._includeMetrics
          : includeMetrics // ignore: cast_nullable_to_non_nullable
              as List<String>,
      format: null == format
          ? _value.format
          : format // ignore: cast_nullable_to_non_nullable
              as String,
      templateId: freezed == templateId
          ? _value.templateId
          : templateId // ignore: cast_nullable_to_non_nullable
              as String?,
      customSettings: null == customSettings
          ? _value._customSettings
          : customSettings // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportConfigImpl implements _ReportConfig {
  const _$ReportConfigImpl(
      {required this.dateRange,
      required final List<String> includeMetrics,
      required this.format,
      this.templateId,
      final Map<String, dynamic> customSettings = const {}})
      : _includeMetrics = includeMetrics,
        _customSettings = customSettings;

  factory _$ReportConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportConfigImplFromJson(json);

  @override
  final DateRange dateRange;
  final List<String> _includeMetrics;
  @override
  List<String> get includeMetrics {
    if (_includeMetrics is EqualUnmodifiableListView) return _includeMetrics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_includeMetrics);
  }

  @override
  final String format;
  @override
  final String? templateId;
  final Map<String, dynamic> _customSettings;
  @override
  @JsonKey()
  Map<String, dynamic> get customSettings {
    if (_customSettings is EqualUnmodifiableMapView) return _customSettings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_customSettings);
  }

  @override
  String toString() {
    return 'ReportConfig(dateRange: $dateRange, includeMetrics: $includeMetrics, format: $format, templateId: $templateId, customSettings: $customSettings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportConfigImpl &&
            (identical(other.dateRange, dateRange) ||
                other.dateRange == dateRange) &&
            const DeepCollectionEquality()
                .equals(other._includeMetrics, _includeMetrics) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.templateId, templateId) ||
                other.templateId == templateId) &&
            const DeepCollectionEquality()
                .equals(other._customSettings, _customSettings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      dateRange,
      const DeepCollectionEquality().hash(_includeMetrics),
      format,
      templateId,
      const DeepCollectionEquality().hash(_customSettings));

  /// Create a copy of ReportConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportConfigImplCopyWith<_$ReportConfigImpl> get copyWith =>
      __$$ReportConfigImplCopyWithImpl<_$ReportConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportConfigImplToJson(
      this,
    );
  }
}

abstract class _ReportConfig implements ReportConfig {
  const factory _ReportConfig(
      {required final DateRange dateRange,
      required final List<String> includeMetrics,
      required final String format,
      final String? templateId,
      final Map<String, dynamic> customSettings}) = _$ReportConfigImpl;

  factory _ReportConfig.fromJson(Map<String, dynamic> json) =
      _$ReportConfigImpl.fromJson;

  @override
  DateRange get dateRange;
  @override
  List<String> get includeMetrics;
  @override
  String get format;
  @override
  String? get templateId;
  @override
  Map<String, dynamic> get customSettings;

  /// Create a copy of ReportConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportConfigImplCopyWith<_$ReportConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
