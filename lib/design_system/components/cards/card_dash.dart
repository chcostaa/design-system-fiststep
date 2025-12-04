import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';

class CardDash extends StatelessWidget {
  final String title;
  final IconData icon;
  final dynamic value;
  final VoidCallback onTap;

  const CardDash({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
        ),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
            gradient: LinearGradient(
              colors: [
                AppColors.primaryLight,
                AppColors.primary.withValues(alpha: 0.1),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Icon(icon, color: AppColors.primary, size: 28),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                value.toString(),
                style: AppTypography.heading3.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
