// lib/features/dashboard/presentation/providers/dashboard_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/dashboard_data.dart';
import '../../domain/usecases/get_dashboard_stats.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../../../../core/network/providers/api_client_provider.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return DashboardRepositoryImpl(apiClient);
});

final dashboardStatsProvider =
    StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
  final getDashboardStats = ref.watch(getDashboardStatsProvider);
  final getRecentMeetings = ref.watch(getRecentMeetingsProvider);
  return DashboardNotifier(getDashboardStats, getRecentMeetings);
});

final getDashboardStatsProvider = Provider<GetDashboardStats>((ref) {
  final repository = ref.watch(dashboardRepositoryProvider);
  return GetDashboardStats(repository);
});

final getRecentMeetingsProvider = Provider<GetRecentMeetings>((ref) {
  final repository = ref.watch(dashboardRepositoryProvider);
  return GetRecentMeetings(repository);
});

class DashboardNotifier extends StateNotifier<DashboardState> {
  final GetDashboardStats _getDashboardStats;
  final GetRecentMeetings _getRecentMeetings;

  DashboardNotifier(this._getDashboardStats, this._getRecentMeetings)
      : super(const DashboardState.initial());

  Future<void> loadDashboard() async {
    if (state.isLoading) return;

    state = const DashboardState.loading();

    try {
      final dashboardData = await _getDashboardStats();
      state = DashboardState.loaded(dashboardData);
    } catch (e) {
      state = DashboardState.error(e.toString());
    }
  }

  Future<void> refreshDashboard() async {
    try {
      final dashboardData = await _getDashboardStats();
      state = DashboardState.loaded(dashboardData);
    } catch (e) {
      // Keep current state on refresh error
      if (state is DashboardLoaded) {
        // Could show a snackbar here
      } else {
        state = DashboardState.error(e.toString());
      }
    }
  }

  Future<void> loadMoreActivity() async {
    if (state is DashboardLoaded) {
      final currentState = state as DashboardLoaded;
      try {
        final moreActivity = await _getRecentMeetings(
          limit: currentState.data.recentActivity.length + 10,
        );
        final updatedData = currentState.data.copyWith(
          recentActivity: moreActivity,
        );
        state = DashboardState.loaded(updatedData);
      } catch (e) {
        // Silently fail for additional data
      }
    }
  }
}

sealed class DashboardState {
  const DashboardState();

  const factory DashboardState.initial() = DashboardInitial;
  const factory DashboardState.loading() = DashboardLoading;
  const factory DashboardState.loaded(DashboardData data) = DashboardLoaded;
  const factory DashboardState.error(String message) = DashboardError;

  bool get isLoading => this is DashboardLoading;
  bool get isLoaded => this is DashboardLoaded;
  bool get hasError => this is DashboardError;
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardLoaded extends DashboardState {
  final DashboardData data;
  const DashboardLoaded(this.data);
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);
}
