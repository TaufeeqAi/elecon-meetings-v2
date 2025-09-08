// lib/features/dashboard/presentation/widgets/floating_mic_button.dart

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../../core/constant/colors.dart';

class FloatingMicButton extends HookWidget {
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final bool isListening;
  final bool isProcessing;

  const FloatingMicButton({
    super.key,
    this.onPressed,
    this.onLongPress,
    this.isListening = false,
    this.isProcessing = false,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 1500),
    );
    final pulseAnimation = useAnimationController(
      duration: const Duration(milliseconds: 800),
    );

    final scaleAnimation = useMemoized(
      () => Tween<double>(begin: 1.0, end: 1.2).animate(
        CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
      ),
      [animationController],
    );

    final pulseScaleAnimation = useMemoized(
      () => Tween<double>(begin: 1.0, end: 1.5).animate(
        CurvedAnimation(parent: pulseAnimation, curve: Curves.easeOut),
      ),
      [pulseAnimation],
    );

    final pulseOpacityAnimation = useMemoized(
      () => Tween<double>(begin: 0.7, end: 0.0).animate(
        CurvedAnimation(parent: pulseAnimation, curve: Curves.easeOut),
      ),
      [pulseAnimation],
    );

    useEffect(() {
      if (isListening) {
        animationController.repeat(reverse: true);
        pulseAnimation.repeat();
      } else {
        animationController.stop();
        animationController.reset();
        pulseAnimation.stop();
        pulseAnimation.reset();
      }
      return null;
    }, [isListening]);

    return Stack(
      alignment: Alignment.center,
      children: [
        // Pulse effect
        if (isListening)
          AnimatedBuilder(
            animation: pulseAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: pulseScaleAnimation.value,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryBlue
                        .withValues(alpha: pulseOpacityAnimation.value),
                  ),
                ),
              );
            },
          ),
        // Main button
        AnimatedBuilder(
          animation: animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: scaleAnimation.value,
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: isListening
                        ? [Colors.red, Colors.redAccent]
                        : [AppColors.primaryBlue, AppColors.primaryDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (isListening ? Colors.red : AppColors.primaryBlue)
                          .withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(32),
                    onTap: onPressed,
                    onLongPress: onLongPress,
                    child: Center(
                      child: isProcessing
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Icon(
                              isListening ? Icons.mic : Icons.mic_none,
                              color: Colors.white,
                              size: 28,
                            ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
