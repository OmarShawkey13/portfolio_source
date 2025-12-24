import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/colors.dart';
import 'package:portfolio/core/utils/constants/assets_helper.dart';
import 'package:portfolio/features/web/home/presentation/widgets/hero/hero_badge.dart';

class HeroImageWeb extends StatelessWidget {
  const HeroImageWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 380,
          height: 380,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                ColorsManager.primary.withValues(alpha: 0.2),
                ColorsManager.secondary.withValues(alpha: 0.2),
              ],
            ),
          ),
        ),
        Container(
          width: 350,
          height: 350,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: theme.colorScheme.surface, width: 8),
            image: const DecorationImage(
              image: AssetImage(AssetsHelper.profile),
              fit: BoxFit.cover,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 40,
                offset: const Offset(0, 20),
              ),
            ],
          ),
        ),
        const Positioned(
          bottom: 20,
          right: 20,
          child: HeroBadge(),
        ),
      ],
    );
  }
}
