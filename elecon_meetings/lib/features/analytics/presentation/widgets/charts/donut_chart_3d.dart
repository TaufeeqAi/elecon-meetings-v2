// donut_chart_3d.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'dart:math' as math;
import 'package:elecon_meetings/features/analytics/data/models/chart_data.dart';

class DonutChart3D extends HookWidget {
  final List<ChartDataPoint> data;
  final String title;
  final String? subtitle;
  final List<Color> colors;
  final bool showLegend;
  final bool animated;
  final double centerSpaceRadius;
  final Function(int index, ChartDataPoint data)? onSectionTap;

  const DonutChart3D({
    super.key,
    required this.data,
    required this.title,
    this.subtitle,
    required this.colors,
    this.showLegend = true,
    this.animated = true,
    this.centerSpaceRadius = 60,
    this.onSectionTap,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 1500),
    );
    final animation = useAnimation(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOutCubic),
    );
    final selectedIndex = useState<int>(-1);
    final rotationAnimation = useAnimationController(
      duration: const Duration(seconds: 20),
    );

    useEffect(() {
      if (animated) {
        animationController.forward();
        rotationAnimation.repeat();
      }
      return rotationAnimation.dispose;
    }, []);

    if (data.isEmpty) {
      return _buildEmptyChart(context);
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).hintColor,
                  ),
            ),
          ],
          const SizedBox(height: 16),
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: rotationAnimation,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: rotationAnimation.value * 2 * math.pi,
                      child: child,
                    );
                  },
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: centerSpaceRadius,
                      sections: _buildSections(context, animation, selectedIndex.value),
                      pieTouchData: PieTouchData(
                        touchCallback: (FlTouchEvent event, pieTouchResponse) {
                          if (!event.isInterestedForInteractions ||
                              pieTouchResponse == null ||
                              pieTouchResponse.touchedSection == null) {
                            selectedIndex.value = -1;
                            return;
                          }
                          selectedIndex.value =
                              pieTouchResponse.touchedSection!.touchedSectionIndex;
                        },
                      ),
                    ),
                  ),
                ),
                if (centerSpaceRadius > 0)
                  Center(
                    child: Container(
                      width: centerSpaceRadius * 2,
                      height: centerSpaceRadius * 2,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Theme.of(context).canvasColor,
                            colors.first.withValues(alpha: 0.1),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.analytics,
                            color: colors.first,
                            size: 24,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${data.length}',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: colors.first,
                                ),
                          ),
                          Text(
                            'Items',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context).hintColor,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (showLegend) ...[
            const SizedBox(height: 16),
            _buildLegend(context),
          ],
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildSections(BuildContext context, double animationValue, int selectedIndex) {
    // final total = data.fold<double>(0, (sum, item) => sum + item.value);
    
    return List.generate(data.length, (i) {
      final item = data[i];
      // final percentage = (item.value / total) * 100;
      final isSelected = i == selectedIndex;
      final radius = isSelected ? 50.0 : 40.0;

      return PieChartSectionData(
        value: item.value * animationValue,
        color: colors[i % colors.length],
        radius: radius,
        showTitle: false,
        borderSide: isSelected
            ? BorderSide(
                color: Theme.of(context).primaryColor,
                width: 3,
              )
            : BorderSide.none,
      );
    });
  }

  Widget _buildLegend(BuildContext context) {
    // final total = data.fold<double>(0, (sum, item) => sum + item.value);
    
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: List.generate(data.length, (i) {
        final item = data[i];
        // We're calculating percentage but not using it, which causes a warning
        // final percentage = (item.value / total) * 100;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: colors[i % colors.length],
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              item.label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(width: 4),
            Text(
              '${((item.value / data.fold<double>(0, (sum, item) => sum + item.value)) * 100).toStringAsFixed(1)}%',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).hintColor,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildEmptyChart(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).hintColor,
                  ),
            ),
          ],
          const SizedBox(height: 16),
          AspectRatio(
            aspectRatio: 1,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.pie_chart,
                    size: 48,
                    color: Theme.of(context).disabledColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No data available',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).hintColor,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}