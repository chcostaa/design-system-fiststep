import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';

class CardService extends StatelessWidget {
  final String title;
  final String imageUrl;
  final VoidCallback onTap;

  const CardService({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.onTap,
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
          width: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
            image: DecorationImage(
              image: NetworkImage(resolveImageUrl(imageUrl)),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.7),
                ],
              ),
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Text(
                  title,
                  style: AppTypography.labelLarge.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
