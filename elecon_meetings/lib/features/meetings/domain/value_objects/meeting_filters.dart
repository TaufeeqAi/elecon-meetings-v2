// lib/features/meetings/domain/value_objects/meeting_filters.dart

import 'package:equatable/equatable.dart';
import '../entities/meeting_entity.dart';

class MeetingFilters extends Equatable {
  final List<MeetingStatus>? status;
  final List<MeetingType>? types;
  final DateRange? dateRange;
  final String? searchQuery;
  final String? participantId;
  final List<String>? tags;
  final MeetingSortBy sortBy;
  final SortOrder sortOrder;

  const MeetingFilters({
    this.status,
    this.types,
    this.dateRange,
    this.searchQuery,
    this.participantId,
    this.tags,
    this.sortBy = MeetingSortBy.scheduledDate,
    this.sortOrder = SortOrder.descending,
  });

  @override
  List<Object?> get props => [
        status,
        types,
        dateRange,
        searchQuery,
        participantId,
        tags,
        sortBy,
        sortOrder,
      ];

  MeetingFilters copyWith({
    List<MeetingStatus>? status,
    List<MeetingType>? types,
    DateRange? dateRange,
    String? searchQuery,
    String? participantId,
    List<String>? tags,
    MeetingSortBy? sortBy,
    SortOrder? sortOrder,
  }) {
    return MeetingFilters(
      status: status ?? this.status,
      types: types ?? this.types,
      dateRange: dateRange ?? this.dateRange,
      searchQuery: searchQuery ?? this.searchQuery,
      participantId: participantId ?? this.participantId,
      tags: tags ?? this.tags,
      sortBy: sortBy ?? this.sortBy,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

class DateRange extends Equatable {
  final DateTime start;
  final DateTime end;

  const DateRange({
    required this.start,
    required this.end,
  });

  @override
  List<Object> get props => [start, end];

  bool contains(DateTime date) {
    return date.isAfter(start.subtract(const Duration(seconds: 1))) &&
        date.isBefore(end.add(const Duration(seconds: 1)));
  }
}

enum MeetingSortBy {
  scheduledDate,
  title,
  status,
  duration,
  participantCount,
  createdAt,
}

enum SortOrder {
  ascending,
  descending,
}
