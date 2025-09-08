// analytics_entity.dart
import 'package:equatable/equatable.dart';
import 'package:elecon_meetings/features/analytics/data/models/analytics_data.dart';

class AnalyticsEntity extends Equatable {
  final String id;
  final String title;
  final List<DataPoint> dataPoints;
  final DateTime createdAt;
  final AnalyticsType type;
  final Map<String, dynamic> metadata;

  const AnalyticsEntity({
    required this.id,
    required this.title,
    required this.dataPoints,
    required this.createdAt,
    required this.type,
    this.metadata = const {},
  });

  @override
  List<Object?> get props => [id, title, dataPoints, createdAt, type, metadata];
}

class DataPoint extends Equatable {
  final String label;
  final double value;
  final DateTime timestamp;
  final String? category;

  const DataPoint({
    required this.label,
    required this.value,
    required this.timestamp,
    this.category,
  });

  @override
  List<Object?> get props => [label, value, timestamp, category];
}
