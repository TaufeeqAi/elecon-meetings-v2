// models/insight_entity.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'insight_entity.freezed.dart';
part 'insight_entity.g.dart';

@freezed
class InsightEntity with _$InsightEntity {
  const factory InsightEntity({
    required String id,
    required String title,
    required String description,
    required InsightType type,
    required DateTime createdAt,
    double? confidence,
    List<String>? recommendations,
    @Default({}) Map<String, dynamic> data,
  }) = _InsightEntity;

  factory InsightEntity.fromJson(Map<String, dynamic> json) =>
      _$InsightEntityFromJson(json);
}

enum InsightType {
  positive,
  warning,
  critical,
  neutral,
  recommendation,
  trend,
}
