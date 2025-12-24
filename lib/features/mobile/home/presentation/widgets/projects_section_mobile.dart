import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/constants.dart';
import 'package:portfolio/core/utils/constants/spacing.dart';
import 'package:portfolio/features/mobile/home/presentation/widgets/projects/project_card_mobile.dart';

class ProjectsSectionMobile extends StatelessWidget {
  const ProjectsSectionMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Projects',
            style: theme.textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          verticalSpace8,
          Text(
            'Some projects I’ve worked on.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
            ),
          ),
          verticalSpace32,
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: projects.length,
            separatorBuilder: (_, _) => verticalSpace24,
            itemBuilder: (context, index) {
              return ProjectCardMobile(project: projects[index]);
            },
          ),
        ],
      ),
    );
  }
}
