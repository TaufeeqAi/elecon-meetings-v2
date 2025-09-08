// lib/features/meetings/domain/entities/meeting_entity.dart

import 'package:equatable/equatable.dart';

class MeetingEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime scheduledDate;
  final Duration duration;
  final MeetingStatus status;
  final List<ParticipantEntity> participants;
  final String? recordingPath;
  final String? transcriptPath;
  final String? summaryText;
  final List<ActionItemEntity> actionItems;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String createdBy;
  final MeetingType type;
  final Map<String, dynamic> metadata;

  const MeetingEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.scheduledDate,
    required this.duration,
    required this.status,
    required this.participants,
    this.recordingPath,
    this.transcriptPath,
    this.summaryText,
    this.actionItems = const [],
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.type,
    this.metadata = const {},
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        scheduledDate,
        duration,
        status,
        participants,
        recordingPath,
        transcriptPath,
        summaryText,
        actionItems,
        createdAt,
        updatedAt,
        createdBy,
        type,
        metadata,
      ];

  MeetingEntity copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? scheduledDate,
    Duration? duration,
    MeetingStatus? status,
    List<ParticipantEntity>? participants,
    String? recordingPath,
    String? transcriptPath,
    String? summaryText,
    List<ActionItemEntity>? actionItems,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? createdBy,
    MeetingType? type,
    Map<String, dynamic>? metadata,
  }) {
    return MeetingEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      duration: duration ?? this.duration,
      status: status ?? this.status,
      participants: participants ?? this.participants,
      recordingPath: recordingPath ?? this.recordingPath,
      transcriptPath: transcriptPath ?? this.transcriptPath,
      summaryText: summaryText ?? this.summaryText,
      actionItems: actionItems ?? this.actionItems,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      type: type ?? this.type,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get hasRecording => recordingPath != null && recordingPath!.isNotEmpty;
  bool get hasTranscript =>
      transcriptPath != null && transcriptPath!.isNotEmpty;
  bool get hasSummary => summaryText != null && summaryText!.isNotEmpty;
  bool get isProcessing => status == MeetingStatus.processing;
  bool get isCompleted => status == MeetingStatus.completed;
  Duration get actualDuration => DateTime.now().difference(scheduledDate);
}

enum MeetingStatus {
  scheduled,
  ongoing,
  processing,
  completed,
  cancelled,
  error,
}

enum MeetingType {
  regular,
  standup,
  interview,
  presentation,
  training,
  other,
}

class ParticipantEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final ParticipantRole role;
  final ParticipantStatus status;
  final DateTime? joinedAt;
  final DateTime? leftAt;
  final Duration? speakingTime;

  const ParticipantEntity({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.role,
    required this.status,
    this.joinedAt,
    this.leftAt,
    this.speakingTime,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        avatarUrl,
        role,
        status,
        joinedAt,
        leftAt,
        speakingTime,
      ];

  bool get isActive => status == ParticipantStatus.joined;
  bool get hasLeft => leftAt != null;
}

enum ParticipantRole {
  organizer,
  presenter,
  attendee,
  observer,
}

enum ParticipantStatus {
  invited,
  joined,
  left,
  declined,
}

class ActionItemEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String assigneeId;
  final String assigneeName;
  final DateTime dueDate;
  final ActionItemStatus status;
  final ActionItemPriority priority;
  final DateTime createdAt;
  final DateTime? completedAt;

  const ActionItemEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.assigneeId,
    required this.assigneeName,
    required this.dueDate,
    required this.status,
    required this.priority,
    required this.createdAt,
    this.completedAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        assigneeId,
        assigneeName,
        dueDate,
        status,
        priority,
        createdAt,
        completedAt,
      ];

  bool get isCompleted => status == ActionItemStatus.completed;
  bool get isOverdue => dueDate.isBefore(DateTime.now()) && !isCompleted;
}

enum ActionItemStatus {
  pending,
  inProgress,
  completed,
  cancelled,
}

enum ActionItemPriority {
  low,
  medium,
  high,
  critical,
}
