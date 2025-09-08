// lib/features/dashboard/presentation/widgets/stats_grid.dart

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../domain/entities/dashboard_data.dart';
import '../../../../shared/widgets/animations/stagger_animation.dart';
import '../../../../shared/widgets/cards/stats_card.dart';
import '../../../../core/constant/dimensions.dart';

class StatsGrid extends HookWidget {
  final DashboardData data;
  final bool isLoading;

  const StatsGrid({
    super.key,
    required this.data,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 800),
    );

    useEffect(() {
      if (!isLoading) {
        animationController.forward();
      }
      return null;
    }, [isLoading]);

    if (isLoading) {
      return _buildLoadingGrid();
    }

    return StaggerAnimation(
      controller: animationController,
      children: [
        _buildStatsCard(
          title: 'Total Meetings',
          value: data.totalMeetings.toString(),
          icon: Icons.video_call,
          color: Colors.blue,
          trend: _calculateTrend(data.totalMeetings, data.totalMeetings),
        ),
        _buildStatsCard(
          title: 'Pending',
          value: data.pendingMeetings.toString(),
          icon: Icons.pending,
          color: Colors.orange,
          trend: _calculateTrend(data.pendingMeetings, data.totalMeetings),
        ),
        _buildStatsCard(
          title: 'Completed',
          value: data.completedMeetings.toString(),
          icon: Icons.check_circle,
          color: Colors.green,
          trend: _calculateTrend(data.completedMeetings, data.totalMeetings),
        ),
        _buildStatsCard(
          title: 'Action Items',
          value: data.actionItems.toString(),
          icon: Icons.assignment,
          color: Colors.purple,
          trend: null,
        ),
        _buildStatsCard(
          title: 'Avg Duration',
          value: '${data.averageDuration.toInt()}m',
          icon: Icons.timer,
          color: Colors.teal,
          trend: null,
        ),
        _buildStatsCard(
          title: 'Participants',
          value: data.participantsCount.toString(),
          icon: Icons.people,
          color: Colors.indigo,
          trend: null,
        ),
      ],
    );
  }

  Widget _buildLoadingGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _getCrossAxisCount(),
        crossAxisSpacing: AppDimensions.paddingMedium,
        mainAxisSpacing: AppDimensions.paddingMedium,
        childAspectRatio: 1.2,
      ),
      itemCount: 6,
      itemBuilder: (context, index) => const StatsCard.loading(),
    );
  }

  Widget _buildStatsCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    double? trend,
  }) {
    return StatsCard(
      title: title,
      value: value,
      icon: icon,
      color: color,
      trend: trend,
      onTap: () => _onStatsCardTap(title),
    );
  }

  int _getCrossAxisCount() {
    // This should be responsive based on screen size
    return 2; // Default for mobile
  }

  double? _calculateTrend(int current, int total) {
    if (total == 0) return null;
    return (current / total) * 100;
  }

  void _onStatsCardTap(String title) {
    // Navigate to detailed view based on card type
  }
}
