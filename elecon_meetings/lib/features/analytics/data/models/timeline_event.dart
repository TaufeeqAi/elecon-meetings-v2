// models/timeline_event.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'timeline_event.freezed.dart';
part 'timeline_event.g.dart';

enum EventType { 
  meeting, 
  participant, 
  actionItem, 
  system, 
  custom 
}

@freezed
class TimelineEvent with _$TimelineEvent {
  const factory TimelineEvent({
    required String id,
    required String title,
    required String description,
    required EventType type,
    required DateTime timestamp,
    double? duration,
    List<String>? participants,
    @Default({}) Map<String, dynamic> metadata,
  }) = _TimelineEvent;

  factory TimelineEvent.fromJson(Map<String, dynamic> json) =>
      _$TimelineEventFromJson(json);
}

enum InsightType {
  positive,
  warning,
  critical,
  neutral,
  recommendation,
  trend,
}

@freezed
class InsightEntity with _$InsightEntity {
  const factory InsightEntity({
    required String id,
    required String title,
    required String description,
    required InsightType type,
    required DateTime createdAt,
    double? confidence,
    List<String>? recommendations,
    @Default({}) Map<String, dynamic> data,
  }) = _InsightEntity;

  factory InsightEntity.fromJson(Map<String, dynamic> json) =>
      _$InsightEntityFromJson(json);
}
