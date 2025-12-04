import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';

class CardAnimal extends StatelessWidget {
  final String name;
  final int reports;
  final String imageUrl;
  final VoidCallback onTap;
  final bool showSelectButton;
  final bool isSelected;
  final VoidCallback? onSelectTap;

  const CardAnimal({
    super.key,
    required this.name,
    required this.reports,
    required this.imageUrl,
    required this.onTap,
    this.showSelectButton = false,
    this.isSelected = false,
    this.onSelectTap,
  });

  @override
  Widget build(BuildContext context) {
    String resolveImageUrl(String url) {
      if (kIsWeb) {
        final u = Uri.parse(url);
        final withoutScheme = '${u.host}${u.path}${u.hasQuery ? '?${u.query}' : ''}';
        return 'https://images.weserv.nl/?url=${Uri.encodeComponent(withoutScheme)}';
      }
      return url;
    }
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
            border: isSelected
                ? Border.all(color: AppColors.secondary, width: 3)
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppSpacing.radiusLarge),
                  topRight: Radius.circular(AppSpacing.radiusLarge),
                ),
                child: Image.network(
                  resolveImageUrl(imageUrl),
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 150,
                      color: AppColors.greyLight,
                      child: const Icon(Icons.image_not_supported),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTypography.labelLarge.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '$reports relatórios',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (showSelectButton) ...[
                      const SizedBox(height: AppSpacing.md),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: onSelectTap,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isSelected
                                ? AppColors.secondary
                                : AppColors.greyLight,
                          ),
                          child: Text(
                            isSelected ? 'Selecionado' : 'Selecionar',
                            style: TextStyle(
                              color: isSelected
                                  ? AppColors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
