import 'package:flutter/material.dart';

import 'di/app_dependencies.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key, required this.dependencies});

  final AppDependencies dependencies;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Figma Flutter App',
      theme: AppTheme.light(),
      onGenerateRoute: (settings) => AppRouter.onGenerateRoute(
        settings: settings,
        dependencies: dependencies,
      ),
    );
  }
}
