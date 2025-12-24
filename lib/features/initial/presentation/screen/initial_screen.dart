import 'package:flutter/material.dart';
import 'package:portfolio/features/mobile/home/presentation/screen/home_screen_mobile.dart';
import 'package:portfolio/features/web/home/presentation/screen/home_screen_web.dart';

class InitialScreen extends StatelessWidget {
  const InitialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 800) {
          return HomeScreenMobile();
        } else {
          return HomeScreenWeb();
        }
      },
    );
  }
}
