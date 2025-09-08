// lib/features/dashboard/data/models/quick_actions.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'quick_actions.freezed.dart';
part 'quick_actions.g.dart';

@freezed
class QuickActionItem with _$QuickActionItem {
  const factory QuickActionItem({
    required String id,
    required String title,
    required String icon,
    required String route,
    @Default(false) bool isEnabled,
    String? description,
    int? badgeCount,
  }) = _QuickActionItem;

  factory QuickActionItem.fromJson(Map<String, dynamic> json) =>
      _$QuickActionItemFromJson(json);
}