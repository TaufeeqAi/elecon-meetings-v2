// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MeetingDtoImpl _$$MeetingDtoImplFromJson(Map<String, dynamic> json) =>
    _$MeetingDtoImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      scheduledDate: DateTime.parse(json['scheduled_date'] as String),
      durationMinutes: (json['duration_minutes'] as num).toInt(),
      status: json['status'] as String,
      participants: (json['participants'] as List<dynamic>?)
              ?.map((e) => ParticipantDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      recordingPath: json['recording_path'] as String?,
      transcriptPath: json['transcript_path'] as String?,
      summaryText: json['summary_text'] as String?,
      actionItems: (json['action_items'] as List<dynamic>?)
              ?.map((e) => ActionItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      createdBy: json['created_by'] as String,
      type: json['type'] as String,
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$MeetingDtoImplToJson(_$MeetingDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'scheduled_date': instance.scheduledDate.toIso8601String(),
      'duration_minutes': instance.durationMinutes,
      'status': instance.status,
      'participants': instance.participants,
      'recording_path': instance.recordingPath,
      'transcript_path': instance.transcriptPath,
      'summary_text': instance.summaryText,
      'action_items': instance.actionItems,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'created_by': instance.createdBy,
      'type': instance.type,
      'metadata': instance.metadata,
    };

_$ParticipantDtoImpl _$$ParticipantDtoImplFromJson(Map<String, dynamic> json) =>
    _$ParticipantDtoImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatar_url'] as String?,
      role: json['role'] as String,
      status: json['status'] as String,
      joinedAt: json['joined_at'] == null
          ? null
          : DateTime.parse(json['joined_at'] as String),
      leftAt: json['left_at'] == null
          ? null
          : DateTime.parse(json['left_at'] as String),
      speakingTimeMinutes: (json['speaking_time_minutes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ParticipantDtoImplToJson(
        _$ParticipantDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'avatar_url': instance.avatarUrl,
      'role': instance.role,
      'status': instance.status,
      'joined_at': instance.joinedAt?.toIso8601String(),
      'left_at': instance.leftAt?.toIso8601String(),
      'speaking_time_minutes': instance.speakingTimeMinutes,
    };

_$ActionItemDtoImpl _$$ActionItemDtoImplFromJson(Map<String, dynamic> json) =>
    _$ActionItemDtoImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      assigneeId: json['assignee_id'] as String,
      assigneeName: json['assignee_name'] as String,
      dueDate: DateTime.parse(json['due_date'] as String),
      status: json['status'] as String,
      priority: json['priority'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
    );

Map<String, dynamic> _$$ActionItemDtoImplToJson(_$ActionItemDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'assignee_id': instance.assigneeId,
      'assignee_name': instance.assigneeName,
      'due_date': instance.dueDate.toIso8601String(),
      'status': instance.status,
      'priority': instance.priority,
      'created_at': instance.createdAt.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
    };
