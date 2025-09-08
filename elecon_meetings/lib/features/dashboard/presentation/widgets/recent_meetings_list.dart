// lib/features/dashboard/presentation/widgets/recent_meetings_list.dart

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../domain/entities/dashboard_data.dart';
import '../../../../shared/widgets/animations/fade_in_animation.dart';
import '../../../../shared/widgets/loaders/skeleton_loader.dart';
import '../../../../core/constant/dimensions.dart';
import '../../../../core/utils/extensions/datetime_extensions.dart';

class RecentMeetingsList extends HookWidget {
  final List<ActivityEntity> activities;
  final bool isLoading;
  final VoidCallback? onLoadMore;

  const RecentMeetingsList({
    super.key,
    required this.activities,
    this.isLoading = false,
    this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
    final scrollController = useScrollController();

    useEffect(() {
      void onScroll() {
        if (scrollController.position.pixels ==
            scrollController.position.maxScrollExtent) {
          onLoadMore?.call();
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);

    if (isLoading && activities.isEmpty) {
      return _buildLoadingList();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(context),
        SizedBox(height: AppDimensions.paddingMedium),
        Expanded(
          child: ListView.separated(
            controller: scrollController,
            itemCount: activities.length + (isLoading ? 1 : 0),
            separatorBuilder: (context, index) =>
                SizedBox(height: AppDimensions.paddingSmall),
            itemBuilder: (context, index) {
              if (index >= activities.length) {
                return const SkeletonLoader(width: double.infinity, height: 80);
              }

              return FadeInAnimation(
                delay: Duration(milliseconds: index * 50),
                child: _buildActivityItem(context, activities[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Recent Activity',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        TextButton(
          onPressed: () => _navigateToAllActivity(),
          child: const Text('View All'),
        ),
      ],
    );
  }

  Widget _buildLoadingList() {
    return Column(
      children: List.generate(
        5,
        (index) => Padding(
          padding: EdgeInsets.only(bottom: AppDimensions.paddingSmall),
          child: const SkeletonLoader(width: double.infinity, height: 80),
        ),
      ),
    );
  }

  Widget _buildActivityItem(BuildContext context, ActivityEntity activity) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: _buildActivityIcon(activity.type),
        title: Text(
          activity.title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (activity.description != null) ...[
              Text(activity.description!),
              const SizedBox(height: 4),
            ],
            Row(
              children: [
                Text(
                  activity.timestamp.timeAgo,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (activity.status != null) ...[
                  const SizedBox(width: 8),
                  _buildStatusChip(activity.status!),
                ],
              ],
            ),
          ],
        ),
        trailing: IconButton(
          onPressed: () => _onActivityTap(activity),
          icon: const Icon(Icons.arrow_forward_ios, size: 16),
        ),
      ),
    );
  }

  Widget _buildActivityIcon(String type) {
    IconData icon;
    Color color;

    switch (type.toLowerCase()) {
      case 'meeting':
        icon = Icons.video_call;
        color = Colors.blue;
        break;
      case 'upload':
        icon = Icons.upload;
        color = Colors.green;
        break;
      case 'processing':
        icon = Icons.sync;
        color = Colors.orange;
        break;
      case 'completed':
        icon = Icons.check_circle;
        color = Colors.green;
        break;
      default:
        icon = Icons.info;
        color = Colors.grey;
    }

    return CircleAvatar(
      backgroundColor: color.withValues(alpha: 0.1),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    switch (status.toLowerCase()) {
      case 'completed':
        color = Colors.green;
        break;
      case 'processing':
        color = Colors.orange;
        break;
      case 'pending':
        color = Colors.blue;
        break;
      case 'error':
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _navigateToAllActivity() {
    // Navigate to full activity page
  }

  void _onActivityTap(ActivityEntity activity) {
    // Navigate to activity details
  }
}
