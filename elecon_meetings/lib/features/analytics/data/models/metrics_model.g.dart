// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'metrics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MetricsEntityImpl _$$MetricsEntityImplFromJson(Map<String, dynamic> json) =>
    _$MetricsEntityImpl(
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

Map<String, dynamic> _$$MetricsEntityImplToJson(_$MetricsEntityImpl instance) =>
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
