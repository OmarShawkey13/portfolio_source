import 'package:flutter/material.dart';

class ProjectHoverLift extends StatelessWidget {
  final Widget child;
  final bool isHovered;
  final double lift;

  const ProjectHoverLift({
    super.key,
    required this.child,
    required this.isHovered,
    this.lift = 8,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      transform: Matrix4.translationValues(
        0,
        isHovered ? -lift : 0,
        0,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: theme.cardTheme.color,
        border: Border.all(
          color: isHovered
              ? theme.colorScheme.primary.withValues(alpha: 0.5)
              : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: isHovered ? 30 : 20,
            offset: isHovered ? const Offset(0, 15) : const Offset(0, 8),
            color: theme.brightness == Brightness.light
                ? Colors.black.withValues(alpha: isHovered ? 0.15 : 0.05)
                : Colors.black.withValues(alpha: 0.3),
          ),
        ],
      ),
      child: child,
    );
  }
}
