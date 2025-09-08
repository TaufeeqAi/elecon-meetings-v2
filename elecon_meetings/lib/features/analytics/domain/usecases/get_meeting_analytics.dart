// get_meeting_analytics.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dartz/dartz.dart';
import 'package:elecon_meetings/core/error/failures.dart';
import 'package:elecon_meetings/core/usecases/usecase.dart';
import 'package:elecon_meetings/features/analytics/domain/entities/analytics_entity.dart';
import 'package:elecon_meetings/features/analytics/domain/repositories/analytics_repository.dart';
import 'package:elecon_meetings/features/analytics/data/models/date_range.dart';

part 'get_meeting_analytics.freezed.dart';

enum AnalyticsType {
  meetings,
  participants,
  duration,
  efficiency,
  performance,
  trends,
  comparisons,
}

class GetMeetingAnalytics
    implements UseCase<List<AnalyticsEntity>, AnalyticsParams> {
  final AnalyticsRepository repository;

  GetMeetingAnalytics(this.repository);

  @override
  Future<Either<Failure, List<AnalyticsEntity>>> call(
      AnalyticsParams params) async {
    return await repository.getMeetingAnalytics(
      dateRange: params.dateRange,
      filters: params.filters,
    );
  }
}

@freezed
class AnalyticsParams with _$AnalyticsParams {
  const factory AnalyticsParams({
    required DateRange dateRange,
    List<String>? filters,
    String? userId,
    AnalyticsType? type,
  }) = _AnalyticsParams;
}
