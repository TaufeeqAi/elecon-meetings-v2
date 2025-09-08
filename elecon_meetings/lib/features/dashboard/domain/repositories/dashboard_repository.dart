// lib/features/dashboard/domain/repositories/dashboard_repository.dart

import '../entities/dashboard_data.dart';

abstract class DashboardRepository {
  Future<DashboardData> getDashboardStats();
  Future<List<ActivityEntity>> getRecentActivity({int limit = 10});
  Future<List<QuickAction>> getQuickActions();
  Stream<DashboardData> watchDashboardStats();
}
