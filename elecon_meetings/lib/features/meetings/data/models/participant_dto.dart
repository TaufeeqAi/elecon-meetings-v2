// lib/features/meetings/data/models/participant_dto.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'participant_dto.freezed.dart';
part 'participant_dto.g.dart';

@freezed
class ParticipantDTO with _$ParticipantDTO {
  const factory ParticipantDTO({
    required String id,
    required String name,
    required String email,
    String? avatar,
    String? role,
    @Default(false) bool isOrganizer,
    @Default(false) bool isAttendee,
    @Default(false) bool hasJoined,
    DateTime? joinedAt,
    DateTime? leftAt,
    @Default(0) int duration,
    String? meetingId,
  }) = _ParticipantDTO;

  factory ParticipantDTO.fromJson(Map<String, dynamic> json) =>
      _$ParticipantDTOFromJson(json);
}