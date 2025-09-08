// lib/shared/models/meeting_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'meeting_model.freezed.dart';
part 'meeting_model.g.dart';

@freezed
class MeetingModel with _$MeetingModel {
  const factory MeetingModel({
    required String id,
    required String title,
    String? description,
    required DateTime scheduledAt,
    int? duration, // in minutes
    required MeetingStatus status,
    required String organizerId,
    required List<ParticipantModel> participants,
    String? recordingUrl,
    String? transcriptId,
    String? summaryId,
    List<ActionItemModel>? actionItems,
    Map<String, dynamic>? metadata,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _MeetingModel;

  factory MeetingModel.fromJson(Map<String, dynamic> json) =>
      _$MeetingModelFromJson(json);
}

enum MeetingStatus {
  @JsonValue('scheduled')
  scheduled,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('processing')
  processing,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
}

@freezed
class ParticipantModel with _$ParticipantModel {
  const factory ParticipantModel({
    required String id,
    required String userId,
    required String name,
    required String email,
    String? avatar,
    required ParticipantRole role,
    ParticipantStatus? status,
    DateTime? joinedAt,
    DateTime? leftAt,
  }) = _ParticipantModel;

  factory ParticipantModel.fromJson(Map<String, dynamic> json) =>
      _$ParticipantModelFromJson(json);
}

enum ParticipantRole {
  @JsonValue('host')
  host,
  @JsonValue('moderator')
  moderator,
  @JsonValue('attendee')
  attendee,
}

enum ParticipantStatus {
  @JsonValue('invited')
  invited,
  @JsonValue('accepted')
  accepted,
  @JsonValue('declined')
  declined,
  @JsonValue('attended')
  attended,
}

@freezed
class ActionItemModel with _$ActionItemModel {
  const factory ActionItemModel({
    required String id,
    required String meetingId,
    required String title,
    String? description,
    required String assigneeId,
    String? assigneeName,
    required ActionItemStatus status,
    DateTime? dueDate,
    required DateTime createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) = _ActionItemModel;

  factory ActionItemModel.fromJson(Map<String, dynamic> json) =>
      _$ActionItemModelFromJson(json);
}

enum ActionItemStatus {
  @JsonValue('open')
  open,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
}
