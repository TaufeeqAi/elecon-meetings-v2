// models/timeline_event.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'timeline_event.freezed.dart';
part 'timeline_event.g.dart';

@freezed
class TimelineEvent with _$TimelineEvent {
  const factory TimelineEvent({
    required String id,
    required String title,
    required String description,
    required DateTime timestamp,
    required EventType type,
    String? participantId,
    double? duration,
    @Default({}) Map<String, dynamic> metadata,
  }) = _TimelineEvent;

  factory TimelineEvent.fromJson(Map<String, dynamic> json) =>
      _$TimelineEventFromJson(json);
}

enum EventType {
  meetingStarted,
  meetingEnded,
  participantJoined,
  participantLeft,
  actionItemCreated,
  decisionMade,
  topicChanged,
}