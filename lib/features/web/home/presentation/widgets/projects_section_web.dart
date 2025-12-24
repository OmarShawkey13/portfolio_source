import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/constants.dart';
import 'package:portfolio/core/utils/constants/spacing.dart';
import 'package:portfolio/features/web/home/presentation/widgets/projects/project_card_web.dart';

class ProjectsSectionWeb extends StatelessWidget {
  const ProjectsSectionWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 80),
      child: Center(
        child: SizedBox(
          width: 1200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Featured Projects',
                style: theme.textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              verticalSpace8,
              Text(
                'Here are some of the projects I have worked on.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.textTheme.bodyLarge?.color?.withValues(
                    alpha: 0.7,
                  ),
                  fontSize: 18,
                ),
              ),
              verticalSpace48,
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 32,
                  crossAxisSpacing: 32,
                  childAspectRatio: 1.5,
                ),
                itemCount: projects.length,
                itemBuilder: (context, index) {
                  return ProjectCardWeb(project: projects[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
