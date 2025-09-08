// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_flow_step.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MeetingFlowStepImpl _$$MeetingFlowStepImplFromJson(
        Map<String, dynamic> json) =>
    _$MeetingFlowStepImpl(
      name: json['name'] as String,
      duration: (json['duration'] as num).toInt(),
      order: (json['order'] as num).toInt(),
      description: json['description'] as String?,
      participants: (json['participants'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$MeetingFlowStepImplToJson(
        _$MeetingFlowStepImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'duration': instance.duration,
      'order': instance.order,
      'description': instance.description,
      'participants': instance.participants,
      'metadata': instance.metadata,
    };
