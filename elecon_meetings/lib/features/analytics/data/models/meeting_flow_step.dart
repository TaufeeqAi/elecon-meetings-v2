// models/meeting_flow_step.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'meeting_flow_step.freezed.dart';
part 'meeting_flow_step.g.dart';

@freezed
class MeetingFlowStep with _$MeetingFlowStep {
  const factory MeetingFlowStep({
    required String name,
    required int duration,
    required int order,
    String? description,
    List<String>? participants,
    @Default({}) Map<String, dynamic> metadata,
  }) = _MeetingFlowStep;

  factory MeetingFlowStep.fromJson(Map<String, dynamic> json) =>
      _$MeetingFlowStepFromJson(json);
}