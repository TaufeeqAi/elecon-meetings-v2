// lib/features/dashboard/data/repositories/dashboard_repository_impl.dart

import '../../domain/entities/dashboard_data.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../models/dashboard_stats.dart';
import '../models/quick_actions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/error/exceptions.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final ApiClient _apiClient;

  const DashboardRepositoryImpl(this._apiClient);

  @override
  Future<DashboardData> getDashboardStats() async {
    try {
      final response = await _apiClient.get('/dashboard/stats');
      final stats = DashboardStats.fromJson(response.data);
      return _mapToEntity(stats);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw const ServerException(message: 'Failed to fetch dashboard stats');
    }
  }

  @override
  Future<List<ActivityEntity>> getRecentActivity({int limit = 10}) async {
    try {
      final response = await _apiClient.get(
        '/dashboard/activity',
        queryParameters: {'limit': limit},
      );
      final activities = (response.data['activities'] as List)
          .map((json) => MeetingActivity.fromJson(json as Map<String, dynamic>))
          .toList();
      return activities.map(_mapActivityToEntity).toList();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw const ServerException(message: 'Failed to fetch recent activity');
    }
  }

  @override
  Future<List<QuickAction>> getQuickActions() async {
    try {
      final response = await _apiClient.get('/dashboard/quick-actions');
      final actions = (response.data['actions'] as List)
          .map((json) => QuickActionItem.fromJson(json as Map<String, dynamic>))
          .toList();
      return actions.map(_mapQuickActionToEntity).toList();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw const ServerException(message: 'Failed to fetch quick actions');
    }
  }

  @override
  Stream<DashboardData> watchDashboardStats() async* {
    while (true) {
      try {
        yield await getDashboardStats();
        await Future.delayed(const Duration(seconds: 30));
      } catch (e) {
        yield const DashboardData();
        await Future.delayed(const Duration(seconds: 60));
      }
    }
  }

  DashboardData _mapToEntity(DashboardStats stats) {
    return DashboardData(
      totalMeetings: stats.totalMeetings,
      pendingMeetings: stats.pendingMeetings,
      completedMeetings: stats.completedMeetings,
      actionItems: stats.actionItems,
      averageDuration: stats.averageDuration,
      participantsCount: stats.participantsCount,
      recentActivity: stats.recentActivity.map(_mapActivityToEntity).toList(),
      quickActions: stats.quickActions.map(_mapQuickActionToEntity).toList(),
      lastUpdated: stats.lastUpdated,
    );
  }

  ActivityEntity _mapActivityToEntity(MeetingActivity activity) {
    return ActivityEntity(
      id: activity.id,
      title: activity.title,
      type: activity.type,
      timestamp: activity.timestamp,
      description: activity.description,
      status: activity.status,
    );
  }

  QuickAction _mapQuickActionToEntity(QuickActionItem action) {
    return QuickAction(
      id: action.id,
      title: action.title,
      icon: action.icon,
      route: action.route,
      isEnabled: action.isEnabled,
      description: action.description,
      badgeCount: action.badgeCount,
    );
  }
}
