// lib/core/utils/extensions/widget_extensions.dart
import 'package:flutter/material.dart';

extension WidgetExtensions on Widget {
  // Padding
  Widget paddingAll(double padding) =>
      Padding(padding: EdgeInsets.all(padding), child: this);

  Widget paddingSymmetric({double horizontal = 0, double vertical = 0}) =>
      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        child: this,
      );

  Widget paddingOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) => Padding(
    padding: EdgeInsets.only(
      left: left,
      top: top,
      right: right,
      bottom: bottom,
    ),
    child: this,
  );

  // Margin (using Container)
  Widget marginAll(double margin) =>
      Container(margin: EdgeInsets.all(margin), child: this);

  Widget marginSymmetric({double horizontal = 0, double vertical = 0}) =>
      Container(
        margin: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        child: this,
      );

  Widget marginOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) => Container(
    margin: EdgeInsets.only(left: left, top: top, right: right, bottom: bottom),
    child: this,
  );

  // Center
  Widget centered() => Center(child: this);

  // Expanded
  Widget expanded({int flex = 1}) => Expanded(flex: flex, child: this);

  // Flexible
  Widget flexible({int flex = 1, FlexFit fit = FlexFit.loose}) =>
      Flexible(flex: flex, fit: fit, child: this);

  // Align
  Widget align(Alignment alignment) => Align(alignment: alignment, child: this);

  // Positioned (for Stack)
  Widget positioned({
    double? left,
    double? top,
    double? right,
    double? bottom,
    double? width,
    double? height,
  }) => Positioned(
    left: left,
    top: top,
    right: right,
    bottom: bottom,
    width: width,
    height: height,
    child: this,
  );

  // SizedBox
  Widget sized({double? width, double? height}) =>
      SizedBox(width: width, height: height, child: this);

  Widget square(double size) =>
      SizedBox(width: size, height: size, child: this);

  // Visibility
  Widget visible(bool visible) => Visibility(visible: visible, child: this);

  Widget opacity(double opacity) => Opacity(opacity: opacity, child: this);

  // Gestures
  Widget onTap(VoidCallback? onTap) =>
      GestureDetector(onTap: onTap, child: this);

  Widget onDoubleTap(VoidCallback? onDoubleTap) =>
      GestureDetector(onDoubleTap: onDoubleTap, child: this);

  Widget onLongPress(VoidCallback? onLongPress) =>
      GestureDetector(onLongPress: onLongPress, child: this);

  // InkWell for Material Design ripple effect
  Widget inkWell({
    VoidCallback? onTap,
    VoidCallback? onDoubleTap,
    VoidCallback? onLongPress,
    BorderRadius? borderRadius,
  }) => InkWell(
    onTap: onTap,
    onDoubleTap: onDoubleTap,
    onLongPress: onLongPress,
    borderRadius: borderRadius,
    child: this,
  );

  // Card wrapper
  Widget card({
    Color? color,
    double? elevation,
    EdgeInsetsGeometry? margin,
    ShapeBorder? shape,
  }) => Card(
    color: color,
    elevation: elevation,
    margin: margin,
    shape: shape,
    child: this,
  );

  // Container wrapper
  Widget container({
    Color? color,
    double? width,
    double? height,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    Decoration? decoration,
    BoxConstraints? constraints,
  }) => Container(
    color: color,
    width: width,
    height: height,
    padding: padding,
    margin: margin,
    decoration: decoration,
    constraints: constraints,
    child: this,
  );

  // ClipRRect for rounded corners
  Widget clipRRect({BorderRadius borderRadius = BorderRadius.zero}) =>
      ClipRRect(borderRadius: borderRadius, child: this);

  Widget roundedCorners(double radius) =>
      ClipRRect(borderRadius: BorderRadius.circular(radius), child: this);

  // Hero animation
  Widget hero(String tag) => Hero(tag: tag, child: this);

  // Tooltip
  Widget tooltip(String message) => Tooltip(message: message, child: this);

  // SafeArea
  Widget safeArea({
    bool left = true,
    bool top = true,
    bool right = true,
    bool bottom = true,
  }) =>
      SafeArea(left: left, top: top, right: right, bottom: bottom, child: this);

  // Scrollable
  Widget scrollable({
    Axis scrollDirection = Axis.vertical,
    ScrollPhysics? physics,
  }) => SingleChildScrollView(
    scrollDirection: scrollDirection,
    physics: physics,
    child: this,
  );
}
