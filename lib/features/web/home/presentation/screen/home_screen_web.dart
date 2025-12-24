import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/primary/footer.dart';
import 'package:portfolio/features/web/home/presentation/widgets/hero_section_web.dart';
import 'package:portfolio/core/utils/constants/primary/home_scroll_controller.dart';
import 'package:portfolio/features/web/home/presentation/widgets/nav_bar_web.dart';
import 'package:portfolio/features/web/home/presentation/widgets/projects_section_web.dart';

class HomeScreenWeb extends StatelessWidget {
  HomeScreenWeb({super.key});

  final scrollController = HomeScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NavBarWeb(onNavItemTap: scrollController.scrollTo),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  HeroSectionWeb(key: scrollController.homeKey),
                  ProjectsSectionWeb(key: scrollController.projectsKey),
                  Footer(key: scrollController.aboutKey),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
