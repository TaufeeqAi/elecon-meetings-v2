// lib/shared/widgets/loaders/skeleton_loader.dart
import 'package:flutter/material.dart';
import 'shimmer_loader.dart';

class SkeletonLoader extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const SkeletonLoader({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  factory SkeletonLoader.rectangular({
    Key? key,
    required double width,
    required double height,
    BorderRadius? borderRadius,
  }) {
    return SkeletonLoader(
      key: key,
      width: width,
      height: height,
      borderRadius: borderRadius ?? BorderRadius.circular(4),
    );
  }

  factory SkeletonLoader.circular({Key? key, required double size}) {
    return SkeletonLoader(
      key: key,
      width: size,
      height: size,
      borderRadius: BorderRadius.circular(size / 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ShimmerLoader(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}
