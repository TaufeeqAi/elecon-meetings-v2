//lib/features/meetings/domain/usecases/get_meetings.dart

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' show ProgressCallback;
import '../entities/meeting_entity.dart';
import '../repositories/meetings_repository.dart';
import '../value_objects/meeting_filters.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';

class GetMeetingsUseCase
    implements UseCase<List<MeetingEntity>, GetMeetingsParams> {
  final MeetingsRepository _repository;

  const GetMeetingsUseCase(this._repository);

  @override
  Future<Either<Failure, List<MeetingEntity>>> call(GetMeetingsParams params) async {
    try {
      final result = await _repository.getMeetings(
        filters: params.filters,
        page: params.page,
        limit: params.limit,
      );
      
      return result.fold(
        onSuccess: (data) => Right(data),
        onFailure: (error) => Left(ServerFailure(message: error.toString())),
      );
    } catch (e) {
      return Left(ServerFailure(message: 'Failed to fetch meetings: $e'));
    }
  }
}

class GetMeetingsParams {
  final MeetingFilters? filters;
  final int page;
  final int limit;

  const GetMeetingsParams({
    this.filters,
    this.page = 1,
    this.limit = 20,
  });
}

class CreateMeetingUseCase
    implements UseCase<MeetingEntity, CreateMeetingParams> {
  final MeetingsRepository _repository;

  const CreateMeetingUseCase(this._repository);

  @override
  Future<Either<Failure, MeetingEntity>> call(CreateMeetingParams params) async {
    try {
      // Validate meeting data
      final validation = _validateMeetingData(params.request);
      if (validation != null) {
        return Left(ValidationFailure(message: validation));
      }

      final result = await _repository.createMeeting(params.request);
      
      return result.fold(
        onSuccess: (data) => Right(data),
        onFailure: (error) => Left(ServerFailure(message: error.toString())),
      );
    } catch (e) {
      return Left(ServerFailure(message: 'Failed to create meeting: $e'));
    }
  }

  String? _validateMeetingData(CreateMeetingRequest request) {
    if (request.title.trim().isEmpty) {
      return 'Meeting title is required';
    }

    if (request.scheduledDate.isBefore(DateTime.now())) {
      return 'Meeting cannot be scheduled in the past';
    }

    if (request.duration.inMinutes < 5) {
      return 'Meeting duration must be at least 5 minutes';
    }

    if (request.participantEmails.isEmpty) {
      return 'At least one participant is required';
    }

    return null;
  }
}

class CreateMeetingParams {
  final CreateMeetingRequest request;

  const CreateMeetingParams({required this.request});
}

class UploadRecordingUseCase
    implements UseCase<UploadResult, UploadRecordingParams> {
  final MeetingsRepository _repository;

  const UploadRecordingUseCase(this._repository);

  @override
  Future<Either<Failure, UploadResult>> call(UploadRecordingParams params) async {
    try {
      // Validate file
      final validation = await _validateRecordingFile(params.filePath);
      if (validation != null) {
        return Left(ValidationFailure(message: validation));
      }

      final result = await _repository.uploadRecording(
        params.meetingId,
        params.filePath,
        onProgress: params.onProgress,
      );
      
      return result.fold(
        onSuccess: (data) => Right(data),
        onFailure: (error) => Left(ServerFailure(message: error.toString())),
      );
    } catch (e) {
      return Left(ServerFailure(message: 'Failed to upload recording: $e'));
    }
  }

  Future<String?> _validateRecordingFile(String filePath) async {
    // Validate file exists, size, format, etc.
    // Implementation would check actual file
    return null;
  }
}

class UploadRecordingParams {
  final String meetingId;
  final String filePath;
  final ProgressCallback? onProgress;

  const UploadRecordingParams({
    required this.meetingId,
    required this.filePath,
    this.onProgress,
  });
}
