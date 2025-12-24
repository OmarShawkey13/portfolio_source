import 'package:flutter/material.dart';

class HomeScrollController {
  final homeKey = GlobalKey();
  final projectsKey = GlobalKey();
  final aboutKey = GlobalKey();

  void scrollTo(int index) {
    final key = switch (index) {
      0 => homeKey,
      1 => projectsKey,
      2 => aboutKey,
      _ => null,
    };

    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }
}
