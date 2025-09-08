// lib/features/meetings/presentation/widgets/meeting_status_chip.dart

import 'package:flutter/material.dart';
import '../../domain/entities/meeting_entity.dart';

class MeetingStatusChip extends StatelessWidget {
  final MeetingStatus status;

  const MeetingStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    Color backgroundColor;
    Color textColor;
    String text;

    switch (status) {
      case MeetingStatus.scheduled:
        backgroundColor = colorScheme.primaryContainer;
        textColor = colorScheme.onPrimaryContainer;
        text = 'Scheduled';
        break;
      case MeetingStatus.ongoing:
        backgroundColor = colorScheme.secondaryContainer;
        textColor = colorScheme.onSecondaryContainer;
        text = 'Ongoing';
        break;
      case MeetingStatus.processing:
        backgroundColor = colorScheme.tertiaryContainer;
        textColor = colorScheme.onTertiaryContainer;
        text = 'Processing';
        break;
      case MeetingStatus.completed:
        backgroundColor = colorScheme.primary;
        textColor = colorScheme.onPrimary;
        text = 'Completed';
        break;
      case MeetingStatus.cancelled:
        backgroundColor = colorScheme.errorContainer;
        textColor = colorScheme.onErrorContainer;
        text = 'Cancelled';
        break;
      case MeetingStatus.error:
        backgroundColor = colorScheme.error;
        textColor = colorScheme.onError;
        text = 'Error';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }
}