import 'package:flutter/material.dart';
import 'package:vedic/core/constants/app_colors.dart';
import 'package:vedic/core/widgets/app_text.dart';

class AppbarActionButton extends StatelessWidget {
  final Color color;
  final IconData? icon;
  final String? text;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const AppbarActionButton({
    super.key,
    required this.color,
    this.icon,
    this.text,
    this.backgroundColor = AppColors.white24, // 15% white
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            width: 35,
            height: 35,
            child: Center(
              child: text != null
                  ? AppText.titleLarge(text!, color: AppColors.white)
                  : Icon(icon, color: color),
            ),
          ),
        ),
      ),
    );
  }
}
