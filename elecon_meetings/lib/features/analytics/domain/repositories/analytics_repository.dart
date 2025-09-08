// analytics_repository.dart
import 'package:dartz/dartz.dart';
import 'package:elecon_meetings/core/error/failures.dart';
import 'package:elecon_meetings/features/analytics/data/models/analytics_data.dart';
import 'package:elecon_meetings/features/analytics/data/models/date_range.dart';
import 'package:elecon_meetings/features/analytics/data/models/timeline_event.dart';
import 'package:elecon_meetings/features/analytics/data/models/report_entity.dart';
import 'package:elecon_meetings/features/analytics/domain/entities/analytics_entity.dart';

abstract class AnalyticsRepository {
  Future<Either<Failure, List<AnalyticsEntity>>> getMeetingAnalytics({
    required DateRange dateRange,
    List<String>? filters,
  });

  Future<Either<Failure, List<MetricsModel>>> getPerformanceMetrics({
    required String userId,
    required DateRange dateRange,
  });

  Future<Either<Failure, ReportEntity>> generateReport({
    required ReportType type,
    required ReportConfig config,
  });

  Future<Either<Failure, List<InsightEntity>>> getInsights({
    required String userId,
    required AnalyticsType type,
  });

  Future<Either<Failure, bool>> exportData({
    required String format,
    required List<String> dataIds,
    required String destination,
  });
}
