// lib/shared/theme/animation_themes.dart

import 'package:flutter/material.dart';

class AppAnimationThemes extends ThemeExtension<AppAnimationThemes> {
  final Duration microInteraction;
  final Duration shortTransition;
  final Duration mediumTransition;
  final Duration longTransition;
  final Curve defaultCurve;
  final Curve bounceCurve;
  final Curve springCurve;

  const AppAnimationThemes({
    required this.microInteraction,
    required this.shortTransition,
    required this.mediumTransition,
    required this.longTransition,
    required this.defaultCurve,
    required this.bounceCurve,
    required this.springCurve,
  });

  @override
  AppAnimationThemes copyWith({
    Duration? microInteraction,
    Duration? shortTransition,
    Duration? mediumTransition,
    Duration? longTransition,
    Curve? defaultCurve,
    Curve? bounceCurve,
    Curve? springCurve,
  }) {
    return AppAnimationThemes(
      microInteraction: microInteraction ?? this.microInteraction,
      shortTransition: shortTransition ?? this.shortTransition,
      mediumTransition: mediumTransition ?? this.mediumTransition,
      longTransition: longTransition ?? this.longTransition,
      defaultCurve: defaultCurve ?? this.defaultCurve,
      bounceCurve: bounceCurve ?? this.bounceCurve,
      springCurve: springCurve ?? this.springCurve,
    );
  }

  @override
  AppAnimationThemes lerp(AppAnimationThemes? other, double t) {
    if (other is! AppAnimationThemes) {
      return this;
    }
    return AppAnimationThemes(
      microInteraction: Duration(
        milliseconds:
            (microInteraction.inMilliseconds * (1 - t) +
                    other.microInteraction.inMilliseconds * t)
                .round(),
      ),
      shortTransition: Duration(
        milliseconds:
            (shortTransition.inMilliseconds * (1 - t) +
                    other.shortTransition.inMilliseconds * t)
                .round(),
      ),
      mediumTransition: Duration(
        milliseconds:
            (mediumTransition.inMilliseconds * (1 - t) +
                    other.mediumTransition.inMilliseconds * t)
                .round(),
      ),
      longTransition: Duration(
        milliseconds:
            (longTransition.inMilliseconds * (1 - t) +
                    other.longTransition.inMilliseconds * t)
                .round(),
      ),
      defaultCurve: other.defaultCurve,
      bounceCurve: other.bounceCurve,
      springCurve: other.springCurve,
    );
  }

  // Static access methods
  static AppAnimationThemes of(BuildContext context) {
    return Theme.of(context).extension<AppAnimationThemes>() ??
        const AppAnimationThemes(
          microInteraction: Duration(milliseconds: 100),
          shortTransition: Duration(milliseconds: 200),
          mediumTransition: Duration(milliseconds: 400),
          longTransition: Duration(milliseconds: 600),
          defaultCurve: Curves.easeInOut,
          bounceCurve: Curves.elasticOut,
          springCurve: Curves.bounceOut,
        );
  }
}

// Predefined animation configurations
class AnimationConfigs {
  static const Duration buttonPress = Duration(milliseconds: 100);
  static const Duration cardHover = Duration(milliseconds: 200);
  static const Duration pageTransition = Duration(milliseconds: 300);
  static const Duration dialogAppear = Duration(milliseconds: 250);
  static const Duration drawerSlide = Duration(milliseconds: 300);
  static const Duration tabSwitch = Duration(milliseconds: 200);
  static const Duration snackbarSlide = Duration(milliseconds: 300);
  static const Duration loadingSpinner = Duration(milliseconds: 1000);
  static const Duration rippleEffect = Duration(milliseconds: 600);

  // Complex animations
  static const Duration staggerDelay = Duration(milliseconds: 50);
  static const Duration heroTransition = Duration(milliseconds: 400);
  static const Duration chartAnimation = Duration(milliseconds: 800);
  static const Duration morphTransition = Duration(milliseconds: 500);

  // Curves
  static const Curve easeInOutCubic = Curves.easeInOut;
  static const Curve bounceOut = Curves.bounceOut;
  static const Curve elasticOut = Curves.elasticOut;
  static const Curve fastOutSlowIn = Curves.fastOutSlowIn;
  static const Curve decelerate = Curves.decelerate;
}
