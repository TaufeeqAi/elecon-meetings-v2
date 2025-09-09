// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeline_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TimelineEventImpl _$$TimelineEventImplFromJson(Map<String, dynamic> json) =>
    _$TimelineEventImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      type: $enumDecode(_$EventTypeEnumMap, json['type']),
      participantId: json['participantId'] as String?,
      duration: (json['duration'] as num?)?.toDouble(),
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$TimelineEventImplToJson(_$TimelineEventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'timestamp': instance.timestamp.toIso8601String(),
      'type': _$EventTypeEnumMap[instance.type]!,
      'participantId': instance.participantId,
      'duration': instance.duration,
      'metadata': instance.metadata,
    };

const _$EventTypeEnumMap = {
  EventType.meetingStarted: 'meetingStarted',
  EventType.meetingEnded: 'meetingEnded',
  EventType.participantJoined: 'participantJoined',
  EventType.participantLeft: 'participantLeft',
  EventType.actionItemCreated: 'actionItemCreated',
  EventType.decisionMade: 'decisionMade',
  EventType.topicChanged: 'topicChanged',
};
