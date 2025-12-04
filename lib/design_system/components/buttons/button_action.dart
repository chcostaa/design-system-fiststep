import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';

class ButtonAction extends StatelessWidget {
  final String title;
  final VoidCallback onClick;
  final bool isLoading;
  final Color backgroundColor;
  final Color textColor;
  final double? width;
  final double? height;

  const ButtonAction({
    super.key,
    required this.title,
    required this.onClick,
    this.isLoading = false,
    this.backgroundColor = AppColors.primary,
    this.textColor = AppColors.white,
    this.width,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onClick,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          disabledBackgroundColor: backgroundColor.withValues(alpha: 0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                  strokeWidth: 2,
                ),
              )
            : Text(
                title,
                style: AppTypography.labelLarge.copyWith(color: textColor),
              ),
      ),
    );
  }
}
