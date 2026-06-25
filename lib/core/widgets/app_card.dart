import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

/// AppCard is a reusable flat container with a fine border, supporting interactive taps and adaptive themes.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultBg = backgroundColor ?? (isDark ? AppColors.cardDark : AppColors.cardLight);
    final defaultBorderColor = borderColor ?? (isDark ? AppColors.dividerDark : AppColors.dividerLight);
    final radius = borderRadius ?? AppDimensions.radiusMedium;

    Widget cardContent = Container(
      padding: padding ?? const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(
        color: defaultBg,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: defaultBorderColor, width: 1),
      ),
      child: child,
    );

    if (onTap != null) {
      return Container(
        margin: margin,
        child: Card(
          margin: EdgeInsets.zero,
          color: AppColors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(radius),
            child: cardContent,
          ),
        ),
      );
    }

    return Container(
      margin: margin,
      child: cardContent,
    );
  }
}
