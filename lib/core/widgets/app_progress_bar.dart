import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppProgressBar extends StatelessWidget {
  const AppProgressBar({
    super.key,
    required this.value,
    this.height = 8,
    this.borderRadius = 8,
    this.color = AppColors.accent,
    this.backgroundColor,
  });

  final double value;
  final double height;
  final double borderRadius;
  final Color color;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: backgroundColor ?? Colors.grey.shade200,
        color: color,
      ),
    );
  }
}
