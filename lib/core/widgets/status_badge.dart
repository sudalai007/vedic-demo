import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import 'app_text.dart';

/// StatusBadge represents a dynamic pill badge colored based on status states.
class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    String label = status;

    switch (status.toLowerCase()) {
      case 'pending':
        bgColor = AppColors.pending.withValues(alpha: 0.12);
        textColor = AppColors.pendingLight;
        label = 'Pending';
        break;
      case 'confirmed':
        bgColor = AppColors.confirmed.withValues(alpha: 0.12);
        textColor = AppColors.confirmedLight;
        label = 'Confirmed';
        break;
      case 'completed':
        bgColor = AppColors.success.withValues(alpha: 0.12);
        textColor = AppColors.successLight;
        label = 'Completed';
        break;
      case 'declined':
      case 'cancelled':
        bgColor = AppColors.error.withValues(alpha: 0.12);
        textColor = AppColors.errorLight;
        label = 'Cancelled';
        break;
      default:
        bgColor = Theme.of(context).dividerColor.withValues(alpha: 0.2);
        textColor =
            Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.grey;
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.sm + 2,
        vertical: AppDimensions.xs,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
      ),
      child: AppText(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }
}
