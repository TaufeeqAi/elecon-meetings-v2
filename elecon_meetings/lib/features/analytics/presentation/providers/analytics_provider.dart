// analytics_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:elecon_meetings/features/analytics/data/models/analytics_data.dart';
import 'package:elecon_meetings/features/analytics/data/models/timeline_event.dart';
import 'package:elecon_meetings/features/analytics/data/models/date_range.dart';

// Abstract base class for AnalyticsState
abstract class AnalyticsState {
  const AnalyticsState._();

  // Factory constructors for different states
  factory AnalyticsState.initial() = _Initial;
  factory AnalyticsState.loading() = _Loading;
  factory AnalyticsState.loaded({
    required List<AnalyticsData> analytics,
    required List<MetricsModel> metrics,
    List<InsightEntity>? insights,
  }) = _Loaded;
  factory AnalyticsState.error({required String message}) = _Error;

  // Method for pattern matching
  T maybeWhen<T>({
    T Function()? initial,
    T Function()? loading,
    T Function(List<AnalyticsData> analytics, List<MetricsModel> metrics, List<InsightEntity>? insights)? loaded,
    T Function(String message)? error,
    required T Function() orElse,
  });
}

class _Initial extends AnalyticsState {
  _Initial() : super._();

  @override
  T maybeWhen<T>({
    T Function()? initial,
    T Function()? loading,
    T Function(List<AnalyticsData> analytics, List<MetricsModel> metrics, List<InsightEntity>? insights)? loaded,
    T Function(String message)? error,
    required T Function() orElse,
  }) {
    return initial != null ? initial() : orElse();
  }
}

class _Loading extends AnalyticsState {
  _Loading() : super._();

  @override
  T maybeWhen<T>({
    T Function()? initial,
    T Function()? loading,
    T Function(List<AnalyticsData> analytics, List<MetricsModel> metrics, List<InsightEntity>? insights)? loaded,
    T Function(String message)? error,
    required T Function() orElse,
  }) {
    return loading != null ? loading() : orElse();
  }
}

class _Loaded extends AnalyticsState {
  final List<AnalyticsData> analytics;
  final List<MetricsModel> metrics;
  final List<InsightEntity>? insights;

  _Loaded({
    required this.analytics,
    required this.metrics,
    this.insights,
  }) : super._();

  @override
  T maybeWhen<T>({
    T Function()? initial,
    T Function()? loading,
    T Function(List<AnalyticsData> analytics, List<MetricsModel> metrics, List<InsightEntity>? insights)? loaded,
    T Function(String message)? error,
    required T Function() orElse,
  }) {
    return loaded != null ? loaded(analytics, metrics, insights) : orElse();
  }
}

class _Error extends AnalyticsState {
  final String message;

  _Error({required this.message}) : super._();

  @override
  T maybeWhen<T>({
    T Function()? initial,
    T Function()? loading,
    T Function(List<AnalyticsData> analytics, List<MetricsModel> metrics, List<InsightEntity>? insights)? loaded,
    T Function(String message)? error,
    required T Function() orElse,
  }) {
    return error != null ? error(message) : orElse();
  }
}

class AnalyticsNotifier extends StateNotifier<AnalyticsState> {
  AnalyticsNotifier() : super(AnalyticsState.initial());

  Future<void> loadAnalytics({
    required DateRange dateRange,
    String? userId,
    List<String>? filters,
  }) async {
    state = AnalyticsState.loading();

    try {
      // TODO: Implement analytics loading
      // For now, just return empty lists
      state = AnalyticsState.loaded(
        analytics: [],
        metrics: [],
        insights: [],
      );
    } catch (e) {
      state = AnalyticsState.error(message: e.toString());
    }
  }

  void refreshAnalytics() {
    // Trigger refresh with current parameters
    state.maybeWhen(
      loaded: (analytics, metrics, insights) {
        // Re-load with same parameters
        loadAnalytics(dateRange: DateRange.lastMonth());
      },
      orElse: () {
        loadAnalytics(dateRange: DateRange.lastMonth());
      },
    );
  }
}

final analyticsProvider =
    StateNotifierProvider<AnalyticsNotifier, AnalyticsState>((ref) {
  return AnalyticsNotifier();
});
