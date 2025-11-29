import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CourseSkeleton extends StatelessWidget {
  const CourseSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white.withValues(alpha: 0.4),
      highlightColor: Colors.white.withValues(alpha: 0.85),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}

