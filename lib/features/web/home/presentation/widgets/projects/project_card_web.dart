import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/constants.dart';
import 'package:portfolio/core/utils/constants/spacing.dart';
import 'package:portfolio/core/models/project_model.dart';
import 'package:portfolio/features/web/home/presentation/widgets/projects/project_hover_lift.dart';

class ProjectCardWeb extends StatefulWidget {
  final ProjectModel project;

  const ProjectCardWeb({super.key, required this.project});

  @override
  State<ProjectCardWeb> createState() => _ProjectCardWebState();
}

class _ProjectCardWebState extends State<ProjectCardWeb> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: ProjectHoverLift(
        isHovered: isHovered,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Row(
            children: [
              _ProjectImage(widget.project.imagePath),
              Expanded(
                child: _ProjectContent(widget.project, isHovered),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectImage extends StatelessWidget {
  final String imagePath;

  const _ProjectImage(this.imagePath);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      height: double.infinity,
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _ProjectContent extends StatelessWidget {
  final ProjectModel project;
  final bool isHovered;

  const _ProjectContent(this.project, this.isHovered);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            project.title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: isHovered
                  ? theme.colorScheme.primary
                  : theme.textTheme.headlineSmall?.color,
            ),
          ),
          verticalSpace16,
          Text(
            project.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
          ),
          const Spacer(),
          FilledButton.icon(
            onPressed: () {
              openUrl(project.githubUrl);
            },
            style: FilledButton.styleFrom(
              backgroundColor: isHovered
                  ? theme.colorScheme.primary
                  : theme.colorScheme.surfaceContainerHighest,
              foregroundColor: isHovered
                  ? theme.colorScheme.onPrimary
                  : theme.colorScheme.onSurfaceVariant,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
            ),
            icon: const Icon(Icons.code),
            label: const Text('Open Project'),
          ),
        ],
      ),
    );
  }
}
