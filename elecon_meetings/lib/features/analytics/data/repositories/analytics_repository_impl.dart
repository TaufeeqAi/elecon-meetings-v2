// analytics_repository_impl.dart
import 'package:dartz/dartz.dart';
import 'package:elecon_meetings/core/error/exceptions.dart';
import 'package:elecon_meetings/core/error/failures.dart';
import 'package:elecon_meetings/core/network/network_info.dart';
import 'package:elecon_meetings/features/analytics/domain/repositories/analytics_repository.dart';
import 'package:elecon_meetings/features/analytics/data/datasources/analytics_remote_datasource.dart';
import 'package:elecon_meetings/features/analytics/data/datasources/analytics_local_datasource.dart';
import 'package:elecon_meetings/features/analytics/domain/entities/analytics_entity.dart';
import 'package:elecon_meetings/features/analytics/data/models/analytics_data.dart';
import 'package:elecon_meetings/features/analytics/data/models/report_entity.dart';
import 'package:elecon_meetings/features/analytics/data/models/timeline_event.dart';
import 'package:elecon_meetings/features/analytics/data/models/date_range.dart';

class AnalyticsRepositoryImpl implements AnalyticsRepository {
  final AnalyticsRemoteDataSource remoteDataSource;
  final AnalyticsLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  AnalyticsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<AnalyticsEntity>>> getMeetingAnalytics({
    required DateRange dateRange,
    List<String>? filters,
  }) async {
    try {
      if (await networkInfo.isConnected) {
        final remoteData = await remoteDataSource.getMeetingAnalytics(
          dateRange: dateRange,
          filters: filters,
        );

        // Cache the data locally
        await localDataSource.cacheAnalyticsData(remoteData);

        // Convert AnalyticsData to AnalyticsEntity
        final convertedData = remoteData.map((data) => AnalyticsEntity(
          id: data.id,
          title: data.title,
          dataPoints: data.data.map((point) => DataPoint(
            label: point.label,
            value: point.value,
            timestamp: point.timestamp,
            category: point.category,
          )).toList(),
          createdAt: data.createdAt,
          type: data.type,
          metadata: data.metadata,
        )).toList();

        return Right(convertedData);
      } else {
        final localData = await localDataSource.getCachedAnalyticsData(
          dateRange: dateRange,
        );
        
        // Convert AnalyticsData to AnalyticsEntity
        final convertedData = localData.map((data) => AnalyticsEntity(
          id: data.id,
          title: data.title,
          dataPoints: data.data.map((point) => DataPoint(
            label: point.label,
            value: point.value,
            timestamp: point.timestamp,
            category: point.category,
          )).toList(),
          createdAt: data.createdAt,
          type: data.type,
          metadata: data.metadata,
        )).toList();

        return Right(convertedData);
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: null));
    }
  }

  @override
  Future<Either<Failure, List<MetricsModel>>> getPerformanceMetrics({
    required String userId,
    required DateRange dateRange,
  }) async {
    try {
      if (await networkInfo.isConnected) {
        final remoteData = await remoteDataSource.getPerformanceMetrics(
          userId: userId,
          dateRange: dateRange,
        );

        await localDataSource.cacheMetrics(remoteData);

        return Right(remoteData);
      } else {
        final localData = await localDataSource.getCachedMetrics(userId);
        return Right(localData);
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: null));
    }
  }

  @override
  Future<Either<Failure, ReportEntity>> generateReport({
    required ReportType type,
    required ReportConfig config,
  }) async {
    try {
      final reportData = await remoteDataSource.generateReport(
        type: type,
        config: config,
      );
      return Right(reportData);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, List<InsightEntity>>> getInsights({
    required String userId,
    required AnalyticsType type,
  }) async {
    try {
      final insights = await remoteDataSource.getInsights(
        userId: userId,
        type: type,
      );
      return Right(insights);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, bool>> exportData({
    required String format,
    required List<String> dataIds,
    required String destination,
  }) async {
    try {
      final success = await remoteDataSource.exportData(
        format: format,
        dataIds: dataIds,
        destination: destination,
      );
      return Right(success);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    }
  }
}
