import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/colors.dart';
import 'package:portfolio/core/utils/constants/assets_helper.dart';

class HeroImageMobile extends StatelessWidget {
  const HeroImageMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      alignment: Alignment.center,
      children: [
        // Background gradient circle
        Container(
          width: 240,
          height: 240,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                ColorsManager.primary.withValues(alpha: 0.18),
                ColorsManager.secondary.withValues(alpha: 0.18),
              ],
            ),
          ),
        ),

        // Profile image
        Container(
          width: 210,
          height: 210,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: theme.colorScheme.surface,
              width: 6,
            ),
            image: const DecorationImage(
              image: AssetImage(AssetsHelper.profile),
              fit: BoxFit.cover,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
