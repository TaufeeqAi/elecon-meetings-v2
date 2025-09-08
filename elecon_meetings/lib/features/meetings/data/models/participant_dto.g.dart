// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ParticipantDTOImpl _$$ParticipantDTOImplFromJson(Map<String, dynamic> json) =>
    _$ParticipantDTOImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatar: json['avatar'] as String?,
      role: json['role'] as String?,
      isOrganizer: json['isOrganizer'] as bool? ?? false,
      isAttendee: json['isAttendee'] as bool? ?? false,
      hasJoined: json['hasJoined'] as bool? ?? false,
      joinedAt: json['joinedAt'] == null
          ? null
          : DateTime.parse(json['joinedAt'] as String),
      leftAt: json['leftAt'] == null
          ? null
          : DateTime.parse(json['leftAt'] as String),
      duration: (json['duration'] as num?)?.toInt() ?? 0,
      meetingId: json['meetingId'] as String?,
    );

Map<String, dynamic> _$$ParticipantDTOImplToJson(
        _$ParticipantDTOImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'avatar': instance.avatar,
      'role': instance.role,
      'isOrganizer': instance.isOrganizer,
      'isAttendee': instance.isAttendee,
      'hasJoined': instance.hasJoined,
      'joinedAt': instance.joinedAt?.toIso8601String(),
      'leftAt': instance.leftAt?.toIso8601String(),
      'duration': instance.duration,
      'meetingId': instance.meetingId,
    };
