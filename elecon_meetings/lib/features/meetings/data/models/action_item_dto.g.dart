// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActionItemDTOImpl _$$ActionItemDTOImplFromJson(Map<String, dynamic> json) =>
    _$ActionItemDTOImpl(
      id: json['id'] as String,
      meetingId: json['meetingId'] as String,
      description: json['description'] as String,
      assigneeId: json['assigneeId'] as String?,
      assigneeName: json['assigneeName'] as String?,
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      status: json['status'] as String? ?? 'pending',
      priority: json['priority'] as String?,
      category: json['category'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ActionItemDTOImplToJson(_$ActionItemDTOImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'meetingId': instance.meetingId,
      'description': instance.description,
      'assigneeId': instance.assigneeId,
      'assigneeName': instance.assigneeName,
      'dueDate': instance.dueDate?.toIso8601String(),
      'status': instance.status,
      'priority': instance.priority,
      'category': instance.category,
      'tags': instance.tags,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
