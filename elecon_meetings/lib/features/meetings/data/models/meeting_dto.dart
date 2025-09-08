// lib/features/meetings/data/models/meeting_dto.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/meeting_entity.dart';

part 'meeting_dto.freezed.dart';
part 'meeting_dto.g.dart';

// ignore: invalid_annotation_target
@freezed
class MeetingDto with _$MeetingDto {
  const factory MeetingDto({
    required String id,
    required String title,
    required String description,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'scheduled_date') required DateTime scheduledDate,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'duration_minutes') required int durationMinutes,
    required String status,
    @Default([]) List<ParticipantDto> participants,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'recording_path') String? recordingPath,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'transcript_path') String? transcriptPath,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'summary_text') String? summaryText,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'action_items') @Default([]) List<ActionItemDto> actionItems,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'created_at') required DateTime createdAt,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'created_by') required String createdBy,
    required String type,
    @Default({}) Map<String, dynamic> metadata,
  }) = _MeetingDto;

  factory MeetingDto.fromJson(Map<String, dynamic> json) =>
      _$MeetingDtoFromJson(json);
}

// ignore: invalid_annotation_target
@freezed
class ParticipantDto with _$ParticipantDto {
  const factory ParticipantDto({
    required String id,
    required String name,
    required String email,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    required String role,
    required String status,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'joined_at') DateTime? joinedAt,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'left_at') DateTime? leftAt,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'speaking_time_minutes') int? speakingTimeMinutes,
  }) = _ParticipantDto;

  factory ParticipantDto.fromJson(Map<String, dynamic> json) =>
      _$ParticipantDtoFromJson(json);
}

// ignore: invalid_annotation_target
@freezed
class ActionItemDto with _$ActionItemDto {
  const factory ActionItemDto({
    required String id,
    required String title,
    required String description,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'assignee_id') required String assigneeId,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'assignee_name') required String assigneeName,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'due_date') required DateTime dueDate,
    required String status,
    required String priority,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'created_at') required DateTime createdAt,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'completed_at') DateTime? completedAt,
  }) = _ActionItemDto;

  factory ActionItemDto.fromJson(Map<String, dynamic> json) =>
      _$ActionItemDtoFromJson(json);
}

extension MeetingDtoX on MeetingDto {
  MeetingEntity toEntity() {
    return MeetingEntity(
      id: id,
      title: title,
      description: description,
      scheduledDate: scheduledDate,
      duration: Duration(minutes: durationMinutes),
      status: _parseStatus(status),
      participants: participants.map((p) => p.toEntity()).toList(),
      recordingPath: recordingPath,
      transcriptPath: transcriptPath,
      summaryText: summaryText,
      actionItems: actionItems.map((a) => a.toEntity()).toList(),
      createdAt: createdAt,
      updatedAt: updatedAt,
      createdBy: createdBy,
      type: _parseType(type),
      metadata: metadata,
    );
  }

  MeetingStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'scheduled':
        return MeetingStatus.scheduled;
      case 'ongoing':
        return MeetingStatus.ongoing;
      case 'processing':
        return MeetingStatus.processing;
      case 'completed':
        return MeetingStatus.completed;
      case 'cancelled':
        return MeetingStatus.cancelled;
      case 'error':
        return MeetingStatus.error;
      default:
        return MeetingStatus.scheduled;
    }
  }

  MeetingType _parseType(String type) {
    switch (type.toLowerCase()) {
      case 'regular':
        return MeetingType.regular;
      case 'standup':
        return MeetingType.standup;
      case 'interview':
        return MeetingType.interview;
      case 'presentation':
        return MeetingType.presentation;
      case 'training':
        return MeetingType.training;
      default:
        return MeetingType.other;
    }
  }
}

extension ParticipantDtoX on ParticipantDto {
  ParticipantEntity toEntity() {
    return ParticipantEntity(
      id: id,
      name: name,
      email: email,
      avatarUrl: avatarUrl,
      role: _parseRole(role),
      status: _parseStatus(status),
      joinedAt: joinedAt,
      leftAt: leftAt,
      speakingTime: speakingTimeMinutes != null
          ? Duration(minutes: speakingTimeMinutes!)
          : null,
    );
  }

  ParticipantRole _parseRole(String role) {
    switch (role.toLowerCase()) {
      case 'organizer':
        return ParticipantRole.organizer;
      case 'presenter':
        return ParticipantRole.presenter;
      case 'observer':
        return ParticipantRole.observer;
      default:
        return ParticipantRole.attendee;
    }
  }

  ParticipantStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'joined':
        return ParticipantStatus.joined;
      case 'left':
        return ParticipantStatus.left;
      case 'declined':
        return ParticipantStatus.declined;
      default:
        return ParticipantStatus.invited;
    }
  }
}

extension ActionItemDtoX on ActionItemDto {
  ActionItemEntity toEntity() {
    return ActionItemEntity(
      id: id,
      title: title,
      description: description,
      assigneeId: assigneeId,
      assigneeName: assigneeName,
      dueDate: dueDate,
      status: _parseStatus(status),
      priority: _parsePriority(priority),
      createdAt: createdAt,
      completedAt: completedAt,
    );
  }

  ActionItemStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'in_progress':
        return ActionItemStatus.inProgress;
      case 'completed':
        return ActionItemStatus.completed;
      case 'cancelled':
        return ActionItemStatus.cancelled;
      default:
        return ActionItemStatus.pending;
    }
  }

  ActionItemPriority _parsePriority(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return ActionItemPriority.high;
      case 'critical':
        return ActionItemPriority.critical;
      case 'low':
        return ActionItemPriority.low;
      default:
        return ActionItemPriority.medium;
    }
  }
}
