// lib/shared/widgets/animations/stagger_animation.dart

import 'package:flutter/material.dart';

class StaggerAnimation extends StatelessWidget {
  final AnimationController controller;
  final List<Widget> children;
  final Duration staggerDelay;
  final Axis direction;

  const StaggerAnimation({
    super.key,
    required this.controller,
    required this.children,
    this.staggerDelay = const Duration(milliseconds: 100),
    this.direction = Axis.vertical,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: _getCrossAxisCount(context),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemCount: children.length,
          itemBuilder: (context, index) {
            final delay = staggerDelay.inMilliseconds * index;
            final totalDuration = controller.duration!.inMilliseconds;
            final animationStart = delay / totalDuration;
            final animationEnd = (delay + 400) / totalDuration;

            if (animationEnd > 1.0) {
              return children[index];
            }

            final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(
                parent: controller,
                curve: Interval(
                  animationStart.clamp(0.0, 1.0),
                  animationEnd.clamp(0.0, 1.0),
                  curve: Curves.easeOut,
                ),
              ),
            );

            final slideAnimation = Tween<Offset>(
              begin: const Offset(0, 0.5),
              end: Offset.zero,
            ).animate(animation);

            return SlideTransition(
              position: slideAnimation,
              child: FadeTransition(
                opacity: animation,
                child: children[index],
              ),
            );
          },
        );
      },
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 3;
    if (width > 600) return 2;
    return 2;
  }
}
