// lib/features/meetings/data/datasources/meetings_local_datasource.dart

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/value_objects/meeting_filters.dart';
import '../models/meeting_dto.dart';
import '../../../../core/error/exceptions.dart';

abstract class MeetingsLocalDataSource {
  Future<List<MeetingDto>> getCachedMeetings({
    MeetingFilters? filters,
    int page = 1,
    int limit = 20,
  });

  Future<MeetingDto> getCachedMeeting(String id);
  Future<void> cacheMeeting(MeetingDto meeting);
  Future<void> cacheMeetings(List<MeetingDto> meetings);
  Future<void> removeCachedMeeting(String id);
  Future<void> clearCache();
}

class MeetingsLocalDataSourceImpl implements MeetingsLocalDataSource {
  final SharedPreferences _prefs;
  static const String _meetingsKey = 'cached_meetings';
  static const String _meetingPrefix = 'cached_meeting_';

  const MeetingsLocalDataSourceImpl(this._prefs);

  @override
  Future<List<MeetingDto>> getCachedMeetings({
    MeetingFilters? filters,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final meetingsJson = _prefs.getString(_meetingsKey);
      if (meetingsJson == null) return [];

      final List<dynamic> meetingsList = jsonDecode(meetingsJson);
      var meetings =
          meetingsList.map((json) => MeetingDto.fromJson(json)).toList();

      // Apply filters
      if (filters != null) {
        meetings = _applyFilters(meetings, filters);
      }

      // Apply pagination
      final startIndex = (page - 1) * limit;
      final endIndex = startIndex + limit;

      if (startIndex >= meetings.length) return [];

      return meetings.sublist(
        startIndex,
        endIndex > meetings.length ? meetings.length : endIndex,
      );
    } catch (e) {
      throw CacheException(message: 'Failed to get cached meetings: $e');
    }
  }

  @override
  Future<MeetingDto> getCachedMeeting(String id) async {
    try {
      final meetingJson = _prefs.getString('$_meetingPrefix$id');
      if (meetingJson == null) {
        throw CacheException(message: 'Meeting not found in cache');
      }

      return MeetingDto.fromJson(jsonDecode(meetingJson));
    } catch (e) {
      throw CacheException(message: 'Failed to get cached meeting: $e');
    }
  }

  @override
  Future<void> cacheMeeting(MeetingDto meeting) async {
    try {
      // Cache individual meeting
      await _prefs.setString(
        '$_meetingPrefix${meeting.id}',
        jsonEncode(meeting.toJson()),
      );

      // Update meetings list cache
      await _updateMeetingsListCache(meeting);
    } catch (e) {
      throw CacheException(message: 'Failed to cache meeting: $e');
    }
  }

  @override
  Future<void> cacheMeetings(List<MeetingDto> meetings) async {
    try {
      // Cache meetings list
      final meetingsJson = jsonEncode(
        meetings.map((m) => m.toJson()).toList(),
      );
      await _prefs.setString(_meetingsKey, meetingsJson);

      // Cache individual meetings
      for (final meeting in meetings) {
        await _prefs.setString(
          '$_meetingPrefix${meeting.id}',
          jsonEncode(meeting.toJson()),
        );
      }
    } catch (e) {
      throw CacheException(message: 'Failed to cache meetings: $e');
    }
  }

  @override
  Future<void> removeCachedMeeting(String id) async {
    try {
      // Remove individual meeting
      await _prefs.remove('$_meetingPrefix$id');

      // Update meetings list cache
      await _removeMeetingFromListCache(id);
    } catch (e) {
      throw CacheException(message: 'Failed to remove cached meeting: $e');
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      final keys = _prefs
          .getKeys()
          .where((key) => key.startsWith(_meetingPrefix) || key == _meetingsKey)
          .toList();

      for (final key in keys) {
        await _prefs.remove(key);
      }
    } catch (e) {
      throw CacheException(message: 'Failed to clear cache: $e');
    }
  }

  Future<void> _updateMeetingsListCache(MeetingDto meeting) async {
    final meetingsJson = _prefs.getString(_meetingsKey);
    List<MeetingDto> meetings = [];

    if (meetingsJson != null) {
      final List<dynamic> meetingsList = jsonDecode(meetingsJson);
      meetings = meetingsList.map((json) => MeetingDto.fromJson(json)).toList();
    }

    // Remove existing meeting with same ID and add updated one
    meetings.removeWhere((m) => m.id == meeting.id);
    meetings.insert(0, meeting);

    // Keep only recent 100 meetings to prevent cache bloat
    if (meetings.length > 100) {
      meetings = meetings.take(100).toList();
    }

    final updatedJson = jsonEncode(meetings.map((m) => m.toJson()).toList());
    await _prefs.setString(_meetingsKey, updatedJson);
  }

  Future<void> _removeMeetingFromListCache(String id) async {
    final meetingsJson = _prefs.getString(_meetingsKey);
    if (meetingsJson == null) return;

    final List<dynamic> meetingsList = jsonDecode(meetingsJson);
    final meetings = meetingsList
        .map((json) => MeetingDto.fromJson(json))
        .where((m) => m.id != id)
        .toList();

    final updatedJson = jsonEncode(meetings.map((m) => m.toJson()).toList());
    await _prefs.setString(_meetingsKey, updatedJson);
  }

  List<MeetingDto> _applyFilters(
      List<MeetingDto> meetings, MeetingFilters filters) {
    var filteredMeetings = meetings;

    if (filters.status != null && filters.status!.isNotEmpty) {
      final statusNames = filters.status!.map((s) => s.name).toSet();
      filteredMeetings = filteredMeetings
          .where((m) => statusNames.contains(m.status))
          .toList();
    }

    if (filters.types != null && filters.types!.isNotEmpty) {
      final typeNames = filters.types!.map((t) => t.name).toSet();
      filteredMeetings =
          filteredMeetings.where((m) => typeNames.contains(m.type)).toList();
    }

    if (filters.dateRange != null) {
      filteredMeetings = filteredMeetings
          .where((m) => filters.dateRange!.contains(m.scheduledDate))
          .toList();
    }

    if (filters.searchQuery != null && filters.searchQuery!.isNotEmpty) {
      final query = filters.searchQuery!.toLowerCase();
      filteredMeetings = filteredMeetings
          .where((m) =>
              m.title.toLowerCase().contains(query) ||
              m.description.toLowerCase().contains(query))
          .toList();
    }

    if (filters.participantId != null) {
      filteredMeetings = filteredMeetings
          .where(
              (m) => m.participants.any((p) => p.id == filters.participantId))
          .toList();
    }

    // Apply sorting
    filteredMeetings.sort((a, b) {
      int comparison;
      switch (filters.sortBy) {
        case MeetingSortBy.title:
          comparison = a.title.compareTo(b.title);
          break;
        case MeetingSortBy.status:
          comparison = a.status.compareTo(b.status);
          break;
        case MeetingSortBy.duration:
          comparison = a.durationMinutes.compareTo(b.durationMinutes);
          break;
        case MeetingSortBy.participantCount:
          comparison = a.participants.length.compareTo(b.participants.length);
          break;
        case MeetingSortBy.createdAt:
          comparison = a.createdAt.compareTo(b.createdAt);
          break;
        default:
          comparison = a.scheduledDate.compareTo(b.scheduledDate);
          break;
      }

      return filters.sortOrder == SortOrder.ascending
          ? comparison
          : -comparison;
    });

    return filteredMeetings;
  }
}
