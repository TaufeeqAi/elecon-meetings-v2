// generate_report.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dartz/dartz.dart';
import 'package:elecon_meetings/core/error/failures.dart';
import 'package:elecon_meetings/core/usecases/usecase.dart';
import 'package:elecon_meetings/features/analytics/domain/repositories/analytics_repository.dart';
import 'package:elecon_meetings/features/analytics/data/models/report_entity.dart';

part 'generate_report.freezed.dart';

class GenerateReport implements UseCase<ReportEntity, ReportParams> {
  final AnalyticsRepository repository;

  GenerateReport(this.repository);

  @override
  Future<Either<Failure, ReportEntity>> call(ReportParams params) async {
    return await repository.generateReport(
      type: params.type,
      config: params.config,
    );
  }
}

@freezed
class ReportParams with _$ReportParams {
  const factory ReportParams({
    required ReportType type,
    required ReportConfig config,
  }) = _ReportParams;
}


