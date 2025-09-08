// models/metrics_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:elecon_meetings/features/analytics/data/models/analytics_data.dart';

part 'metrics_model.freezed.dart';
part 'metrics_model.g.dart';

enum MetricTrend { increasing, decreasing, stable, volatile }

@freezed
class MetricsEntity with _$MetricsEntity {
  const factory MetricsEntity({
    required String id,
    required String name,
    required double currentValue,
    required double previousValue,
    required double targetValue,
    required String unit,
    required MetricTrend trend,
    required List<HistoricalDataPoint> history,
    @Default(0.0) double changePercentage,
  }) = _MetricsEntity;

  factory MetricsEntity.fromJson(Map<String, dynamic> json) =>
      _$MetricsEntityFromJson(json);
}
