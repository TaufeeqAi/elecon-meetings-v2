// lib/features/dashboard/data/models/dashboard_stats.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'quick_actions.dart';

part 'dashboard_stats.freezed.dart';
part 'dashboard_stats.g.dart';

@freezed
class DashboardStats with _$DashboardStats {
  const factory DashboardStats({
    @Default(0) int totalMeetings,
    @Default(0) int pendingMeetings,
    @Default(0) int completedMeetings,
    @Default(0) int actionItems,
    @Default(0.0) double averageDuration,
    @Default(0) int participantsCount,
    @Default([]) List<MeetingActivity> recentActivity,
    @Default([]) List<QuickActionItem> quickActions,
    DateTime? lastUpdated,
  }) = _DashboardStats;

  factory DashboardStats.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatsFromJson(json);
}

@freezed
class MeetingActivity with _$MeetingActivity {
  const factory MeetingActivity({
    required String id,
    required String title,
    required String type,
    required DateTime timestamp,
    String? description,
    String? status,
  }) = _MeetingActivity;

  factory MeetingActivity.fromJson(Map<String, dynamic> json) =>
      _$MeetingActivityFromJson(json);
}
