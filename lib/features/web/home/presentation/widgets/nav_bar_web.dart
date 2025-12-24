import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/colors.dart';
import 'package:portfolio/core/utils/constants/spacing.dart';
import 'package:portfolio/features/web/home/presentation/widgets/hover_text_button.dart';

class NavBarWeb extends StatelessWidget {
  final void Function(int) onNavItemTap;

  const NavBarWeb({super.key, required this.onNavItemTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      color: theme.scaffoldBackgroundColor.withValues(alpha: 0.9),
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
      child: Center(
        child: SizedBox(
          width: 1200,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _Logo(),
              Row(
                children: [
                  HoverTextButton(text: 'Home', onTap: () => onNavItemTap(0)),
                  horizontalSpace32,
                  HoverTextButton(
                    text: 'Projects',
                    onTap: () => onNavItemTap(1),
                  ),
                  horizontalSpace32,
                  HoverTextButton(text: 'About', onTap: () => onNavItemTap(2)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: ColorsManager.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Text(
              'O',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
        ),
        horizontalSpace12,
        Text(
          'Omar Shawkey',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
