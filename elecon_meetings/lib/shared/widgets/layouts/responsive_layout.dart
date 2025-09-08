// lib/shared/widgets/layouts/responsive_layout.dart
import 'package:elecon_meetings/core/constant/app_constants.dart';
import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth >= AppConstants.largeDesktopBreakpoint && desktop != null) {
      return desktop!;
    } else if (screenWidth >= AppConstants.tabletBreakpoint && tablet != null) {
      return tablet!;
    } else {
      return mobile;
    }
  }
}
