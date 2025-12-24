import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/constants.dart';
import 'package:portfolio/core/utils/constants/spacing.dart';
import 'package:portfolio/core/models/project_model.dart';

class ProjectCardMobile extends StatelessWidget {
  final ProjectModel project;

  const ProjectCardMobile({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: theme.cardColor,
        boxShadow: [
          BoxShadow(
            blurRadius: 16,
            offset: const Offset(0, 8),
            color: Colors.black.withValues(alpha: 0.08),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProjectImageMobile(project.imagePath),
          Padding(
            padding: const EdgeInsets.all(20),
            child: _ProjectContentMobile(project),
          ),
        ],
      ),
    );
  }
}

class _ProjectImageMobile extends StatelessWidget {
  final String imagePath;

  const _ProjectImageMobile(this.imagePath);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: Image.asset(
        imagePath,
        height: 220,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _ProjectContentMobile extends StatelessWidget {
  final ProjectModel project;

  const _ProjectContentMobile(this.project);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          project.title,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        verticalSpace12,
        Text(
          project.description,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
        ),
        verticalSpace20,
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () => openUrl(project.githubUrl),
            icon: const Icon(Icons.code),
            label: const Text('Open Project'),
          ),
        ),
      ],
    );
  }
}
