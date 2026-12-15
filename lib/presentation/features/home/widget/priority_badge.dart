import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_text_styles.dart';

class PriorityBadge extends StatelessWidget {
  const PriorityBadge({
    super.key,
    required this.label,
    this.isSolid = false,
    this.backgroundColor,
    this.textColor,
  });

  final String label;
  final bool isSolid;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final normalized = label.toLowerCase();

    Color resolvedBg;
    Color resolvedText;

    if (backgroundColor != null && textColor != null) {
      resolvedBg = backgroundColor!;
      resolvedText = textColor!;
    } else if (normalized == 'high') {
      resolvedBg = isSolid ? AppColors.priorityHigh : AppColors.priorityHighBg;
      resolvedText = isSolid ? Colors.white : AppColors.priorityHighText;
    } else if (normalized == 'medium') {
      resolvedBg =
      isSolid ? AppColors.priorityMedium : AppColors.priorityMediumBg;
      resolvedText = isSolid ? Colors.white : AppColors.priorityMediumText;
    } else {
      resolvedBg = isSolid ? AppColors.priorityLow : AppColors.priorityLowBg;
      resolvedText = isSolid ? Colors.white : AppColors.priorityLowText;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: resolvedBg,
        borderRadius: BorderRadius.circular(AppConstants.radiusSM),
      ),
      child: Text(
        label,
        style: AppTextStyles.badgeText.copyWith(color: resolvedText),
      ),
    );
  }
}