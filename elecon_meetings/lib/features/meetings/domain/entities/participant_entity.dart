// lib/features/meetings/domain/entities/participant_entity.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'participant_entity.freezed.dart';

@freezed
class ParticipantEntity with _$ParticipantEntity {
  const factory ParticipantEntity({
    required String id,
    required String name,
    required String email,
    String? avatarUrl,
    required String role,
    required String status,
    DateTime? joinedAt,
    DateTime? leftAt,
    Duration? speakingTime,
  }) = _ParticipantEntity;
}