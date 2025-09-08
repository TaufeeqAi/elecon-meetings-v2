// export_service.dart
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:excel/excel.dart';
import 'package:elecon_meetings/features/analytics/data/models/analytics_data.dart';

class ExportService {
  static final ExportService _instance = ExportService._internal();
  factory ExportService() => _instance;
  ExportService._internal();

  Future<String> exportToPDF({
    required List<AnalyticsData> analytics,
    required List<MetricsModel> metrics,
    required String title,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Text(
              title,
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
          pw.SizedBox(height: 20),

          // KPI Section
          pw.Text(
            'Key Performance Indicators',
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 10),

          ...metrics.map((metric) => pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 10),
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0xFFE0E0E0)),
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      metric.name,
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text('Current: ${metric.currentValue} ${metric.unit}'),
                    pw.Text('Previous: ${metric.previousValue} ${metric.unit}'),
                    pw.Text(
                        'Change: ${metric.changePercentage.toStringAsFixed(1)}%'),
                  ],
                ),
              )),

          pw.SizedBox(height: 20),

          // Analytics Section
          pw.Text(
            'Analytics Data',
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 10),

          ...analytics.map((analytic) => pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 15),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      analytic.title,
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Table(
                      border: pw.TableBorder.all(),
                      children: [
                        pw.TableRow(
                          decoration: const pw.BoxDecoration(
                            color: PdfColor.fromInt(0xFFF5F5F5),
                          ),
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text('Label',
                                  style: pw.TextStyle(
                                      fontWeight: pw.FontWeight.bold)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text('Value',
                                  style: pw.TextStyle(
                                      fontWeight: pw.FontWeight.bold)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text('Date',
                                  style: pw.TextStyle(
                                      fontWeight: pw.FontWeight.bold)),
                            ),
                          ],
                        ),
                        ...analytic.data.map((point) => pw.TableRow(
                              children: [
                                pw.Padding(
                                  padding: const pw.EdgeInsets.all(8),
                                  child: pw.Text(point.label),
                                ),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.all(8),
                                  child: pw.Text(point.value.toString()),
                                ),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.all(8),
                                  child: pw.Text(_formatDate(point.timestamp)),
                                ),
                              ],
                            )),
                      ],
                    ),
                  ],
                ),
              )),
        ],
      ),
    );

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/analytics_report.pdf');
    await file.writeAsBytes(await pdf.save());

    return file.path;
  }

  Future<String> exportToExcel({
    required List<AnalyticsData> analytics,
    required List<MetricsModel> metrics,
    required String title,
  }) async {
    final excel = Excel.createExcel();

    // Remove default sheet
    excel.delete('Sheet1');

    // Create KPI sheet
    final kpiSheet = excel['KPIs'];
    kpiSheet.cell(CellIndex.indexByString('A1')).value = 'Metric Name';
    kpiSheet.cell(CellIndex.indexByString('B1')).value = 'Current Value';
    kpiSheet.cell(CellIndex.indexByString('C1')).value = 'Previous Value';
    kpiSheet.cell(CellIndex.indexByString('D1')).value = 'Unit';
    kpiSheet.cell(CellIndex.indexByString('E1')).value = 'Change %';
    kpiSheet.cell(CellIndex.indexByString('F1')).value = 'Trend';

    for (int i = 0; i < metrics.length; i++) {
      final metric = metrics[i];
      final rowIndex = i + 2;

      kpiSheet.cell(CellIndex.indexByString('A$rowIndex')).value = metric.name;
      kpiSheet.cell(CellIndex.indexByString('B$rowIndex')).value = metric.currentValue;
      kpiSheet.cell(CellIndex.indexByString('C$rowIndex')).value = metric.previousValue;
      kpiSheet.cell(CellIndex.indexByString('D$rowIndex')).value = metric.unit;
      kpiSheet.cell(CellIndex.indexByString('E$rowIndex')).value = metric.changePercentage;
      kpiSheet.cell(CellIndex.indexByString('F$rowIndex')).value = metric.trend.toString().split('.').last;
    }

    // Create Analytics sheet
    for (int i = 0; i < analytics.length; i++) {
      final analytic = analytics[i];
      final sheetName = 'Analytics_${i + 1}';
      final sheet = excel[sheetName];

      sheet.cell(CellIndex.indexByString('A1')).value = 'Label';
      sheet.cell(CellIndex.indexByString('B1')).value = 'Value';
      sheet.cell(CellIndex.indexByString('C1')).value = 'Timestamp';
      sheet.cell(CellIndex.indexByString('D1')).value = 'Category';

      for (int j = 0; j < analytic.data.length; j++) {
        final point = analytic.data[j];
        final rowIndex = j + 2;

        sheet.cell(CellIndex.indexByString('A$rowIndex')).value = point.label;
        sheet.cell(CellIndex.indexByString('B$rowIndex')).value = point.value;
        sheet.cell(CellIndex.indexByString('C$rowIndex')).value = _formatDate(point.timestamp);
        sheet.cell(CellIndex.indexByString('D$rowIndex')).value = point.category ?? '';
      }
    }

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/analytics_data.xlsx');
    final bytes = excel.save();

    if (bytes != null) {
      await file.writeAsBytes(bytes);
    }

    return file.path;
  }

  Future<String> exportToCSV({
    required List<AnalyticsData> analytics,
    required String fileName,
  }) async {
    final buffer = StringBuffer();

    // Write header
    buffer.writeln('Title,Label,Value,Timestamp,Category');

    // Write data
    for (final analytic in analytics) {
      for (final point in analytic.data) {
        buffer.writeln([
          _escapeCsvField(analytic.title),
          _escapeCsvField(point.label),
          point.value.toString(),
          _formatDate(point.timestamp),
          _escapeCsvField(point.category ?? ''),
        ].join(','));
      }
    }

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$fileName.csv');
    await file.writeAsString(buffer.toString());

    return file.path;
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _escapeCsvField(String field) {
    if (field.contains(',') || field.contains('"') || field.contains('\n')) {
      return '"${field.replaceAll('"', '""')}"';
    }
    return field;
  }
}
