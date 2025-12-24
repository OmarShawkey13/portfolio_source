import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/constants/primary/footer.dart';
import 'package:portfolio/features/mobile/home/presentation/widgets/hero_section_mobile.dart';
import 'package:portfolio/core/utils/constants/primary/home_scroll_controller.dart';
import 'package:portfolio/features/mobile/home/presentation/widgets/nav_bar_mobile.dart';
import 'package:portfolio/features/mobile/home/presentation/widgets/projects_section_mobile.dart';

class HomeScreenMobile extends StatelessWidget {
  HomeScreenMobile({super.key});

  final scrollController = HomeScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NavBarMobile(onNavItemTap: scrollController.scrollTo),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  HeroSectionMobile(key: scrollController.homeKey),
                  ProjectsSectionMobile(key: scrollController.projectsKey),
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
