// lib/features/meetings/data/models/action_item_dto.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'action_item_dto.freezed.dart';
part 'action_item_dto.g.dart';

@freezed
class ActionItemDTO with _$ActionItemDTO {
  const factory ActionItemDTO({
    required String id,
    required String meetingId,
    required String description,
    String? assigneeId,
    String? assigneeName,
    DateTime? dueDate,
    @Default('pending') String status,
    String? priority,
    String? category,
    @Default([]) List<String> tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ActionItemDTO;

  factory ActionItemDTO.fromJson(Map<String, dynamic> json) =>
      _$ActionItemDTOFromJson(json);
}