// lib/features/meetings/domain/repositories/meetings_repository.dart

import '../entities/meeting_entity.dart';
import '../value_objects/meeting_filters.dart';
import '../../../../core/utils/result.dart';
import 'package:dio/dio.dart' show ProgressCallback;

// Request classes
class CreateMeetingRequest {
  final String title;
  final String description;
  final DateTime scheduledDate;
  final Duration duration;
  final List<String> participantEmails;
  final MeetingType type;
  final Map<String, dynamic> metadata;

  const CreateMeetingRequest({
    required this.title,
    required this.description,
    required this.scheduledDate,
    required this.duration,
    required this.participantEmails,
    required this.type,
    this.metadata = const {},
  });
}

class UpdateMeetingRequest {
  final String? title;
  final String? description;
  final DateTime? scheduledDate;
  final Duration? duration;
  final List<String>? participantEmails;
  final MeetingStatus? status;
  final Map<String, dynamic>? metadata;

  const UpdateMeetingRequest({
    this.title,
    this.description,
    this.scheduledDate,
    this.duration,
    this.participantEmails,
    this.status,
    this.metadata,
  });
}

// Upload result class
class UploadResult {
  final String uploadId;
  final String fileUrl;
  final int fileSize;
  final Duration duration;

  const UploadResult({
    required this.uploadId,
    required this.fileUrl,
    required this.fileSize,
    required this.duration,
  });
}

abstract class MeetingsRepository {
  Future<Result<List<MeetingEntity>>> getMeetings({
    MeetingFilters? filters,
    int page = 1,
    int limit = 20,
  });

  Future<Result<MeetingEntity>> getMeetingById(String id);
  Future<Result<MeetingEntity>> createMeeting(CreateMeetingRequest request);
  Future<Result<MeetingEntity>> updateMeeting(
    String id,
    UpdateMeetingRequest request,
  );
  Future<Result<void>> deleteMeeting(String id);
  Future<Result<UploadResult>> uploadRecording(
    String meetingId,
    String filePath, {
    ProgressCallback? onProgress,
  });
  Future<Result<String>> generateTranscript(String meetingId);
  Future<Result<String>> generateSummary(String meetingId);
  Stream<MeetingEntity> watchMeeting(String meetingId);
  Stream<List<MeetingEntity>> watchMeetings({MeetingFilters? filters});
  Future<Result<void>> cancelMeeting(String id, String reason);
  Future<Result<List<ActionItemEntity>>> getActionItems(String meetingId);
  Future<Result<void>> updateActionItem(
    String actionItemId,
    ActionItemEntity actionItem,
  );
}