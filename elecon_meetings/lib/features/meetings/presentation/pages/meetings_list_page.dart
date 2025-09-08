// lib/features/meetings/presentation/pages/meetings_list_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/meetings_provider.dart';
import '../widgets/meeting_card_3d.dart';
import '../widgets/meetings_filters_sheet.dart';
import '../../../../shared/widgets/loaders/skeleton_loader.dart';

class MeetingsListPage extends ConsumerStatefulWidget {
  const MeetingsListPage({super.key});

  @override
  ConsumerState<MeetingsListPage> createState() => _MeetingsListPageState();
}

class _MeetingsListPageState extends ConsumerState<MeetingsListPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    // Load initial meetings
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(meetingsProvider.notifier).loadMeetings();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      ref.read(meetingsProvider.notifier).loadMoreMeetings();
    }
  }

  @override
  Widget build(BuildContext context) {
    final meetingsState = ref.watch(meetingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meetings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilters,
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _showSearch,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(meetingsProvider.notifier).loadMeetings(refresh: true);
        },
        child: _buildBody(meetingsState),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createMeeting,
        icon: const Icon(Icons.add),
        label: const Text('New Meeting'),
      ),
    );
  }

  Widget _buildBody(MeetingsState state) {
    if (state.isLoading && state.meetings.isEmpty) {
      return _buildLoadingState();
    } else if (state.error != null) {
      return _buildErrorState(state.error!);
    } else {
      return _buildLoadedState(state.meetings, state);
    }
  }

  Widget _buildLoadingState() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 6,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: SkeletonLoader(
          width: double.infinity,
          height: 180,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  Widget _buildLoadedState(List<dynamic> meetings, MeetingsState state) {
    if (meetings.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: meetings.length + (state.hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == meetings.length) {
          return state.isLoadingMore
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(),
                  ),
                )
              : const SizedBox.shrink();
        }

        final meeting = meetings[index];
        return MeetingCard3D(
          meeting: meeting,
          onTap: () => _navigateToMeetingDetails(meeting.id),
          onEdit: () => _editMeeting(meeting),
          onDelete: () => _deleteMeeting(meeting),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.meeting_room_outlined,
            size: 80,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            'No meetings yet',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first meeting to get started',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _createMeeting,
            icon: const Icon(Icons.add),
            label: const Text('Create Meeting'),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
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
            'Something went wrong',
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
            onPressed: () =>
                ref.read(meetingsProvider.notifier).loadMeetings(refresh: true),
            icon: const Icon(Icons.refresh),
            label: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  void _showFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => const MeetingsFiltersSheet(),
    );
  }

  void _showSearch() {
    // Navigate to search page or show search delegate
  }

  void _createMeeting() {
    Navigator.of(context).pushNamed('/meetings/create');
  }

  void _navigateToMeetingDetails(String meetingId) {
    Navigator.of(context).pushNamed('/meetings/$meetingId');
  }

  void _editMeeting(dynamic meeting) {
    Navigator.of(context).pushNamed('/meetings/${meeting.id}/edit');
  }

  void _deleteMeeting(dynamic meeting) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Meeting'),
        content: Text('Are you sure you want to delete "${meeting.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(meetingsProvider.notifier).deleteMeeting(meeting.id);
      // Handle result if needed
    }
  }
}
