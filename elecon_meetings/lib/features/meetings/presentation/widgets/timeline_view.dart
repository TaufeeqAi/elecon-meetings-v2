// lib/features/meetings/presentation/widgets/timeline_view.dart
import 'package:flutter/material.dart';
import '../../domain/entities/meeting_entity.dart';

class TimelineView extends StatelessWidget {
  final List<MeetingEntity> meetings;
  final Function(MeetingEntity)? onMeetingTap;

  const TimelineView({
    super.key,
    required this.meetings,
    this.onMeetingTap,
  });

  @override
  Widget build(BuildContext context) {
    if (meetings.isEmpty) {
      return const Center(
        child: Text('No meetings to display'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: meetings.length,
      itemBuilder: (context, index) {
        final meeting = meetings[index];
        final isLast = index == meetings.length - 1;

        return TimelineItem(
          meeting: meeting,
          isLast: isLast,
          onTap: () => onMeetingTap?.call(meeting),
        );
      },
    );
  }
}

class TimelineItem extends StatelessWidget {
  final MeetingEntity meeting;
  final bool isLast;
  final VoidCallback? onTap;

  const TimelineItem({
    super.key,
    required this.meeting,
    this.isLast = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTimeline(context),
          const SizedBox(width: 16),
          Expanded(
            child: _buildContent(context),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _getStatusColor(meeting.status),
            border: Border.all(
              color: Theme.of(context).colorScheme.surface,
              width: 2,
            ),
          ),
        ),
        if (!isLast)
          Container(
            width: 2,
            height: 60,
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
          ),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      meeting.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  Text(
                    _formatTime(meeting.scheduledDate),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '${meeting.duration.inMinutes} min • ${meeting.participants.length} participants',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
              ),
              if (meeting.description.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  meeting.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(MeetingStatus status) {
    switch (status) {
      case MeetingStatus.scheduled:
        return Colors.blue;
      case MeetingStatus.ongoing:
        return Colors.green;
      case MeetingStatus.processing:
        return Colors.orange;
      case MeetingStatus.completed:
        return Colors.purple;
      case MeetingStatus.cancelled:
        return Colors.grey;
      case MeetingStatus.error:
        return Colors.red;
    }
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
