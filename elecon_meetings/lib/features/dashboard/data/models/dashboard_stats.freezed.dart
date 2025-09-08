// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DashboardStats _$DashboardStatsFromJson(Map<String, dynamic> json) {
  return _DashboardStats.fromJson(json);
}

/// @nodoc
mixin _$DashboardStats {
  int get totalMeetings => throw _privateConstructorUsedError;
  int get pendingMeetings => throw _privateConstructorUsedError;
  int get completedMeetings => throw _privateConstructorUsedError;
  int get actionItems => throw _privateConstructorUsedError;
  double get averageDuration => throw _privateConstructorUsedError;
  int get participantsCount => throw _privateConstructorUsedError;
  List<MeetingActivity> get recentActivity =>
      throw _privateConstructorUsedError;
  List<QuickActionItem> get quickActions => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this DashboardStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardStatsCopyWith<DashboardStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardStatsCopyWith<$Res> {
  factory $DashboardStatsCopyWith(
          DashboardStats value, $Res Function(DashboardStats) then) =
      _$DashboardStatsCopyWithImpl<$Res, DashboardStats>;
  @useResult
  $Res call(
      {int totalMeetings,
      int pendingMeetings,
      int completedMeetings,
      int actionItems,
      double averageDuration,
      int participantsCount,
      List<MeetingActivity> recentActivity,
      List<QuickActionItem> quickActions,
      DateTime? lastUpdated});
}

/// @nodoc
class _$DashboardStatsCopyWithImpl<$Res, $Val extends DashboardStats>
    implements $DashboardStatsCopyWith<$Res> {
  _$DashboardStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalMeetings = null,
    Object? pendingMeetings = null,
    Object? completedMeetings = null,
    Object? actionItems = null,
    Object? averageDuration = null,
    Object? participantsCount = null,
    Object? recentActivity = null,
    Object? quickActions = null,
    Object? lastUpdated = freezed,
  }) {
    return _then(_value.copyWith(
      totalMeetings: null == totalMeetings
          ? _value.totalMeetings
          : totalMeetings // ignore: cast_nullable_to_non_nullable
              as int,
      pendingMeetings: null == pendingMeetings
          ? _value.pendingMeetings
          : pendingMeetings // ignore: cast_nullable_to_non_nullable
              as int,
      completedMeetings: null == completedMeetings
          ? _value.completedMeetings
          : completedMeetings // ignore: cast_nullable_to_non_nullable
              as int,
      actionItems: null == actionItems
          ? _value.actionItems
          : actionItems // ignore: cast_nullable_to_non_nullable
              as int,
      averageDuration: null == averageDuration
          ? _value.averageDuration
          : averageDuration // ignore: cast_nullable_to_non_nullable
              as double,
      participantsCount: null == participantsCount
          ? _value.participantsCount
          : participantsCount // ignore: cast_nullable_to_non_nullable
              as int,
      recentActivity: null == recentActivity
          ? _value.recentActivity
          : recentActivity // ignore: cast_nullable_to_non_nullable
              as List<MeetingActivity>,
      quickActions: null == quickActions
          ? _value.quickActions
          : quickActions // ignore: cast_nullable_to_non_nullable
              as List<QuickActionItem>,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardStatsImplCopyWith<$Res>
    implements $DashboardStatsCopyWith<$Res> {
  factory _$$DashboardStatsImplCopyWith(_$DashboardStatsImpl value,
          $Res Function(_$DashboardStatsImpl) then) =
      __$$DashboardStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalMeetings,
      int pendingMeetings,
      int completedMeetings,
      int actionItems,
      double averageDuration,
      int participantsCount,
      List<MeetingActivity> recentActivity,
      List<QuickActionItem> quickActions,
      DateTime? lastUpdated});
}

/// @nodoc
class __$$DashboardStatsImplCopyWithImpl<$Res>
    extends _$DashboardStatsCopyWithImpl<$Res, _$DashboardStatsImpl>
    implements _$$DashboardStatsImplCopyWith<$Res> {
  __$$DashboardStatsImplCopyWithImpl(
      _$DashboardStatsImpl _value, $Res Function(_$DashboardStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalMeetings = null,
    Object? pendingMeetings = null,
    Object? completedMeetings = null,
    Object? actionItems = null,
    Object? averageDuration = null,
    Object? participantsCount = null,
    Object? recentActivity = null,
    Object? quickActions = null,
    Object? lastUpdated = freezed,
  }) {
    return _then(_$DashboardStatsImpl(
      totalMeetings: null == totalMeetings
          ? _value.totalMeetings
          : totalMeetings // ignore: cast_nullable_to_non_nullable
              as int,
      pendingMeetings: null == pendingMeetings
          ? _value.pendingMeetings
          : pendingMeetings // ignore: cast_nullable_to_non_nullable
              as int,
      completedMeetings: null == completedMeetings
          ? _value.completedMeetings
          : completedMeetings // ignore: cast_nullable_to_non_nullable
              as int,
      actionItems: null == actionItems
          ? _value.actionItems
          : actionItems // ignore: cast_nullable_to_non_nullable
              as int,
      averageDuration: null == averageDuration
          ? _value.averageDuration
          : averageDuration // ignore: cast_nullable_to_non_nullable
              as double,
      participantsCount: null == participantsCount
          ? _value.participantsCount
          : participantsCount // ignore: cast_nullable_to_non_nullable
              as int,
      recentActivity: null == recentActivity
          ? _value._recentActivity
          : recentActivity // ignore: cast_nullable_to_non_nullable
              as List<MeetingActivity>,
      quickActions: null == quickActions
          ? _value._quickActions
          : quickActions // ignore: cast_nullable_to_non_nullable
              as List<QuickActionItem>,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardStatsImpl implements _DashboardStats {
  const _$DashboardStatsImpl(
      {this.totalMeetings = 0,
      this.pendingMeetings = 0,
      this.completedMeetings = 0,
      this.actionItems = 0,
      this.averageDuration = 0.0,
      this.participantsCount = 0,
      final List<MeetingActivity> recentActivity = const [],
      final List<QuickActionItem> quickActions = const [],
      this.lastUpdated})
      : _recentActivity = recentActivity,
        _quickActions = quickActions;

  factory _$DashboardStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardStatsImplFromJson(json);

  @override
  @JsonKey()
  final int totalMeetings;
  @override
  @JsonKey()
  final int pendingMeetings;
  @override
  @JsonKey()
  final int completedMeetings;
  @override
  @JsonKey()
  final int actionItems;
  @override
  @JsonKey()
  final double averageDuration;
  @override
  @JsonKey()
  final int participantsCount;
  final List<MeetingActivity> _recentActivity;
  @override
  @JsonKey()
  List<MeetingActivity> get recentActivity {
    if (_recentActivity is EqualUnmodifiableListView) return _recentActivity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentActivity);
  }

  final List<QuickActionItem> _quickActions;
  @override
  @JsonKey()
  List<QuickActionItem> get quickActions {
    if (_quickActions is EqualUnmodifiableListView) return _quickActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_quickActions);
  }

  @override
  final DateTime? lastUpdated;

  @override
  String toString() {
    return 'DashboardStats(totalMeetings: $totalMeetings, pendingMeetings: $pendingMeetings, completedMeetings: $completedMeetings, actionItems: $actionItems, averageDuration: $averageDuration, participantsCount: $participantsCount, recentActivity: $recentActivity, quickActions: $quickActions, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardStatsImpl &&
            (identical(other.totalMeetings, totalMeetings) ||
                other.totalMeetings == totalMeetings) &&
            (identical(other.pendingMeetings, pendingMeetings) ||
                other.pendingMeetings == pendingMeetings) &&
            (identical(other.completedMeetings, completedMeetings) ||
                other.completedMeetings == completedMeetings) &&
            (identical(other.actionItems, actionItems) ||
                other.actionItems == actionItems) &&
            (identical(other.averageDuration, averageDuration) ||
                other.averageDuration == averageDuration) &&
            (identical(other.participantsCount, participantsCount) ||
                other.participantsCount == participantsCount) &&
            const DeepCollectionEquality()
                .equals(other._recentActivity, _recentActivity) &&
            const DeepCollectionEquality()
                .equals(other._quickActions, _quickActions) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalMeetings,
      pendingMeetings,
      completedMeetings,
      actionItems,
      averageDuration,
      participantsCount,
      const DeepCollectionEquality().hash(_recentActivity),
      const DeepCollectionEquality().hash(_quickActions),
      lastUpdated);

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardStatsImplCopyWith<_$DashboardStatsImpl> get copyWith =>
      __$$DashboardStatsImplCopyWithImpl<_$DashboardStatsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardStatsImplToJson(
      this,
    );
  }
}

abstract class _DashboardStats implements DashboardStats {
  const factory _DashboardStats(
      {final int totalMeetings,
      final int pendingMeetings,
      final int completedMeetings,
      final int actionItems,
      final double averageDuration,
      final int participantsCount,
      final List<MeetingActivity> recentActivity,
      final List<QuickActionItem> quickActions,
      final DateTime? lastUpdated}) = _$DashboardStatsImpl;

  factory _DashboardStats.fromJson(Map<String, dynamic> json) =
      _$DashboardStatsImpl.fromJson;

  @override
  int get totalMeetings;
  @override
  int get pendingMeetings;
  @override
  int get completedMeetings;
  @override
  int get actionItems;
  @override
  double get averageDuration;
  @override
  int get participantsCount;
  @override
  List<MeetingActivity> get recentActivity;
  @override
  List<QuickActionItem> get quickActions;
  @override
  DateTime? get lastUpdated;

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardStatsImplCopyWith<_$DashboardStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeetingActivity _$MeetingActivityFromJson(Map<String, dynamic> json) {
  return _MeetingActivity.fromJson(json);
}

/// @nodoc
mixin _$MeetingActivity {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;

  /// Serializes this MeetingActivity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeetingActivity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeetingActivityCopyWith<MeetingActivity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeetingActivityCopyWith<$Res> {
  factory $MeetingActivityCopyWith(
          MeetingActivity value, $Res Function(MeetingActivity) then) =
      _$MeetingActivityCopyWithImpl<$Res, MeetingActivity>;
  @useResult
  $Res call(
      {String id,
      String title,
      String type,
      DateTime timestamp,
      String? description,
      String? status});
}

/// @nodoc
class _$MeetingActivityCopyWithImpl<$Res, $Val extends MeetingActivity>
    implements $MeetingActivityCopyWith<$Res> {
  _$MeetingActivityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeetingActivity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? type = null,
    Object? timestamp = null,
    Object? description = freezed,
    Object? status = freezed,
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
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MeetingActivityImplCopyWith<$Res>
    implements $MeetingActivityCopyWith<$Res> {
  factory _$$MeetingActivityImplCopyWith(_$MeetingActivityImpl value,
          $Res Function(_$MeetingActivityImpl) then) =
      __$$MeetingActivityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String type,
      DateTime timestamp,
      String? description,
      String? status});
}

/// @nodoc
class __$$MeetingActivityImplCopyWithImpl<$Res>
    extends _$MeetingActivityCopyWithImpl<$Res, _$MeetingActivityImpl>
    implements _$$MeetingActivityImplCopyWith<$Res> {
  __$$MeetingActivityImplCopyWithImpl(
      _$MeetingActivityImpl _value, $Res Function(_$MeetingActivityImpl) _then)
      : super(_value, _then);

  /// Create a copy of MeetingActivity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? type = null,
    Object? timestamp = null,
    Object? description = freezed,
    Object? status = freezed,
  }) {
    return _then(_$MeetingActivityImpl(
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
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeetingActivityImpl implements _MeetingActivity {
  const _$MeetingActivityImpl(
      {required this.id,
      required this.title,
      required this.type,
      required this.timestamp,
      this.description,
      this.status});

  factory _$MeetingActivityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeetingActivityImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String type;
  @override
  final DateTime timestamp;
  @override
  final String? description;
  @override
  final String? status;

  @override
  String toString() {
    return 'MeetingActivity(id: $id, title: $title, type: $type, timestamp: $timestamp, description: $description, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeetingActivityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, type, timestamp, description, status);

  /// Create a copy of MeetingActivity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeetingActivityImplCopyWith<_$MeetingActivityImpl> get copyWith =>
      __$$MeetingActivityImplCopyWithImpl<_$MeetingActivityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeetingActivityImplToJson(
      this,
    );
  }
}

abstract class _MeetingActivity implements MeetingActivity {
  const factory _MeetingActivity(
      {required final String id,
      required final String title,
      required final String type,
      required final DateTime timestamp,
      final String? description,
      final String? status}) = _$MeetingActivityImpl;

  factory _MeetingActivity.fromJson(Map<String, dynamic> json) =
      _$MeetingActivityImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get type;
  @override
  DateTime get timestamp;
  @override
  String? get description;
  @override
  String? get status;

  /// Create a copy of MeetingActivity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeetingActivityImplCopyWith<_$MeetingActivityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
