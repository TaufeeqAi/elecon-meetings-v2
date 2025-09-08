// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'insight_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InsightEntity _$InsightEntityFromJson(Map<String, dynamic> json) {
  return _InsightEntity.fromJson(json);
}

/// @nodoc
mixin _$InsightEntity {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  InsightType get type => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  double? get confidence => throw _privateConstructorUsedError;
  List<String>? get recommendations => throw _privateConstructorUsedError;
  Map<String, dynamic> get data => throw _privateConstructorUsedError;

  /// Serializes this InsightEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InsightEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InsightEntityCopyWith<InsightEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InsightEntityCopyWith<$Res> {
  factory $InsightEntityCopyWith(
          InsightEntity value, $Res Function(InsightEntity) then) =
      _$InsightEntityCopyWithImpl<$Res, InsightEntity>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      InsightType type,
      DateTime createdAt,
      double? confidence,
      List<String>? recommendations,
      Map<String, dynamic> data});
}

/// @nodoc
class _$InsightEntityCopyWithImpl<$Res, $Val extends InsightEntity>
    implements $InsightEntityCopyWith<$Res> {
  _$InsightEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InsightEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? createdAt = null,
    Object? confidence = freezed,
    Object? recommendations = freezed,
    Object? data = null,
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
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as InsightType,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      recommendations: freezed == recommendations
          ? _value.recommendations
          : recommendations // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InsightEntityImplCopyWith<$Res>
    implements $InsightEntityCopyWith<$Res> {
  factory _$$InsightEntityImplCopyWith(
          _$InsightEntityImpl value, $Res Function(_$InsightEntityImpl) then) =
      __$$InsightEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      InsightType type,
      DateTime createdAt,
      double? confidence,
      List<String>? recommendations,
      Map<String, dynamic> data});
}

/// @nodoc
class __$$InsightEntityImplCopyWithImpl<$Res>
    extends _$InsightEntityCopyWithImpl<$Res, _$InsightEntityImpl>
    implements _$$InsightEntityImplCopyWith<$Res> {
  __$$InsightEntityImplCopyWithImpl(
      _$InsightEntityImpl _value, $Res Function(_$InsightEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of InsightEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? createdAt = null,
    Object? confidence = freezed,
    Object? recommendations = freezed,
    Object? data = null,
  }) {
    return _then(_$InsightEntityImpl(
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
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as InsightType,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      recommendations: freezed == recommendations
          ? _value._recommendations
          : recommendations // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InsightEntityImpl implements _InsightEntity {
  const _$InsightEntityImpl(
      {required this.id,
      required this.title,
      required this.description,
      required this.type,
      required this.createdAt,
      this.confidence,
      final List<String>? recommendations,
      final Map<String, dynamic> data = const {}})
      : _recommendations = recommendations,
        _data = data;

  factory _$InsightEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$InsightEntityImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final InsightType type;
  @override
  final DateTime createdAt;
  @override
  final double? confidence;
  final List<String>? _recommendations;
  @override
  List<String>? get recommendations {
    final value = _recommendations;
    if (value == null) return null;
    if (_recommendations is EqualUnmodifiableListView) return _recommendations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final Map<String, dynamic> _data;
  @override
  @JsonKey()
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  @override
  String toString() {
    return 'InsightEntity(id: $id, title: $title, description: $description, type: $type, createdAt: $createdAt, confidence: $confidence, recommendations: $recommendations, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InsightEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            const DeepCollectionEquality()
                .equals(other._recommendations, _recommendations) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      type,
      createdAt,
      confidence,
      const DeepCollectionEquality().hash(_recommendations),
      const DeepCollectionEquality().hash(_data));

  /// Create a copy of InsightEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InsightEntityImplCopyWith<_$InsightEntityImpl> get copyWith =>
      __$$InsightEntityImplCopyWithImpl<_$InsightEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InsightEntityImplToJson(
      this,
    );
  }
}

abstract class _InsightEntity implements InsightEntity {
  const factory _InsightEntity(
      {required final String id,
      required final String title,
      required final String description,
      required final InsightType type,
      required final DateTime createdAt,
      final double? confidence,
      final List<String>? recommendations,
      final Map<String, dynamic> data}) = _$InsightEntityImpl;

  factory _InsightEntity.fromJson(Map<String, dynamic> json) =
      _$InsightEntityImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  InsightType get type;
  @override
  DateTime get createdAt;
  @override
  double? get confidence;
  @override
  List<String>? get recommendations;
  @override
  Map<String, dynamic> get data;

  /// Create a copy of InsightEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InsightEntityImplCopyWith<_$InsightEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
