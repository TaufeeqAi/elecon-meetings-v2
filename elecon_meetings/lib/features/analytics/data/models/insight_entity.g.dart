// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insight_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InsightEntityImpl _$$InsightEntityImplFromJson(Map<String, dynamic> json) =>
    _$InsightEntityImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: $enumDecode(_$InsightTypeEnumMap, json['type']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      confidence: (json['confidence'] as num?)?.toDouble(),
      recommendations: (json['recommendations'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      data: json['data'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$InsightEntityImplToJson(_$InsightEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'type': _$InsightTypeEnumMap[instance.type]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'confidence': instance.confidence,
      'recommendations': instance.recommendations,
      'data': instance.data,
    };

const _$InsightTypeEnumMap = {
  InsightType.positive: 'positive',
  InsightType.warning: 'warning',
  InsightType.critical: 'critical',
  InsightType.neutral: 'neutral',
  InsightType.recommendation: 'recommendation',
  InsightType.trend: 'trend',
};
