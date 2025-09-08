// datasources/analytics_remote_datasource.dart
import 'package:elecon_meetings/features/analytics/data/models/analytics_data.dart';
import 'package:elecon_meetings/features/analytics/data/models/date_range.dart';
import 'package:elecon_meetings/features/analytics/data/models/report_entity.dart';
import 'package:elecon_meetings/features/analytics/data/models/timeline_event.dart';
import 'package:elecon_meetings/core/network/api_client.dart';
import 'package:elecon_meetings/core/error/exceptions.dart';

abstract class AnalyticsRemoteDataSource {
  Future<List<AnalyticsData>> getMeetingAnalytics({
    required DateRange dateRange,
    List<String>? filters,
  });

  Future<List<MetricsModel>> getPerformanceMetrics({
    required String userId,
    required DateRange dateRange,
  });

  Future<ReportEntity> generateReport({
    required ReportType type,
    required ReportConfig config,
  });

  Future<List<InsightEntity>> getInsights({
    required String userId,
    required AnalyticsType type,
  });

  Future<bool> exportData({
    required String format,
    required List<String> dataIds,
    required String destination,
  });
}

class AnalyticsRemoteDataSourceImpl implements AnalyticsRemoteDataSource {
  final ApiClient apiClient;

  AnalyticsRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<AnalyticsData>> getMeetingAnalytics({
    required DateRange dateRange,
    List<String>? filters,
  }) async {
    final response =
        await apiClient.get('/analytics/meetings', queryParameters: {
      'start_date': dateRange.start.toIso8601String(),
      'end_date': dateRange.end.toIso8601String(),
      if (filters != null) 'filters': filters.join(','),
    });

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data['data'] as List<dynamic>;
      return data
          .map((json) => AnalyticsData.fromJson(json as Map<String, dynamic>))
          .toList()
          .cast<AnalyticsData>();
    } else {
      throw ServerException(
          message: 'Failed to get meeting analytics',
          statusCode: response.statusCode);
    }
  }

  @override
  Future<List<MetricsModel>> getPerformanceMetrics({
    required String userId,
    required DateRange dateRange,
  }) async {
    final response =
        await apiClient.get('/analytics/metrics/$userId', queryParameters: {
      'start_date': dateRange.start.toIso8601String(),
      'end_date': dateRange.end.toIso8601String(),
    });

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data['data'] as List<dynamic>;
      return data
          .map((json) => MetricsModel.fromJson(json as Map<String, dynamic>))
          .toList()
          .cast<MetricsModel>();
    } else {
      throw ServerException(
          message: 'Failed to get performance metrics',
          statusCode: response.statusCode);
    }
  }

  @override
  Future<ReportEntity> generateReport({
    required ReportType type,
    required ReportConfig config,
  }) async {
    final response = await apiClient.post('/analytics/reports', data: {
      'type': type.toString().split('.').last,
      'config': config.toJson(),
    });

    if (response.statusCode == 200) {
      return ReportEntity.fromJson(response.data['data'] as Map<String, dynamic>);
    } else {
      throw ServerException(
          message: 'Failed to generate report', statusCode: response.statusCode);
    }
  }

  @override
  Future<List<InsightEntity>> getInsights({
    required String userId,
    required AnalyticsType type,
  }) async {
    final response =
        await apiClient.get('/analytics/insights/$userId', queryParameters: {
      'type': type.toString().split('.').last,
    });

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data['data'] as List<dynamic>;
      return data
          .map((json) => InsightEntity.fromJson(json as Map<String, dynamic>))
          .toList()
          .cast<InsightEntity>();
    } else {
      throw ServerException(
          message: 'Failed to get insights', statusCode: response.statusCode);
    }
  }

  @override
  Future<bool> exportData({
    required String format,
    required List<String> dataIds,
    required String destination,
  }) async {
    final response = await apiClient.post('/analytics/export', data: {
      'format': format,
      'data_ids': dataIds,
      'destination': destination,
    });

    return response.statusCode == 200;
  }
}
