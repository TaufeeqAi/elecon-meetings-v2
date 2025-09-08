// analytics_data.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_data.freezed.dart';
part 'analytics_data.g.dart';

@freezed
class AnalyticsData with _$AnalyticsData {
  const factory AnalyticsData({
    required String id,
    required String title,
    required List<ChartDataPoint> data,
    required DateTime createdAt,
    required DateTime updatedAt,
    required AnalyticsType type,
    @Default({}) Map<String, dynamic> metadata,
  }) = _AnalyticsData;

  factory AnalyticsData.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsDataFromJson(json);
}

@freezed
class ChartDataPoint with _$ChartDataPoint {
  const factory ChartDataPoint({
    required String label,
    required double value,
    required DateTime timestamp,
    String? category,
    String? subcategory,
    @Default({}) Map<String, dynamic> additionalData,
  }) = _ChartDataPoint;

  factory ChartDataPoint.fromJson(Map<String, dynamic> json) =>
      _$ChartDataPointFromJson(json);
}

@freezed
class MetricsModel with _$MetricsModel {
  const factory MetricsModel({
    required String id,
    required String name,
    required double currentValue,
    required double previousValue,
    required double targetValue,
    required String unit,
    required MetricTrend trend,
    required List<HistoricalDataPoint> history,
    @Default(0.0) double changePercentage,
  }) = _MetricsModel;

  factory MetricsModel.fromJson(Map<String, dynamic> json) =>
      _$MetricsModelFromJson(json);
}

@freezed
class HistoricalDataPoint with _$HistoricalDataPoint {
  const factory HistoricalDataPoint({
    required DateTime timestamp,
    required double value,
    String? note,
  }) = _HistoricalDataPoint;

  factory HistoricalDataPoint.fromJson(Map<String, dynamic> json) =>
      _$HistoricalDataPointFromJson(json);
}

enum AnalyticsType {
  meetings,
  participants,
  duration,
  efficiency,
  performance,
  trends,
  comparisons,
}

enum MetricTrend {
  increasing,
  decreasing,
  stable,
  volatile,
}
