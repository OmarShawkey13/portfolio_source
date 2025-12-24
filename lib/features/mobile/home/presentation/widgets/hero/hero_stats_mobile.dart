import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/constants.dart';

class HeroStatsMobile extends StatelessWidget {
  const HeroStatsMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        const _StatMobile('1+', 'Years'),
        _StatMobile('${projects.length}+', 'Projects'),
        const _StatMobile('5+', 'Clients'),
      ],
    );
  }
}

class _StatMobile extends StatelessWidget {
  final String value;
  final String label;

  const _StatMobile(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
