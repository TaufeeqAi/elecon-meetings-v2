// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalyticsDataImpl _$$AnalyticsDataImplFromJson(Map<String, dynamic> json) =>
    _$AnalyticsDataImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => ChartDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      type: $enumDecode(_$AnalyticsTypeEnumMap, json['type']),
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$AnalyticsDataImplToJson(_$AnalyticsDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'data': instance.data,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'type': _$AnalyticsTypeEnumMap[instance.type]!,
      'metadata': instance.metadata,
    };

const _$AnalyticsTypeEnumMap = {
  AnalyticsType.meetings: 'meetings',
  AnalyticsType.participants: 'participants',
  AnalyticsType.duration: 'duration',
  AnalyticsType.efficiency: 'efficiency',
  AnalyticsType.performance: 'performance',
  AnalyticsType.trends: 'trends',
  AnalyticsType.comparisons: 'comparisons',
};

_$ChartDataPointImpl _$$ChartDataPointImplFromJson(Map<String, dynamic> json) =>
    _$ChartDataPointImpl(
      label: json['label'] as String,
      value: (json['value'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      category: json['category'] as String?,
      subcategory: json['subcategory'] as String?,
      additionalData:
          json['additionalData'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$ChartDataPointImplToJson(
        _$ChartDataPointImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'value': instance.value,
      'timestamp': instance.timestamp.toIso8601String(),
      'category': instance.category,
      'subcategory': instance.subcategory,
      'additionalData': instance.additionalData,
    };

_$MetricsModelImpl _$$MetricsModelImplFromJson(Map<String, dynamic> json) =>
    _$MetricsModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      currentValue: (json['currentValue'] as num).toDouble(),
      previousValue: (json['previousValue'] as num).toDouble(),
      targetValue: (json['targetValue'] as num).toDouble(),
      unit: json['unit'] as String,
      trend: $enumDecode(_$MetricTrendEnumMap, json['trend']),
      history: (json['history'] as List<dynamic>)
          .map((e) => HistoricalDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      changePercentage: (json['changePercentage'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$MetricsModelImplToJson(_$MetricsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'currentValue': instance.currentValue,
      'previousValue': instance.previousValue,
      'targetValue': instance.targetValue,
      'unit': instance.unit,
      'trend': _$MetricTrendEnumMap[instance.trend]!,
      'history': instance.history,
      'changePercentage': instance.changePercentage,
    };

const _$MetricTrendEnumMap = {
  MetricTrend.increasing: 'increasing',
  MetricTrend.decreasing: 'decreasing',
  MetricTrend.stable: 'stable',
  MetricTrend.volatile: 'volatile',
};

_$HistoricalDataPointImpl _$$HistoricalDataPointImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoricalDataPointImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      value: (json['value'] as num).toDouble(),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$$HistoricalDataPointImplToJson(
        _$HistoricalDataPointImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'value': instance.value,
      'note': instance.note,
    };
