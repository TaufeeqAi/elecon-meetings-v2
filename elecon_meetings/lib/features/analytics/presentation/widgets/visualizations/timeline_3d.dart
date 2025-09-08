// timeline_3d.dart
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'dart:math' as math;

enum EventType {
  meeting,
  milestone,
  issue,
  update,
  custom,
}

class TimelineEvent {
  final String id;
  final String title;
  final String description;
  final EventType type;
  final DateTime timestamp;
  final Duration? duration;
  final List<String>? participants;
  final Map<String, dynamic> metadata;

  TimelineEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.timestamp,
    this.duration,
    this.participants,
    this.metadata = const {},
  });
}

class Timeline3D extends HookWidget {
  final List<TimelineEvent> events;
  final String title;
  final Color primaryColor;
  final bool animated;
  final Function(TimelineEvent event)? onEventTap;

  const Timeline3D({
    super.key,
    required this.events,
    required this.title,
    this.primaryColor = Colors.teal,
    this.animated = true,
    this.onEventTap,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 2500),
    );
    final rotationController = useAnimationController(
      duration: const Duration(seconds: 10),
    );

    final animation = useAnimation(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );
    final rotationAnimation = useAnimation(rotationController);

    useEffect(() {
      if (animated) {
        animationController.forward();
        rotationController.repeat();
      }
      return null;
    }, []);

    return Card(
      elevation: 12,
      shadowColor: primaryColor.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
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
            Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateX(-0.2)
                ..rotateY(rotationAnimation * 2 * math.pi * 0.1),
              child: SizedBox(
                height: 300,
                child: CustomPaint(
                  size: const Size(double.infinity, 300),
                  painter: Timeline3DPainter(
                    events: events,
                    primaryColor: primaryColor,
                    animationValue: animated ? animation : 1.0,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Event legend
            ...events.take(5).map((event) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GestureDetector(
                    onTap: () => onEventTap?.call(event),
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: _getEventColor(event, primaryColor),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: _getEventColor(event, primaryColor)
                                    .withValues(alpha: 0.3),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                event.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              Text(
                                _formatDate(event.timestamp),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: Theme.of(context).hintColor,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getEventColor(event, primaryColor)
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            event.type.toString().split('.').last.toUpperCase(),
                            style: TextStyle(
                              color: _getEventColor(event, primaryColor),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Color _getEventColor(TimelineEvent event, Color baseColor) {
    switch (event.type) {
      case EventType.meeting:
        return Colors.blue;
      case EventType.milestone:
        return Colors.green;
      case EventType.issue:
        return Colors.red;
      case EventType.update:
        return Colors.orange;
      case EventType.custom:
        return baseColor;
    }
  }

  String _formatDate(DateTime timestamp) {
    return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
  }
}

class Timeline3DPainter extends CustomPainter {
  final List<TimelineEvent> events;
  final Color primaryColor;
  final double animationValue;

  Timeline3DPainter({
    required this.events,
    required this.primaryColor,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (events.isEmpty) return;

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..strokeWidth = 2;

    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Draw 3D timeline base
    _draw3DTimeline(canvas, size, paint, strokePaint);

    // Draw events as 3D cylinders
    _drawEvents(canvas, size, paint, strokePaint);
  }

  void _draw3DTimeline(
      Canvas canvas, Size size, Paint paint, Paint strokePaint) {
    final centerY = size.height / 2;
    final startX = size.width * 0.1;
    final endX = size.width * 0.9;
    final timelineWidth = endX - startX;

    // Draw main timeline
    paint.color = primaryColor.withValues(alpha: 0.3);
    strokePaint.color = primaryColor;

    final timelineHeight = 8.0;
    final animatedWidth = timelineWidth * animationValue;

    // Timeline base (3D effect)
    final timelineRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
          startX, centerY - timelineHeight / 2, animatedWidth, timelineHeight),
      const Radius.circular(4),
    );
    canvas.drawRRect(timelineRect, paint);
    canvas.drawRRect(timelineRect, strokePaint);

    // Draw shadow for 3D effect
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.1)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    final shadowRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(startX + 2, centerY - timelineHeight / 2 + 4, animatedWidth,
          timelineHeight),
      const Radius.circular(4),
    );
    canvas.drawRRect(shadowRect, shadowPaint);
  }

  void _drawEvents(Canvas canvas, Size size, Paint paint, Paint strokePaint) {
    final centerY = size.height / 2;
    final startX = size.width * 0.1;
    final timelineWidth = size.width * 0.8;

    for (int i = 0; i < events.length; i++) {
      final event = events[i];
      final progress = i / (events.length - 1);
      final x = startX + (timelineWidth * progress * animationValue);
      final eventColor = _getEventColor(event);

      // Draw 3D cylinder for event
      _draw3DCylinder(
          canvas, Offset(x, centerY), eventColor, paint, strokePaint);

      // Draw event label
      if (animationValue > 0.5) {
        _drawEventLabel(canvas, Offset(x, centerY - 40), event, eventColor);
      }
    }
  }

  void _draw3DCylinder(Canvas canvas, Offset center, Color color, Paint paint,
      Paint strokePaint) {
    final radius = 12.0;
    final height = 20.0;

    // Draw cylinder shadow
    paint.color = Colors.black.withValues(alpha: 0.2);
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(center.dx + 2, center.dy + height / 2 + 2),
          width: radius * 2,
          height: 8),
      paint,
    );

    // Draw cylinder sides
    paint.color = color.withValues(alpha: 0.7);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: radius * 2, height: height),
        Radius.circular(radius),
      ),
      paint,
    );

    // Draw cylinder top
    paint.color = color;
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(center.dx, center.dy - height / 2),
          width: radius * 2,
          height: 8),
      paint,
    );

    // Draw cylinder outline
    strokePaint.color = Colors.white;
    strokePaint.strokeWidth = 2;
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(center.dx, center.dy - height / 2),
          width: radius * 2,
          height: 8),
      strokePaint,
    );
  }

  void _drawEventLabel(
      Canvas canvas, Offset position, TimelineEvent event, Color color) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: event.title,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );

    textPainter.layout(maxWidth: 80);

    // Draw label background
    final labelRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: position,
        width: textPainter.width + 12,
        height: textPainter.height + 8,
      ),
      const Radius.circular(6),
    );

    final labelPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawRRect(labelRect, labelPaint);
    canvas.drawRRect(
      labelRect,
      Paint()
        ..color = color.withValues(alpha: 0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    textPainter.paint(
      canvas,
      Offset(
        position.dx - textPainter.width / 2,
        position.dy - textPainter.height / 2,
      ),
    );
  }

  Color _getEventColor(TimelineEvent event) {
    switch (event.type) {
      case EventType.meeting:
        return Colors.blue;
      case EventType.milestone:
        return Colors.green;
      case EventType.issue:
        return Colors.red;
      case EventType.update:
        return Colors.orange;
      case EventType.custom:
        return primaryColor;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
