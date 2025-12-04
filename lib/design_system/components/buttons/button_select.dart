import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/core/constants/spacing.dart';

class ButtonSelect extends StatelessWidget {
  final bool isActive;
  final VoidCallback onTap;

  const ButtonSelect({
    super.key,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
          border: Border.all(
            color: isActive ? AppColors.secondary : AppColors.grey,
            width: 2,
          ),
          color: isActive
              ? AppColors.secondaryLight
              : Colors.transparent,
        ),
        child: Icon(
          isActive ? Icons.check_circle : Icons.radio_button_unchecked,
          color: isActive ? AppColors.secondary : AppColors.grey,
          size: 24,
        ),
      ),
    );
  }
}
