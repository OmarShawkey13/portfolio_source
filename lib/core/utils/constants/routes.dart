import 'package:flutter/material.dart';
import 'package:portfolio/features/initial/presentation/screen/initial_screen.dart';

class Routes {
  static const String initialRoute = "/";

  static Map<String, WidgetBuilder> get routes => {
    initialRoute: (context) => const InitialScreen(),
  };
}
