// lib/features/meetings/data/models/transcript_dto.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'transcript_dto.freezed.dart';
part 'transcript_dto.g.dart';

@freezed
class TranscriptDTO with _$TranscriptDTO {
  const factory TranscriptDTO({
    required String id,
    required String meetingId,
    required List<TranscriptSegment> segments,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TranscriptDTO;

  factory TranscriptDTO.fromJson(Map<String, dynamic> json) =>
      _$TranscriptDTOFromJson(json);
}

@freezed
class TranscriptSegment with _$TranscriptSegment {
  const factory TranscriptSegment({
    required String id,
    required String speakerId,
    required String speakerName,
    required String text,
    required DateTime timestamp,
    @Default(0) double confidence,
  }) = _TranscriptSegment;

  factory TranscriptSegment.fromJson(Map<String, dynamic> json) =>
      _$TranscriptSegmentFromJson(json);
}