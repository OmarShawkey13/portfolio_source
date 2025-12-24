import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/constants.dart';

class HeroStatsWeb extends StatelessWidget {
  const HeroStatsWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        _Stat(theme, '1+', 'Years Exp.'),
        _Divider(theme),
        _Stat(theme, '${projects.length}+', 'Projects'),
        _Divider(theme),
        _Stat(theme, '5+', 'Clients'),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  final ThemeData theme;

  const _Stat(this.theme, this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        Text(label, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  final ThemeData theme;
  const _Divider(this.theme);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 1,
      color: theme.dividerColor,
      margin: const EdgeInsets.symmetric(horizontal: 32),
    );
  }
}
