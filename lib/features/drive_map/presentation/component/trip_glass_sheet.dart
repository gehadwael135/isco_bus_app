import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/theme/app_colors.dart';

class TripGlassSheet extends StatelessWidget {
  const TripGlassSheet({
    super.key,
    required this.child,
    required this.padding,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          width: double.infinity,
          padding: padding,
          color: AppColors.white.withValues(alpha: 0.82),
          child: child,
        ),
      ),
    );
  }
}