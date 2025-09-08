// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MeetingModelImpl _$$MeetingModelImplFromJson(Map<String, dynamic> json) =>
    _$MeetingModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      scheduledAt: DateTime.parse(json['scheduledAt'] as String),
      duration: (json['duration'] as num?)?.toInt(),
      status: $enumDecode(_$MeetingStatusEnumMap, json['status']),
      organizerId: json['organizerId'] as String,
      participants: (json['participants'] as List<dynamic>)
          .map((e) => ParticipantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      recordingUrl: json['recordingUrl'] as String?,
      transcriptId: json['transcriptId'] as String?,
      summaryId: json['summaryId'] as String?,
      actionItems: (json['actionItems'] as List<dynamic>?)
          ?.map((e) => ActionItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$MeetingModelImplToJson(_$MeetingModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'scheduledAt': instance.scheduledAt.toIso8601String(),
      'duration': instance.duration,
      'status': _$MeetingStatusEnumMap[instance.status]!,
      'organizerId': instance.organizerId,
      'participants': instance.participants,
      'recordingUrl': instance.recordingUrl,
      'transcriptId': instance.transcriptId,
      'summaryId': instance.summaryId,
      'actionItems': instance.actionItems,
      'metadata': instance.metadata,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$MeetingStatusEnumMap = {
  MeetingStatus.scheduled: 'scheduled',
  MeetingStatus.inProgress: 'in_progress',
  MeetingStatus.processing: 'processing',
  MeetingStatus.completed: 'completed',
  MeetingStatus.cancelled: 'cancelled',
};

_$ParticipantModelImpl _$$ParticipantModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ParticipantModelImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatar: json['avatar'] as String?,
      role: $enumDecode(_$ParticipantRoleEnumMap, json['role']),
      status: $enumDecodeNullable(_$ParticipantStatusEnumMap, json['status']),
      joinedAt: json['joinedAt'] == null
          ? null
          : DateTime.parse(json['joinedAt'] as String),
      leftAt: json['leftAt'] == null
          ? null
          : DateTime.parse(json['leftAt'] as String),
    );

Map<String, dynamic> _$$ParticipantModelImplToJson(
        _$ParticipantModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'email': instance.email,
      'avatar': instance.avatar,
      'role': _$ParticipantRoleEnumMap[instance.role]!,
      'status': _$ParticipantStatusEnumMap[instance.status],
      'joinedAt': instance.joinedAt?.toIso8601String(),
      'leftAt': instance.leftAt?.toIso8601String(),
    };

const _$ParticipantRoleEnumMap = {
  ParticipantRole.host: 'host',
  ParticipantRole.moderator: 'moderator',
  ParticipantRole.attendee: 'attendee',
};

const _$ParticipantStatusEnumMap = {
  ParticipantStatus.invited: 'invited',
  ParticipantStatus.accepted: 'accepted',
  ParticipantStatus.declined: 'declined',
  ParticipantStatus.attended: 'attended',
};

_$ActionItemModelImpl _$$ActionItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ActionItemModelImpl(
      id: json['id'] as String,
      meetingId: json['meetingId'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      assigneeId: json['assigneeId'] as String,
      assigneeName: json['assigneeName'] as String?,
      status: $enumDecode(_$ActionItemStatusEnumMap, json['status']),
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$ActionItemModelImplToJson(
        _$ActionItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'meetingId': instance.meetingId,
      'title': instance.title,
      'description': instance.description,
      'assigneeId': instance.assigneeId,
      'assigneeName': instance.assigneeName,
      'status': _$ActionItemStatusEnumMap[instance.status]!,
      'dueDate': instance.dueDate?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'metadata': instance.metadata,
    };

const _$ActionItemStatusEnumMap = {
  ActionItemStatus.open: 'open',
  ActionItemStatus.inProgress: 'in_progress',
  ActionItemStatus.completed: 'completed',
  ActionItemStatus.cancelled: 'cancelled',
};
