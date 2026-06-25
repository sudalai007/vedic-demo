import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'app_text.dart';

/// AppAvatar is a circular avatar displaying initials or loading a network image with fallbacks.
class AppAvatar extends StatelessWidget {
  final String? name;
  final String? imageUrl;
  final double radius;
  final Color? backgroundColor;
  final Color? textColor;

  const AppAvatar({
    super.key,
    this.name,
    this.imageUrl,
    this.radius = 24,
    this.backgroundColor,
    this.textColor,
  });

  String _getInitials(String? fullName) {
    if (fullName == null || fullName.trim().isEmpty) return '?';
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts[0].substring(0, 1).toUpperCase();
    }
    return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final initials = _getInitials(name);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bg =
        backgroundColor ??
        (isDark
            ? AppColors.dividerDark
            : AppColors.primary.withValues(alpha: 0.1));
    final tc =
        textColor ?? (isDark ? AppColors.primaryLight : AppColors.primary);

    return CircleAvatar(
      radius: radius,
      backgroundColor: bg,
      child: imageUrl != null && imageUrl!.isNotEmpty
          ? ClipOval(
              child: Image.network(
                imageUrl!,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: AppText(
                      initials,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: tc,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            )
          : AppText(
              initials,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: tc,
                fontWeight: FontWeight.bold,
                fontSize: radius * 0.75,
              ),
            ),
    );
  }
}
