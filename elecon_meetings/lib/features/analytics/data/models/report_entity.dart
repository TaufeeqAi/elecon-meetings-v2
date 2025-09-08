// models/report_entity.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:elecon_meetings/features/analytics/data/models/date_range.dart';

part 'report_entity.freezed.dart';
part 'report_entity.g.dart';

enum ReportType { summary, detailed, comparison, custom }

@freezed
class ReportEntity with _$ReportEntity {
  const factory ReportEntity({
    required String id,
    required String title,
    required ReportType type,
    required DateTime createdAt,
    required String content,
    required List<String> charts,
    @Default({}) Map<String, dynamic> metadata,
  }) = _ReportEntity;

  factory ReportEntity.fromJson(Map<String, dynamic> json) =>
      _$ReportEntityFromJson(json);
}

@freezed
class ReportConfig with _$ReportConfig {
  const factory ReportConfig({
    required DateRange dateRange,
    required List<String> includeMetrics,
    required String format,
    String? templateId,
    @Default({}) Map<String, dynamic> customSettings,
  }) = _ReportConfig;

  factory ReportConfig.fromJson(Map<String, dynamic> json) =>
      _$ReportConfigFromJson(json);
}
