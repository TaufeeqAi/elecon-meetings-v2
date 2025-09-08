// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReportEntityImpl _$$ReportEntityImplFromJson(Map<String, dynamic> json) =>
    _$ReportEntityImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      type: $enumDecode(_$ReportTypeEnumMap, json['type']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      content: json['content'] as String,
      charts:
          (json['charts'] as List<dynamic>).map((e) => e as String).toList(),
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$ReportEntityImplToJson(_$ReportEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': _$ReportTypeEnumMap[instance.type]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'content': instance.content,
      'charts': instance.charts,
      'metadata': instance.metadata,
    };

const _$ReportTypeEnumMap = {
  ReportType.summary: 'summary',
  ReportType.detailed: 'detailed',
  ReportType.comparison: 'comparison',
  ReportType.custom: 'custom',
};

_$ReportConfigImpl _$$ReportConfigImplFromJson(Map<String, dynamic> json) =>
    _$ReportConfigImpl(
      dateRange: DateRange.fromJson(json['dateRange'] as Map<String, dynamic>),
      includeMetrics: (json['includeMetrics'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      format: json['format'] as String,
      templateId: json['templateId'] as String?,
      customSettings:
          json['customSettings'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$ReportConfigImplToJson(_$ReportConfigImpl instance) =>
    <String, dynamic>{
      'dateRange': instance.dateRange,
      'includeMetrics': instance.includeMetrics,
      'format': instance.format,
      'templateId': instance.templateId,
      'customSettings': instance.customSettings,
    };
