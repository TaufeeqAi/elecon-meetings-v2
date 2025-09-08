// lib/features/meetings/presentation/pages/meeting_details_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/meetings_provider.dart';
import '../widgets/upload_zone.dart';
import '../widgets/participant_avatars.dart';
import '../widgets/meeting_status_chip.dart';

class MeetingDetailsPage extends ConsumerWidget {
  final String meetingId;

  const MeetingDetailsPage({
    super.key,
    required this.meetingId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meetingDetailsState = ref.watch(meetingDetailsProvider(meetingId));

    if (meetingDetailsState.isLoading) {
      return _buildLoadingState();
    } else if (meetingDetailsState.error != null) {
      return _buildErrorState(context, ref, meetingDetailsState.error!);
    } else if (meetingDetailsState.meeting != null) {
      return _buildLoadedState(context, ref, meetingDetailsState.meeting!, meetingDetailsState);
    } else {
      return _buildLoadingState();
    }
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildLoadedState(
    BuildContext context,
    WidgetRef ref,
    dynamic meeting,
    MeetingDetailsState state,
  ) {
    return CustomScrollView(
      slivers: [
        _buildAppBar(context, meeting),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMeetingHeader(context, meeting),
                const SizedBox(height: 24),
                _buildMeetingInfo(context, meeting),
                const SizedBox(height: 24),
                if (!meeting.hasRecording)
                  _buildUploadSection(context, ref, state),
                if (meeting.hasRecording) ...[
                  _buildProcessingSection(context, ref, meeting, state),
                  const SizedBox(height: 24),
                ],
                if (meeting.hasTranscript || meeting.hasSummary)
                  _buildContentSection(context, meeting),
                if (meeting.actionItems.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _buildActionItemsSection(context, meeting),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(BuildContext context, WidgetRef ref, String message) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meeting Details'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 80,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load meeting',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => ref
                  .read(meetingDetailsProvider(meetingId).notifier)
                  .loadMeeting(meetingId),
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, dynamic meeting) {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          meeting.title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).primaryColor,
                Theme.of(context).primaryColor.withValues(alpha: 0.8),
              ],
            ),
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.edit),
          onPressed: () =>
              Navigator.of(context).pushNamed('/meetings/$meetingId/edit'),
        ),
        PopupMenuButton<String>(
          onSelected: (value) {
            switch (value) {
              case 'share':
                // Implement share functionality
                break;
              case 'export':
                // Implement export functionality
                break;
              case 'delete':
                // Implement delete functionality
                break;
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'share',
              child: Row(
                children: [
                  Icon(Icons.share),
                  SizedBox(width: 8),
                  Text('Share'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'export',
              child: Row(
                children: [
                  Icon(Icons.download),
                  SizedBox(width: 8),
                  Text('Export'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Delete', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMeetingHeader(BuildContext context, dynamic meeting) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                meeting.description.isNotEmpty
                    ? meeting.description
                    : 'No description provided',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: meeting.description.isEmpty
                          ? Theme.of(context).colorScheme.outline
                          : null,
                    ),
              ),
            ),
            const SizedBox(width: 16),
            MeetingStatusChip(status: meeting.status),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Icon(
              Icons.schedule,
              size: 20,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(width: 8),
            Text(
              '${_formatDate(meeting.scheduledDate)} • ${meeting.duration.inMinutes} min',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(
              Icons.people,
              size: 20,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(width: 8),
            Text(
              '${meeting.participants.length} participant${meeting.participants.length != 1 ? 's' : ''}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
            const SizedBox(width: 12),
            ParticipantAvatars(
              participants: meeting.participants,
              maxAvatars: 3,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMeetingInfo(BuildContext context, dynamic meeting) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Meeting Information',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            _buildInfoRow(context, 'Type', meeting.type.name.toUpperCase()),
            const SizedBox(height: 8),
            _buildInfoRow(context, 'Created by', meeting.createdBy),
            const SizedBox(height: 8),
            _buildInfoRow(context, 'Created', _formatDate(meeting.createdAt)),
            if (meeting.metadata.isNotEmpty) ...[
              const SizedBox(height: 8),
              const Divider(),
              const SizedBox(height: 8),
              Text(
                'Additional Details',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              ...meeting.metadata.entries.map((entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: _buildInfoRow(
                        context, entry.key, entry.value.toString()),
                  )),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }

  Widget _buildUploadSection(
      BuildContext context, WidgetRef ref, MeetingDetailsState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Upload Recording',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            UploadZone(
              isUploading: state.isUploading,
              progress: state.uploadProgress,
              errorMessage: state.error,
              onTap: () => _pickAndUploadFile(ref),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProcessingSection(BuildContext context, WidgetRef ref, dynamic meeting,
      MeetingDetailsState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AI Processing',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildProcessingTile(
                    context,
                    'Transcript',
                    meeting.hasTranscript ? 'Completed' : 'Processing...',
                    Icons.transcribe,
                    meeting.hasTranscript,
                    state.isGeneratingTranscript,
                    () => ref
                        .read(meetingDetailsProvider(meetingId).notifier)
                        .generateTranscript(meetingId),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildProcessingTile(
                    context,
                    'Summary',
                    meeting.hasSummary ? 'Completed' : 'Processing...',
                    Icons.summarize,
                    meeting.hasSummary,
                    state.isGeneratingSummary,
                    () => ref
                        .read(meetingDetailsProvider(meetingId).notifier)
                        .generateSummary(meetingId),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProcessingTile(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    bool isCompleted,
    bool isProcessing,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: !isCompleted && !isProcessing ? onTap : null,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
          ),
          borderRadius: BorderRadius.circular(8),
          color: isCompleted
              ? Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3)
              : null,
        ),
        child: Column(
          children: [
            if (isProcessing)
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
              Icon(
                icon,
                size: 24,
                color: isCompleted
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.outline,
              ),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentSection(BuildContext context, dynamic meeting) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (meeting.hasTranscript) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.transcribe,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Transcript',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () => _viewFullTranscript(context, meeting),
                        icon: const Icon(Icons.open_in_full),
                        label: const Text('View Full'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Transcript preview would appear here...',
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (meeting.hasSummary) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.summarize,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'AI Summary',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () => _viewFullSummary(context, meeting),
                        icon: const Icon(Icons.open_in_full),
                        label: const Text('View Full'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      meeting.summaryText?.isNotEmpty == true
                          ? meeting.summaryText!
                          : 'Summary preview would appear here...',
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildActionItemsSection(BuildContext context, dynamic meeting) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.task_alt,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Action Items',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const Spacer(),
                Text(
                  '${meeting.actionItems.length} item${meeting.actionItems.length != 1 ? 's' : ''}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...meeting.actionItems.take(3).map((actionItem) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _buildActionItemTile(context, actionItem),
                )),
            if (meeting.actionItems.length > 3) ...[
              const Divider(),
              TextButton(
                onPressed: () => _viewAllActionItems(context, meeting),
                child:
                    Text('View all ${meeting.actionItems.length} action items'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionItemTile(BuildContext context, dynamic actionItem) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            actionItem.isCompleted
                ? Icons.check_circle
                : Icons.radio_button_unchecked,
            color: actionItem.isCompleted
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outline,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  actionItem.title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        decoration: actionItem.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                ),
                if (actionItem.assigneeName.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    'Assigned to ${actionItem.assigneeName}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                ],
              ],
            ),
          ),
          if (actionItem.isOverdue)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.error,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Overdue',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontSize: 10,
                    ),
              ),
            ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now);

    if (difference.inDays == 0) {
      return 'Today ${_formatTime(date)}';
    } else if (difference.inDays == 1) {
      return 'Tomorrow ${_formatTime(date)}';
    } else if (difference.inDays == -1) {
      return 'Yesterday ${_formatTime(date)}';
    } else {
      return '${date.day}/${date.month}/${date.year} ${_formatTime(date)}';
    }
  }

  String _formatTime(DateTime date) {
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  void _pickAndUploadFile(WidgetRef ref) async {
    // Implementation would use file_picker package
    // For now, just simulate file selection
    const filePath = '/path/to/selected/file.mp3';
    ref.read(meetingDetailsProvider(meetingId).notifier).uploadRecording(
      meetingId: meetingId,
      filePath: filePath,
      onProgress: (int count, int total) {
        // Progress callback handled by the provider
      },
    );
  }

  void _viewFullTranscript(BuildContext context, dynamic meeting) {
    Navigator.of(context).pushNamed('/meetings/$meetingId/transcript');
  }

  void _viewFullSummary(BuildContext context, dynamic meeting) {
    Navigator.of(context).pushNamed('/meetings/$meetingId/summary');
  }

  void _viewAllActionItems(BuildContext context, dynamic meeting) {
    Navigator.of(context).pushNamed('/meetings/$meetingId/action-items');
  }
}
