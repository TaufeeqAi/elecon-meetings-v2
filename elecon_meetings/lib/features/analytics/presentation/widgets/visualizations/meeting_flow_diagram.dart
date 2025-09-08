// meeting_flow_diagram.dart
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'dart:math' as math;

class MeetingFlowStep {
  final String id;
  final String name;
  final String description;
  final int duration; // in minutes
  final int order;
  final List<String>? participants;
  final Map<String, dynamic> metadata;

  MeetingFlowStep({
    required this.id,
    required this.name,
    required this.description,
    required this.duration,
    required this.order,
    this.participants,
    this.metadata = const {},
  });
}

class MeetingFlowDiagram extends HookWidget {
  final List<MeetingFlowStep> steps;
  final String title;
  final Color primaryColor;
  final bool animated;
  final Function(MeetingFlowStep step)? onStepTap;

  const MeetingFlowDiagram({
    super.key,
    required this.steps,
    required this.title,
    this.primaryColor = Colors.blue,
    this.animated = true,
    this.onStepTap,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 2000),
    );
    final animation = useAnimation(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );

    useEffect(() {
      if (animated) {
        animationController.forward();
      }
      return null;
    }, []);

    return Card(
      elevation: 8,
      shadowColor: primaryColor.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(24),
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
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 400,
              child: CustomPaint(
                size: const Size(double.infinity, 400),
                painter: FlowDiagramPainter(
                  steps: steps,
                  primaryColor: primaryColor,
                  animationValue: animated ? animation : 1.0,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: steps.asMap().entries.map((entry) {
                final index = entry.key;
                final step = entry.value;
                final stepColor = primaryColor.withValues(alpha: 0.7 + (index * 0.1));

                return GestureDetector(
                  onTap: () => onStepTap?.call(step),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: stepColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: stepColor, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: stepColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          step.name,
                          style: TextStyle(
                            color: stepColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '(${step.duration}min)',
                          style: TextStyle(
                            color: stepColor.withValues(alpha: 0.7),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class FlowDiagramPainter extends CustomPainter {
  final List<MeetingFlowStep> steps;
  final Color primaryColor;
  final double animationValue;

  FlowDiagramPainter({
    required this.steps,
    required this.primaryColor,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (steps.isEmpty) return;

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..strokeWidth = 2;

    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );

    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final radius = math.min(size.width, size.height) * 0.3;

    // Draw connections between steps
    strokePaint.color = primaryColor.withValues(alpha: 0.3);
    for (int i = 0; i < steps.length - 1; i++) {
      final startAngle = (i / steps.length) * 2 * math.pi - math.pi / 2;
      final endAngle = ((i + 1) / steps.length) * 2 * math.pi - math.pi / 2;

      final startX = centerX + math.cos(startAngle) * radius;
      final startY = centerY + math.sin(startAngle) * radius;
      final endX = centerX + math.cos(endAngle) * radius;
      final endY = centerY + math.sin(endAngle) * radius;

      final animatedEndX = startX + (endX - startX) * animationValue;
      final animatedEndY = startY + (endY - startY) * animationValue;

      canvas.drawLine(
        Offset(startX, startY),
        Offset(animatedEndX, animatedEndY),
        strokePaint,
      );

      // Draw arrow
      if (animationValue > 0.5) {
        _drawArrow(
            canvas, Offset(startX, startY), Offset(endX, endY), strokePaint);
      }
    }

    // Draw steps as circles
    for (int i = 0; i < steps.length; i++) {
      final step = steps[i];
      final angle = (i / steps.length) * 2 * math.pi - math.pi / 2;
      final x = centerX + math.cos(angle) * radius;
      final y = centerY + math.sin(angle) * radius;

      final stepColor = primaryColor.withValues(alpha: 0.7 + (i * 0.1));
      final animatedRadius = 20 * animationValue;

      // Draw step circle
      paint.color = stepColor;
      canvas.drawCircle(Offset(x, y), animatedRadius, paint);

      // Draw step border
      strokePaint.color = Colors.white;
      strokePaint.strokeWidth = 3;
      canvas.drawCircle(Offset(x, y), animatedRadius, strokePaint);

      // Draw step number
      if (animationValue > 0.3) {
        textPainter.text = TextSpan(
          text: (i + 1).toString(),
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(x - textPainter.width / 2, y - textPainter.height / 2),
        );
      }

      // Draw step label
      if (animationValue > 0.6) {
        textPainter.text = TextSpan(
          text: step.name,
          style: TextStyle(
            color: stepColor,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        );
        textPainter.layout();

        final labelY = angle > -math.pi / 2 && angle < math.pi / 2
            ? y + animatedRadius + 16
            : y - animatedRadius - 16 - textPainter.height;

        textPainter.paint(
          canvas,
          Offset(x - textPainter.width / 2, labelY),
        );
      }

      // Draw duration
      if (animationValue > 0.8) {
        textPainter.text = TextSpan(
          text: '${step.duration}min',
          style: TextStyle(
            color: stepColor.withValues(alpha: 0.7),
            fontSize: 10,
          ),
        );
        textPainter.layout();

        final durationY = angle > -math.pi / 2 && angle < math.pi / 2
            ? y + animatedRadius + 32
            : y - animatedRadius - 32 - textPainter.height;

        textPainter.paint(
          canvas,
          Offset(x - textPainter.width / 2, durationY),
        );
      }
    }

    // Draw center title
    if (animationValue > 0.4) {
      textPainter.text = TextSpan(
        text: 'Meeting\nFlow',
        style: TextStyle(
          color: primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
            centerX - textPainter.width / 2, centerY - textPainter.height / 2),
      );
    }
  }

  void _drawArrow(Canvas canvas, Offset start, Offset end, Paint paint) {
    final direction = end - start;
    final length = direction.distance;
    final unitVector = direction / length;
    final arrowLength = 10.0;
    final arrowWidth = 6.0;

    final arrowP1 = end -
        unitVector * arrowLength +
        Offset(-unitVector.dy, unitVector.dx) * arrowWidth;
    final arrowP2 = end -
        unitVector * arrowLength +
        Offset(unitVector.dy, -unitVector.dx) * arrowWidth;

    final path = Path()
      ..moveTo(end.dx, end.dy)
      ..lineTo(arrowP1.dx, arrowP1.dy)
      ..lineTo(arrowP2.dx, arrowP2.dy)
      ..close();

    paint.style = PaintingStyle.fill;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
