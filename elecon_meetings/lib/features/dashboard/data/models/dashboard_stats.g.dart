// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardStatsImpl _$$DashboardStatsImplFromJson(Map<String, dynamic> json) =>
    _$DashboardStatsImpl(
      totalMeetings: (json['totalMeetings'] as num?)?.toInt() ?? 0,
      pendingMeetings: (json['pendingMeetings'] as num?)?.toInt() ?? 0,
      completedMeetings: (json['completedMeetings'] as num?)?.toInt() ?? 0,
      actionItems: (json['actionItems'] as num?)?.toInt() ?? 0,
      averageDuration: (json['averageDuration'] as num?)?.toDouble() ?? 0.0,
      participantsCount: (json['participantsCount'] as num?)?.toInt() ?? 0,
      recentActivity: (json['recentActivity'] as List<dynamic>?)
              ?.map((e) => MeetingActivity.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      quickActions: (json['quickActions'] as List<dynamic>?)
              ?.map((e) => QuickActionItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$DashboardStatsImplToJson(
        _$DashboardStatsImpl instance) =>
    <String, dynamic>{
      'totalMeetings': instance.totalMeetings,
      'pendingMeetings': instance.pendingMeetings,
      'completedMeetings': instance.completedMeetings,
      'actionItems': instance.actionItems,
      'averageDuration': instance.averageDuration,
      'participantsCount': instance.participantsCount,
      'recentActivity': instance.recentActivity,
      'quickActions': instance.quickActions,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };

_$MeetingActivityImpl _$$MeetingActivityImplFromJson(
        Map<String, dynamic> json) =>
    _$MeetingActivityImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      type: json['type'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      description: json['description'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$MeetingActivityImplToJson(
        _$MeetingActivityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'timestamp': instance.timestamp.toIso8601String(),
      'description': instance.description,
      'status': instance.status,
    };
