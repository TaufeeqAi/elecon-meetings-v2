// get_performance_metrics.dart
import 'package:elecon_meetings/features/analytics/data/models/analytics_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dartz/dartz.dart';
import 'package:elecon_meetings/core/error/failures.dart';
import 'package:elecon_meetings/core/usecases/usecase.dart';
import 'package:elecon_meetings/features/analytics/domain/repositories/analytics_repository.dart';
import 'package:elecon_meetings/features/analytics/data/models/date_range.dart';
import 'package:elecon_meetings/features/analytics/data/models/timeline_event.dart';

part 'get_performance_metrics.freezed.dart';

class GetPerformanceMetrics
    implements UseCase<List<MetricsModel>, MetricsParams> {
  final AnalyticsRepository repository;

  GetPerformanceMetrics(this.repository);

  @override
  Future<Either<Failure, List<MetricsModel>>> call(
      MetricsParams params) async {
    return await repository.getPerformanceMetrics(
      userId: params.userId,
      dateRange: params.dateRange,
    );
  }
}

@freezed
class MetricsParams with _$MetricsParams {
  const factory MetricsParams({
    required String userId,
    required DateRange dateRange,
    List<String>? metricTypes,
  }) = _MetricsParams;
}

// get_insights.dart
class GetInsights implements UseCase<List<InsightEntity>, InsightsParams> {
  final AnalyticsRepository repository;

  GetInsights(this.repository);

  @override
  Future<Either<Failure, List<InsightEntity>>> call(
      InsightsParams params) async {
    return repository.getInsights(
      userId: params.userId,
      type: params.type,
    );
  }
}

@freezed
class InsightsParams with _$InsightsParams {
  const factory InsightsParams({
    required String userId,
    required AnalyticsType type,
    int? limit,
  }) = _InsightsParams;
}
