// lib/features/dashboard/domain/entities/dashboard_data.dart

import 'package:equatable/equatable.dart';

class DashboardData extends Equatable {
  final int totalMeetings;
  final int pendingMeetings;
  final int completedMeetings;
  final int actionItems;
  final double averageDuration;
  final int participantsCount;
  final List<ActivityEntity> recentActivity;
  final List<QuickAction> quickActions;
  final DateTime? lastUpdated;

  const DashboardData({
    this.totalMeetings = 0,
    this.pendingMeetings = 0,
    this.completedMeetings = 0,
    this.actionItems = 0,
    this.averageDuration = 0.0,
    this.participantsCount = 0,
    this.recentActivity = const [],
    this.quickActions = const [],
    this.lastUpdated,
  });

  @override
  List<Object?> get props => [
        totalMeetings,
        pendingMeetings,
        completedMeetings,
        actionItems,
        averageDuration,
        participantsCount,
        recentActivity,
        quickActions,
        lastUpdated,
      ];

  DashboardData copyWith({
    int? totalMeetings,
    int? pendingMeetings,
    int? completedMeetings,
    int? actionItems,
    double? averageDuration,
    int? participantsCount,
    List<ActivityEntity>? recentActivity,
    List<QuickAction>? quickActions,
    DateTime? lastUpdated,
  }) {
    return DashboardData(
      totalMeetings: totalMeetings ?? this.totalMeetings,
      pendingMeetings: pendingMeetings ?? this.pendingMeetings,
      completedMeetings: completedMeetings ?? this.completedMeetings,
      actionItems: actionItems ?? this.actionItems,
      averageDuration: averageDuration ?? this.averageDuration,
      participantsCount: participantsCount ?? this.participantsCount,
      recentActivity: recentActivity ?? this.recentActivity,
      quickActions: quickActions ?? this.quickActions,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

class ActivityEntity extends Equatable {
  final String id;
  final String title;
  final String type;
  final DateTime timestamp;
  final String? description;
  final String? status;

  const ActivityEntity({
    required this.id,
    required this.title,
    required this.type,
    required this.timestamp,
    this.description,
    this.status,
  });

  @override
  List<Object?> get props => [id, title, type, timestamp, description, status];
}

class QuickAction extends Equatable {
  final String id;
  final String title;
  final String icon;
  final String route;
  final bool isEnabled;
  final String? description;
  final int? badgeCount;

  const QuickAction({
    required this.id,
    required this.title,
    required this.icon,
    required this.route,
    this.isEnabled = true,
    this.description,
    this.badgeCount,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        icon,
        route,
        isEnabled,
        description,
        badgeCount,
      ];
}
