// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transcript_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TranscriptDTOImpl _$$TranscriptDTOImplFromJson(Map<String, dynamic> json) =>
    _$TranscriptDTOImpl(
      id: json['id'] as String,
      meetingId: json['meetingId'] as String,
      segments: (json['segments'] as List<dynamic>)
          .map((e) => TranscriptSegment.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$TranscriptDTOImplToJson(_$TranscriptDTOImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'meetingId': instance.meetingId,
      'segments': instance.segments,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$TranscriptSegmentImpl _$$TranscriptSegmentImplFromJson(
        Map<String, dynamic> json) =>
    _$TranscriptSegmentImpl(
      id: json['id'] as String,
      speakerId: json['speakerId'] as String,
      speakerName: json['speakerName'] as String,
      text: json['text'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$$TranscriptSegmentImplToJson(
        _$TranscriptSegmentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'speakerId': instance.speakerId,
      'speakerName': instance.speakerName,
      'text': instance.text,
      'timestamp': instance.timestamp.toIso8601String(),
      'confidence': instance.confidence,
    };
