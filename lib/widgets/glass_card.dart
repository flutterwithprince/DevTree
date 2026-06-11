import 'dart:ui';

import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final double blur;
  final VoidCallback? onTap;
  final double? height;
  final double? width;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = 28,
    this.blur = 18,
    this.onTap,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = ClipRRect(
      borderRadius: BorderRadius.circular(
        borderRadius,
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: blur,
          sigmaY: blur,
        ),
        child: Material(
          color: Colors.transparent,
          child: Container(
            height: height,
            width: width,
            padding: padding ??
                const EdgeInsets.all(
                  20,
                ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                borderRadius,
              ),
              border: Border.all(
                color: AppColors.border,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(
                    alpha: 0.12,
                  ),
                  Colors.white.withValues(
                    alpha: 0.04,
                  ),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  blurRadius: 30,
                  spreadRadius: 0,
                  color: AppColors.primary.withValues(
                    alpha: 0.08,
                  ),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );

    if (onTap == null) {
      return content;
    }

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: BorderRadius.circular(
          borderRadius,
        ),
        onTap: onTap,
        child: content,
      ),
    );
  }
}
