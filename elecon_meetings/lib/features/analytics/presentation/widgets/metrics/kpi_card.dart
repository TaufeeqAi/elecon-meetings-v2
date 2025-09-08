// kpi_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

enum MetricTrend {
  increasing,
  decreasing,
  stable,
  volatile,
}

class KPICard extends HookWidget {
  final String title;
  final String value;
  final String unit;
  final String? subtitle;
  final double? changePercentage;
  final MetricTrend trend;
  final Color primaryColor;
  final IconData icon;
  final VoidCallback? onTap;
  final List<double>? sparklineData;

  const KPICard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    this.subtitle,
    this.changePercentage,
    required this.trend,
    required this.primaryColor,
    required this.icon,
    this.onTap,
    this.sparklineData,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 1200),
    );
    final scaleAnimation = useAnimation(
      Tween<double>(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(parent: animationController, curve: Curves.elasticOut),
      ),
    );
    final valueAnimation = useAnimation(
      Tween<double>(begin: 0, end: double.tryParse(value) ?? 0).animate(
        CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
      ),
    );

    useEffect(() {
      animationController.forward();
      return null;
    }, []);

    Color getTrendColor() {
      switch (trend) {
        case MetricTrend.increasing:
          return Colors.green;
        case MetricTrend.decreasing:
          return Colors.red;
        case MetricTrend.stable:
          return Colors.blue;
        case MetricTrend.volatile:
          return Colors.orange;
      }
    }

    IconData getTrendIcon() {
      switch (trend) {
        case MetricTrend.increasing:
          return Icons.trending_up;
        case MetricTrend.decreasing:
          return Icons.trending_down;
        case MetricTrend.stable:
          return Icons.trending_flat;
        case MetricTrend.volatile:
          return Icons.show_chart;
      }
    }

    return Transform.scale(
      scale: scaleAnimation,
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          elevation: 8,
          shadowColor: primaryColor.withValues(alpha: 0.3),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  primaryColor.withValues(alpha: 0.05),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        icon,
                        color: primaryColor,
                        size: 24,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: getTrendColor().withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            getTrendIcon(),
                            color: getTrendColor(),
                            size: 16,
                          ),
                          if (changePercentage != null) ...[
                            const SizedBox(width: 4),
                            Text(
                              '${changePercentage! >= 0 ? '+' : ''}${changePercentage!.toStringAsFixed(1)}%',
                              style: TextStyle(
                                color: getTrendColor(),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).hintColor,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      valueAnimation.toStringAsFixed(0),
                      style:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: primaryColor,
                              ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        unit,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).hintColor,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ),
                  ],
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).hintColor,
                        ),
                  ),
                ],
                if (sparklineData != null) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 40,
                    child: CustomPaint(
                      size: const Size(double.infinity, 40),
                      painter: _SparklinePainter(
                        data: sparklineData!,
                        color: primaryColor,
                        strokeWidth: 2,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final List<double> data;
  final Color color;
  final double strokeWidth;

  _SparklinePainter({
    required this.data,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final maxY = data.reduce((a, b) => a > b ? a : b);
    final minY = data.reduce((a, b) => a < b ? a : b);
    final range = maxY - minY == 0 ? 1 : maxY - minY;

    for (int i = 0; i < data.length; i++) {
      final x = (i / (data.length - 1)) * size.width;
      final y = size.height - ((data[i] - minY) / range) * size.height;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}