// lib/features/meetings/data/datasources/meetings_remote_datasource.dart

import 'dart:io';
import 'package:dio/dio.dart';
import '../../domain/entities/meeting_entity.dart';
import '../../domain/repositories/meetings_repository.dart';
import '../../domain/value_objects/meeting_filters.dart';
import '../models/meeting_dto.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/error/exceptions.dart';

abstract class MeetingsRemoteDataSource {
  Future<List<MeetingDto>> getMeetings({
    MeetingFilters? filters,
    int page = 1,
    int limit = 20,
  });

  Future<MeetingDto> getMeetingById(String id);
  Future<MeetingDto> createMeeting(CreateMeetingRequest request);
  Future<MeetingDto> updateMeeting(String id, UpdateMeetingRequest request);
  Future<void> deleteMeeting(String id);
  Future<UploadResult> uploadRecording(
    String meetingId,
    String filePath, {
    ProgressCallback? onProgress,
  });
  Future<String> generateTranscript(String meetingId);
  Future<String> generateSummary(String meetingId);
  Stream<MeetingDto> watchMeeting(String meetingId);
  Stream<List<MeetingDto>> watchMeetings({MeetingFilters? filters});
  Future<void> cancelMeeting(String id, String reason);
  Future<List<ActionItemDto>> getActionItems(String meetingId);
  Future<void> updateActionItem(
      String actionItemId, ActionItemEntity actionItem);
}

class MeetingsRemoteDataSourceImpl implements MeetingsRemoteDataSource {
  final ApiClient _apiClient;

  const MeetingsRemoteDataSourceImpl(this._apiClient);

  @override
  Future<List<MeetingDto>> getMeetings({
    MeetingFilters? filters,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
        if (filters != null) ..._buildFilterParams(filters),
      };

      final response = await _apiClient.get(
        '/meetings',
        queryParameters: queryParams,
      );

      final List<dynamic> meetingsJson = response.data['meetings'];
      return meetingsJson
          .map((json) => MeetingDto.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to fetch meetings: $e');
    }
  }

  @override
  Future<MeetingDto> getMeetingById(String id) async {
    try {
      final response = await _apiClient.get('/meetings/$id');
      return MeetingDto.fromJson(response.data['meeting']);
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to fetch meeting: $e');
    }
  }

  @override
  Future<MeetingDto> createMeeting(CreateMeetingRequest request) async {
    try {
      final data = {
        'title': request.title,
        'description': request.description,
        'scheduled_date': request.scheduledDate.toIso8601String(),
        'duration_minutes': request.duration.inMinutes,
        'participant_emails': request.participantEmails,
        'type': request.type.name,
        'metadata': request.metadata,
      };

      final response = await _apiClient.post('/meetings', data: data);
      return MeetingDto.fromJson(response.data['meeting']);
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to create meeting: $e');
    }
  }

  @override
  Future<MeetingDto> updateMeeting(
      String id, UpdateMeetingRequest request) async {
    try {
      final data = <String, dynamic>{};

      if (request.title != null) data['title'] = request.title;
      if (request.description != null) {
        data['description'] = request.description;
      }
      if (request.scheduledDate != null) {
        data['scheduled_date'] = request.scheduledDate!.toIso8601String();
      }
      if (request.duration != null) {
        data['duration_minutes'] = request.duration!.inMinutes;
      }
      if (request.participantEmails != null) {
        data['participant_emails'] = request.participantEmails;
      }
      if (request.status != null) data['status'] = request.status!.name;
      if (request.metadata != null) data['metadata'] = request.metadata;

      final response = await _apiClient.put('/meetings/$id', data: data);
      return MeetingDto.fromJson(response.data['meeting']);
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to update meeting: $e');
    }
  }

  @override
  Future<void> deleteMeeting(String id) async {
    try {
      await _apiClient.delete('/meetings/$id');
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to delete meeting: $e');
    }
  }

