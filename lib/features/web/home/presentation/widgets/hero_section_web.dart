import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/constants.dart';
import 'package:portfolio/core/utils/constants/spacing.dart';

import 'package:portfolio/features/web/home/presentation/widgets/hero/hero_image_web.dart';
import 'package:portfolio/features/web/home/presentation/widgets/hero/hero_stats_web.dart';

class HeroSectionWeb extends StatelessWidget {
  const HeroSectionWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 600),
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 80),
      child: Center(
        child: SizedBox(
          width: 1200,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: _HeroContent(theme),
              ),
              horizontalSpace48,
              const Expanded(
                flex: 2,
                child: HeroImageWeb(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  final ThemeData theme;

  const _HeroContent(this.theme);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const _HeroPill(),
        verticalSpace24,
        const _HeroTitle(),
        verticalSpace24,
        const _HeroDescription(),
        verticalSpace48,
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: () => openCV(),
              icon: const Icon(Icons.download),
              label: const Text('Download CV'),
            ),
            horizontalSpace16,
            OutlinedButton.icon(
              onPressed: () => openUrl(githubUrl),
              icon: const Icon(Icons.link),
              label: const Text('GitHub Profile'),
            ),
          ],
        ),
        verticalSpace48,
        const HeroStatsWeb(),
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
      text: TextSpan(
        style: theme.textTheme.displayLarge?.copyWith(
          fontSize: 64,
          fontWeight: FontWeight.bold,
          height: 1.1,
          letterSpacing: -1.5,
        ),
        children: [
          const TextSpan(text: 'Building digital\n'),
          TextSpan(
            text: 'products, brands,',
            style: TextStyle(
              color: Colors.transparent,
              shadows: [
                Shadow(
                  offset: const Offset(0, -5),
                  color: theme.colorScheme.onSurface,
                ),
              ],
              decoration: TextDecoration.underline,
              decorationColor: theme.colorScheme.secondary,
              decorationThickness: 4,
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
      'I am a Flutter Developer specialized in building mobile and web apps\n'
      'with Clean Architecture and scalable code.',
      style: theme.textTheme.bodyLarge?.copyWith(
        fontSize: 20,
        height: 1.6,
        color: theme.textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
      ),
    );
  }
}
