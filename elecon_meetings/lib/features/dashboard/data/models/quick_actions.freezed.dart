// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_actions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuickActionItem _$QuickActionItemFromJson(Map<String, dynamic> json) {
  return _QuickActionItem.fromJson(json);
}

/// @nodoc
mixin _$QuickActionItem {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  String get route => throw _privateConstructorUsedError;
  bool get isEnabled => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int? get badgeCount => throw _privateConstructorUsedError;

  /// Serializes this QuickActionItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuickActionItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuickActionItemCopyWith<QuickActionItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickActionItemCopyWith<$Res> {
  factory $QuickActionItemCopyWith(
          QuickActionItem value, $Res Function(QuickActionItem) then) =
      _$QuickActionItemCopyWithImpl<$Res, QuickActionItem>;
  @useResult
  $Res call(
      {String id,
      String title,
      String icon,
      String route,
      bool isEnabled,
      String? description,
      int? badgeCount});
}

/// @nodoc
class _$QuickActionItemCopyWithImpl<$Res, $Val extends QuickActionItem>
    implements $QuickActionItemCopyWith<$Res> {
  _$QuickActionItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuickActionItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? icon = null,
    Object? route = null,
    Object? isEnabled = null,
    Object? description = freezed,
    Object? badgeCount = freezed,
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
      icon: null == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      route: null == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      badgeCount: freezed == badgeCount
          ? _value.badgeCount
          : badgeCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickActionItemImplCopyWith<$Res>
    implements $QuickActionItemCopyWith<$Res> {
  factory _$$QuickActionItemImplCopyWith(_$QuickActionItemImpl value,
          $Res Function(_$QuickActionItemImpl) then) =
      __$$QuickActionItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String icon,
      String route,
      bool isEnabled,
      String? description,
      int? badgeCount});
}

/// @nodoc
class __$$QuickActionItemImplCopyWithImpl<$Res>
    extends _$QuickActionItemCopyWithImpl<$Res, _$QuickActionItemImpl>
    implements _$$QuickActionItemImplCopyWith<$Res> {
  __$$QuickActionItemImplCopyWithImpl(
      _$QuickActionItemImpl _value, $Res Function(_$QuickActionItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuickActionItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? icon = null,
    Object? route = null,
    Object? isEnabled = null,
    Object? description = freezed,
    Object? badgeCount = freezed,
  }) {
    return _then(_$QuickActionItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      route: null == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      badgeCount: freezed == badgeCount
          ? _value.badgeCount
          : badgeCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickActionItemImpl implements _QuickActionItem {
  const _$QuickActionItemImpl(
      {required this.id,
      required this.title,
      required this.icon,
      required this.route,
      this.isEnabled = false,
      this.description,
      this.badgeCount});

  factory _$QuickActionItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickActionItemImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String icon;
  @override
  final String route;
  @override
  @JsonKey()
  final bool isEnabled;
  @override
  final String? description;
  @override
  final int? badgeCount;

  @override
  String toString() {
    return 'QuickActionItem(id: $id, title: $title, icon: $icon, route: $route, isEnabled: $isEnabled, description: $description, badgeCount: $badgeCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickActionItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.route, route) || other.route == route) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.badgeCount, badgeCount) ||
                other.badgeCount == badgeCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, title, icon, route, isEnabled, description, badgeCount);

  /// Create a copy of QuickActionItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickActionItemImplCopyWith<_$QuickActionItemImpl> get copyWith =>
      __$$QuickActionItemImplCopyWithImpl<_$QuickActionItemImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickActionItemImplToJson(
      this,
    );
  }
}

abstract class _QuickActionItem implements QuickActionItem {
  const factory _QuickActionItem(
      {required final String id,
      required final String title,
      required final String icon,
      required final String route,
      final bool isEnabled,
      final String? description,
      final int? badgeCount}) = _$QuickActionItemImpl;

  factory _QuickActionItem.fromJson(Map<String, dynamic> json) =
      _$QuickActionItemImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get icon;
  @override
  String get route;
  @override
  bool get isEnabled;
  @override
  String? get description;
  @override
  int? get badgeCount;

  /// Create a copy of QuickActionItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuickActionItemImplCopyWith<_$QuickActionItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