  @override
  Future<UploadResult> uploadRecording(
    String meetingId,
    String filePath, {
    ProgressCallback? onProgress,
  }) async {
    try {
      final file = File(filePath);
      final fileName = file.path.split('/').last;

      final formData = FormData.fromMap({
        'meeting_id': meetingId,
        'file': await MultipartFile.fromFile(
          filePath,
          filename: fileName,
        ),
      });

      final response = await _apiClient.dio.post(
        '${_apiClient.dio.options.baseUrl}/meetings/$meetingId/upload-recording',
        data: formData,
        onSendProgress: (sent, total) {
          if (onProgress != null && total > 0) {
            onProgress(sent, total);
          }
        },
      );

      final data = response.data['upload'];
      return UploadResult(
        uploadId: data['upload_id'],
        fileUrl: data['file_url'],
        fileSize: data['file_size'],
        duration: Duration(seconds: data['duration_seconds']),
      );
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to upload recording: $e');
    }
  }

  @override
  Future<String> generateTranscript(String meetingId) async {
    try {
      final response =
          await _apiClient.post('/meetings/$meetingId/generate-transcript');
      return response.data['transcript'];
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to generate transcript: $e');
    }
  }

  @override
  Future<String> generateSummary(String meetingId) async {
    try {
      final response =
          await _apiClient.post('/meetings/$meetingId/generate-summary');
      return response.data['summary'];
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to generate summary: $e');
    }
  }

  @override
  Stream<MeetingDto> watchMeeting(String meetingId) {
    // TODO: Implement websocket functionality
    // For now, return an empty stream
    return Stream.empty();
  }

  @override
  Stream<List<MeetingDto>> watchMeetings({MeetingFilters? filters}) {
    // TODO: Implement websocket functionality
    // For now, return an empty stream
    return Stream.empty();
  }

  @override
  Future<void> cancelMeeting(String id, String reason) async {
    try {
      await _apiClient.post('/meetings/$id/cancel', data: {
        'reason': reason,
      });
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to cancel meeting: $e');
    }
  }

  @override
  Future<List<ActionItemDto>> getActionItems(String meetingId) async {
    try {
      final response =
          await _apiClient.get('/meetings/$meetingId/action-items');
      final List<dynamic> actionItemsJson = response.data['action_items'];
      return actionItemsJson
          .map((json) => ActionItemDto.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to fetch action items: $e');
    }
  }

  @override
  Future<void> updateActionItem(
      String actionItemId, ActionItemEntity actionItem) async {
    try {
      final data = {
        'title': actionItem.title,
        'description': actionItem.description,
        'due_date': actionItem.dueDate.toIso8601String(),
        'status': actionItem.status.name,
        'priority': actionItem.priority.name,
      };

      await _apiClient.put('/action-items/$actionItemId', data: data);
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    } catch (e) {
      throw ServerException(message: 'Failed to update action item: $e');
    }
  }

  Map<String, dynamic> _buildFilterParams(MeetingFilters filters) {
    final params = <String, dynamic>{};

    if (filters.status != null && filters.status!.isNotEmpty) {
      params['status'] = filters.status!.map((s) => s.name).join(',');
    }

    if (filters.types != null && filters.types!.isNotEmpty) {
      params['types'] = filters.types!.map((t) => t.name).join(',');
    }

    if (filters.dateRange != null) {
      params['start_date'] = filters.dateRange!.start.toIso8601String();
      params['end_date'] = filters.dateRange!.end.toIso8601String();
    }

    if (filters.searchQuery != null && filters.searchQuery!.isNotEmpty) {
      params['search'] = filters.searchQuery;
    }

    if (filters.participantId != null) {
      params['participant_id'] = filters.participantId;
    }

    if (filters.tags != null && filters.tags!.isNotEmpty) {
      params['tags'] = filters.tags!.join(',');
    }

    params['sort_by'] = filters.sortBy.name;
    params['sort_order'] = filters.sortOrder.name;

    return params;
  }
}
