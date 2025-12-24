import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/constants.dart';
import 'package:portfolio/core/utils/constants/spacing.dart';
import 'package:portfolio/features/mobile/home/presentation/widgets/hero/hero_image_mobile.dart';
import 'package:portfolio/features/mobile/home/presentation/widgets/hero/hero_stats_mobile.dart';

class HeroSectionMobile extends StatelessWidget {
  const HeroSectionMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const HeroImageMobile(),
          verticalSpace32,
          const _HeroPill(),
          verticalSpace16,
          const _HeroTitle(),
          verticalSpace16,
          const _HeroDescription(),
          verticalSpace32,
          const _HeroActions(),
          verticalSpace40,
          const HeroStatsMobile(),
        ],
      ),
    );
  }
}

class _HeroActions extends StatelessWidget {
  const _HeroActions();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: openCV,
            icon: const Icon(Icons.download),
            label: const Text('Download CV'),
          ),
        ),
        verticalSpace12,
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => openUrl(githubUrl),
            icon: const Icon(Icons.link),
            label: const Text('GitHub Profile'),
          ),
        ),
      ],
    );
  }
}

class _HeroPill extends StatelessWidget {
  const _HeroPill();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Text(
        '👋 Welcome to my portfolio',
        style: theme.textTheme.titleMedium?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _HeroTitle extends StatelessWidget {
  const _HeroTitle();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: theme.textTheme.headlineLarge?.copyWith(
          fontWeight: FontWeight.bold,
          height: 1.2,
        ),
        children: [
          const TextSpan(text: 'Building digital\n'),
          TextSpan(
            text: 'products, brands,',
            style: TextStyle(
              color: Colors.transparent,
              shadows: [
                Shadow(
                  offset: const Offset(0, -4),
                  color: theme.colorScheme.onSurface,
                ),
              ],
              decoration: TextDecoration.underline,
              decorationColor: theme.colorScheme.secondary,
              decorationThickness: 3,
            ),
          ),
          const TextSpan(text: '\nand experiences.'),
        ],
      ),
    );
  }
}

class _HeroDescription extends StatelessWidget {
  const _HeroDescription();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      'Flutter Developer specialized in building mobile and web apps '
      'with Clean Architecture and scalable code.',
      textAlign: TextAlign.center,
      style: theme.textTheme.bodyMedium?.copyWith(
        height: 1.6,
        color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.8),
      ),
    );
  }
}
