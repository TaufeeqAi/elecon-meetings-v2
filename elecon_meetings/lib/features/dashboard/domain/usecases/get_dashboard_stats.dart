// lib/features/dashboard/domain/usecases/get_dashboard_stats.dart

import '../entities/dashboard_data.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardStats {
  final DashboardRepository _repository;

  const GetDashboardStats(this._repository);

  Future<DashboardData> call() async {
    try {
      return await _repository.getDashboardStats();
    } catch (e) {
      throw DashboardException('Failed to fetch dashboard stats: $e');
    }
  }
}

class GetRecentMeetings {
  final DashboardRepository _repository;

  const GetRecentMeetings(this._repository);

  Future<List<ActivityEntity>> call({int limit = 10}) async {
    try {
      return await _repository.getRecentActivity(limit: limit);
    } catch (e) {
      throw DashboardException('Failed to fetch recent meetings: $e');
    }
  }
}

class DashboardException implements Exception {
  final String message;
  const DashboardException(this.message);

  @override
  String toString() => 'DashboardException: $message';
}
