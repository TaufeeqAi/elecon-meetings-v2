// lib/features/dashboard/presentation/pages/attendee_dashboard.dart

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/stats_grid.dart';
import '../widgets/recent_meetings_list.dart';
import '../widgets/quick_actions_bar.dart';
import '../widgets/floating_mic_button.dart';
import '../../domain/entities/dashboard_data.dart';
import '../../../../shared/widgets/layouts/responsive_layout.dart';
import '../../../../core/constant/dimensions.dart';

class AttendeeDashboard extends HookConsumerWidget {
  const AttendeeDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardState = ref.watch(dashboardStatsProvider);

    useEffect(() {
      Future.microtask(
          () => ref.read(dashboardStatsProvider.notifier).loadDashboard());
      return null;
    }, []);

    return Scaffold(
      body: SafeArea(
        child: ResponsiveLayout(
          mobile: _buildMobileLayout(context, dashboardState),
          tablet: _buildTabletLayout(context, dashboardState),
          desktop: _buildDesktopLayout(context, dashboardState),
        ),
      ),
      floatingActionButton: const FloatingMicButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildMobileLayout(BuildContext context, DashboardState state) {
    return RefreshIndicator(
      onRefresh: () async {
        // Handle refresh
      },
      child: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: EdgeInsets.all(AppDimensions.paddingMedium),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildQuickActions(state),
                SizedBox(height: AppDimensions.paddingLarge),
                _buildStats(state),
                SizedBox(height: AppDimensions.paddingLarge),
                SizedBox(
                  height: 400,
                  child: _buildRecentActivity(state),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context, DashboardState state) {
    return CustomScrollView(
      slivers: [
        _buildAppBar(context),
        SliverPadding(
          padding: EdgeInsets.all(AppDimensions.paddingLarge),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        _buildStats(state),
                        SizedBox(height: AppDimensions.paddingLarge),
                        _buildQuickActions(state),
                      ],
                    ),
                  ),
                  SizedBox(width: AppDimensions.paddingLarge),
                  Expanded(
                    flex: 1,
                    child: SizedBox(
                      height: 500,
                      child: _buildRecentActivity(state),
                    ),
                  ),
                ],
              ),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context, DashboardState state) {
    return CustomScrollView(
      slivers: [
        _buildAppBar(context),
        SliverPadding(
          padding: EdgeInsets.all(AppDimensions.paddingLarge),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        _buildStats(state),
                        SizedBox(height: AppDimensions.paddingLarge),
                        _buildQuickActions(state),
                      ],
                    ),
                  ),
                  SizedBox(width: AppDimensions.paddingLarge),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 600,
                      child: _buildRecentActivity(state),
                    ),
                  ),
                ],
              ),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: const Text('Dashboard'),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.secondary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStats(DashboardState state) {
    return switch (state) {
      DashboardLoaded(:final data) => StatsGrid(data: data),
      DashboardLoading() => const StatsGrid(
          data: DashboardData(),
          isLoading: true,
        ),
      DashboardError() => _buildErrorWidget('Failed to load stats'),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildQuickActions(DashboardState state) {
    return switch (state) {
      DashboardLoaded(:final data) =>
        QuickActionsBar(actions: data.quickActions),
      DashboardLoading() => const QuickActionsBar(
          actions: [],
          isLoading: true,
        ),
      DashboardError() => _buildErrorWidget('Failed to load actions'),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildRecentActivity(DashboardState state) {
    return switch (state) {
      DashboardLoaded(:final data) => RecentMeetingsList(
          activities: data.recentActivity,
        ),
      DashboardLoading() => const RecentMeetingsList(
          activities: [],
          isLoading: true,
        ),
      DashboardError() => _buildErrorWidget('Failed to load activity'),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildErrorWidget(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text(message),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // Retry loading
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
