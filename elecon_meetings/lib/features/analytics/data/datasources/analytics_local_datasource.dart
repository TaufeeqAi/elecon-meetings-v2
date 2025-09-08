// datasources/analytics_local_datasource.dart
import 'package:elecon_meetings/features/analytics/data/models/analytics_data.dart';
import 'package:elecon_meetings/features/analytics/data/models/date_range.dart';
import 'package:elecon_meetings/core/error/exceptions.dart';
import 'package:elecon_meetings/core/storage/local_storage.dart';

abstract class AnalyticsLocalDataSource {
  Future<List<AnalyticsData>> getCachedAnalyticsData({
    required DateRange dateRange,
  });

  Future<void> cacheAnalyticsData(List<AnalyticsData> analytics);

  Future<List<MetricsModel>> getCachedMetrics(String userId);

  Future<void> cacheMetrics(List<MetricsModel> metrics);

  Future<void> clearCache();
}

class AnalyticsLocalDataSourceImpl implements AnalyticsLocalDataSource {
  final LocalStorage localStorage;

  AnalyticsLocalDataSourceImpl({required this.localStorage});

  static const String _analyticsKey = 'cached_analytics';
  static const String _metricsKey = 'cached_metrics';

  @override
  Future<List<AnalyticsData>> getCachedAnalyticsData({
    required DateRange dateRange,
  }) async {
    final cachedData = localStorage.getObjectList(_analyticsKey);
    if (cachedData != null) {
      final analytics = cachedData
          .map((json) => AnalyticsData.fromJson(json))
          .toList()
          .cast<AnalyticsData>();

      // Filter by date range
      return analytics
          .where((analytic) =>
              analytic.createdAt.isAfter(dateRange.start) &&
              analytic.createdAt.isBefore(dateRange.end))
          .toList();
    }
    throw CacheException(message: 'No cached data found');
  }

  @override
  Future<void> cacheAnalyticsData(List<AnalyticsData> analytics) async {
    final jsonList = analytics.map((analytic) => analytic.toJson()).toList();
    await localStorage.setObjectList(_analyticsKey, jsonList.cast<Map<String, dynamic>>());
  }

  @override
  Future<List<MetricsModel>> getCachedMetrics(String userId) async {
    final cachedData = localStorage.getObjectList('${_metricsKey}_$userId');
    if (cachedData != null) {
      return cachedData
          .map((json) => MetricsModel.fromJson(json))
          .toList()
          .cast<MetricsModel>();
    }
    throw CacheException(message: 'No cached metrics found');
  }

  @override
  Future<void> cacheMetrics(List<MetricsModel> metrics) async {
    // Cache metrics by user ID (assuming first metric contains user info)
    if (metrics.isNotEmpty) {
      final jsonList = metrics.map((metric) => metric.toJson()).toList();
      await localStorage.setObjectList('${_metricsKey}_${metrics.first.id}', jsonList.cast<Map<String, dynamic>>());
    }
  }

  @override
  Future<void> clearCache() async {
    await localStorage.remove(_analyticsKey);
    await localStorage.remove(_metricsKey);
  }
}
