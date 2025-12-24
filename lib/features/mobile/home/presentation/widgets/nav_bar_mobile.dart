import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/colors.dart';

class NavBarMobile extends StatelessWidget {
  final void Function(int) onNavItemTap;

  const NavBarMobile({super.key, required this.onNavItemTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: theme.scaffoldBackgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const _LogoMobile(),
          PopupMenuButton<int>(
            icon: const Icon(Icons.menu_rounded),
            onSelected: onNavItemTap,
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 0,
                child: Text('Home'),
              ),
              PopupMenuItem(
                value: 1,
                child: Text('Projects'),
              ),
              PopupMenuItem(
                value: 2,
                child: Text('About'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LogoMobile extends StatelessWidget {
  const _LogoMobile();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: ColorsManager.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(
            child: Text(
              'O',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'Omar Shawkey',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
