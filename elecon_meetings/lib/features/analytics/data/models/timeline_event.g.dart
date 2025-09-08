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
      type: $enumDecode(_$EventTypeEnumMap, json['type']),
      timestamp: DateTime.parse(json['timestamp'] as String),
      duration: (json['duration'] as num?)?.toDouble(),
      participants: (json['participants'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$TimelineEventImplToJson(_$TimelineEventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'type': _$EventTypeEnumMap[instance.type]!,
      'timestamp': instance.timestamp.toIso8601String(),
      'duration': instance.duration,
      'participants': instance.participants,
      'metadata': instance.metadata,
    };

const _$EventTypeEnumMap = {
  EventType.meeting: 'meeting',
  EventType.participant: 'participant',
  EventType.actionItem: 'actionItem',
  EventType.system: 'system',
  EventType.custom: 'custom',
};

_$InsightEntityImpl _$$InsightEntityImplFromJson(Map<String, dynamic> json) =>
    _$InsightEntityImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: $enumDecode(_$InsightTypeEnumMap, json['type']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      confidence: (json['confidence'] as num?)?.toDouble(),
      recommendations: (json['recommendations'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      data: json['data'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$InsightEntityImplToJson(_$InsightEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'type': _$InsightTypeEnumMap[instance.type]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'confidence': instance.confidence,
      'recommendations': instance.recommendations,
      'data': instance.data,
    };

const _$InsightTypeEnumMap = {
  InsightType.positive: 'positive',
  InsightType.warning: 'warning',
  InsightType.critical: 'critical',
  InsightType.neutral: 'neutral',
  InsightType.recommendation: 'recommendation',
  InsightType.trend: 'trend',
};
