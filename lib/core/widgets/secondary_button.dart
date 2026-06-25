import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import 'app_text.dart';

/// SecondaryButton is a reusable outline button layout, styling borders and text colors.
class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? borderColor;
  final Color? textColor;
  final Color? backgroundColor;

  const SecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.borderColor,
    this.textColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final defaultBorderColor = borderColor ?? AppColors.primary;
    final defaultTextColor = textColor ?? AppColors.primary;
    final isEnabled = onPressed != null && !isLoading;

    return Container(
      height: AppDimensions.buttonHeight,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.transparent,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(
          color: isEnabled
              ? defaultBorderColor
              : Theme.of(context).disabledColor.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          borderRadius: BorderRadius.circular(AppDimensions.radiusCircular),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.lg),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isLoading) ...[
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        defaultTextColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.sm),
                ],
                AppText(
                  text,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: isEnabled
                        ? defaultTextColor
                        : Theme.of(context).disabledColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
