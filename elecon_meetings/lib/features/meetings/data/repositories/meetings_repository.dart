// lib/features/meetings/data/repositories/meetings_repository_impl.dart

import 'dart:async';
import 'package:dio/dio.dart' show ProgressCallback;
import '../../domain/entities/meeting_entity.dart';
import '../../domain/repositories/meetings_repository.dart';
import '../../domain/value_objects/meeting_filters.dart';
import '../datasources/meetings_remote_datasource.dart';
import '../datasources/meetings_local_datasource.dart';
import '../models/meeting_dto.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/error/exceptions.dart';

class MeetingsRepositoryImpl implements MeetingsRepository {
  final MeetingsRemoteDataSource _remoteDataSource;
  final MeetingsLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;

  const MeetingsRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkInfo,
  );

  @override
  Future<Result<List<MeetingEntity>>> getMeetings({
    MeetingFilters? filters,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      if (await _networkInfo.isConnected) {
        final meetings = await _remoteDataSource.getMeetings(
          filters: filters,
          page: page,
          limit: limit,
        );

        // Cache the meetings locally
        await _localDataSource.cacheMeetings(meetings);

        return Result.success(meetings.map((dto) => dto.toEntity()).toList());
      } else {
        // Return cached meetings when offline
        final cachedMeetings = await _localDataSource.getCachedMeetings(
          filters: filters,
          page: page,
          limit: limit,
        );
        return Result.success(
            cachedMeetings.map((dto) => dto.toEntity()).toList());
      }
    } on NetworkException catch (e) {
      return Result.failure(e);
    } on CacheException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(ServerException(message: 'Failed to fetch meetings: $e'));
    }
  }

  @override
  Future<Result<MeetingEntity>> getMeetingById(String id) async {
    try {
      if (await _networkInfo.isConnected) {
        final meeting = await _remoteDataSource.getMeetingById(id);
        await _localDataSource.cacheMeeting(meeting);
        return Result.success(meeting.toEntity());
      } else {
        final cachedMeeting = await _localDataSource.getCachedMeeting(id);
        return Result.success(cachedMeeting.toEntity());
      }
    } on NetworkException catch (e) {
      return Result.failure(e);
    } on CacheException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(ServerException(message: 'Failed to fetch meeting: $e'));
    }
  }

  @override
  Future<Result<MeetingEntity>> createMeeting(
      CreateMeetingRequest request) async {
    try {
      final meeting = await _remoteDataSource.createMeeting(request);
      await _localDataSource.cacheMeeting(meeting);
      return Result.success(meeting.toEntity());
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(ServerException(message: 'Failed to create meeting: $e'));
    }
  }

  @override
  Future<Result<MeetingEntity>> updateMeeting(
    String id,
    UpdateMeetingRequest request,
  ) async {
    try {
      final meeting = await _remoteDataSource.updateMeeting(id, request);
      await _localDataSource.cacheMeeting(meeting);
      return Result.success(meeting.toEntity());
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(ServerException(message: 'Failed to update meeting: $e'));
    }
  }

  @override
  Future<Result<void>> deleteMeeting(String id) async {
    try {
      await _remoteDataSource.deleteMeeting(id);
      await _localDataSource.removeCachedMeeting(id);
      return Result.success(null);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(ServerException(message: 'Failed to delete meeting: $e'));
    }
  }

  @override
  Future<Result<UploadResult>> uploadRecording(
    String meetingId,
    String filePath, {
    ProgressCallback? onProgress,
  }) async {
    try {
      final result = await _remoteDataSource.uploadRecording(
        meetingId,
        filePath,
        onProgress: onProgress,
      );
      return Result.success(result);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(ServerException(message: 'Failed to upload recording: $e'));
    }
  }

  @override
  Future<Result<String>> generateTranscript(String meetingId) async {
    try {
      final transcript = await _remoteDataSource.generateTranscript(meetingId);
      return Result.success(transcript);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(
          ServerException(message: 'Failed to generate transcript: $e'));
    }
  }

  @override
  Future<Result<String>> generateSummary(String meetingId) async {
    try {
      final summary = await _remoteDataSource.generateSummary(meetingId);
      return Result.success(summary);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(ServerException(message: 'Failed to generate summary: $e'));
    }
  }

  @override
  Stream<MeetingEntity> watchMeeting(String meetingId) {
    return _remoteDataSource
        .watchMeeting(meetingId)
        .map((dto) => dto.toEntity())
        .handleError((error) {
      // Handle stream errors gracefully
      throw ServerException(message: 'Failed to watch meeting: $error');
    });
  }

  @override
  Stream<List<MeetingEntity>> watchMeetings({MeetingFilters? filters}) {
    return _remoteDataSource
        .watchMeetings(filters: filters)
        .map((dtos) => dtos.map((dto) => dto.toEntity()).toList())
        .handleError((error) {
      throw ServerException(message: 'Failed to watch meetings: $error');
    });
  }

  @override
  Future<Result<void>> cancelMeeting(String id, String reason) async {
    try {
      await _remoteDataSource.cancelMeeting(id, reason);
      // Update local cache
      final cachedMeeting = await _localDataSource.getCachedMeeting(id);
      final updatedMeeting = cachedMeeting.copyWith(
        status: 'cancelled',
        metadata: {...cachedMeeting.metadata, 'cancellation_reason': reason},
      );
      await _localDataSource.cacheMeeting(updatedMeeting);
      return Result.success(null);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(ServerException(message: 'Failed to cancel meeting: $e'));
    }
  }

  @override
  Future<Result<List<ActionItemEntity>>> getActionItems(
      String meetingId) async {
    try {
      final actionItems = await _remoteDataSource.getActionItems(meetingId);
      return Result.success(actionItems.map((dto) => dto.toEntity()).toList());
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(
          ServerException(message: 'Failed to fetch action items: $e'));
    }
  }

  @override
  Future<Result<void>> updateActionItem(
    String actionItemId,
    ActionItemEntity actionItem,
  ) async {
    try {
      await _remoteDataSource.updateActionItem(actionItemId, actionItem);
      return Result.success(null);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(
          ServerException(message: 'Failed to update action item: $e'));
    }
  }
}
