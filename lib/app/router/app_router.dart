import 'package:flutter/material.dart';

import '../../core/navigation/app_route_names.dart';
import '../../features/details/presentation/pages/details_page.dart';
import '../../features/home/domain/entities/home_summary.dart';
import '../../features/home/presentation/controllers/home_controller.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../di/app_dependencies.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute({
    required RouteSettings settings,
    required AppDependencies dependencies,
  }) {
    switch (settings.name) {
      case AppRouteNames.home:
        return MaterialPageRoute<void>(
          builder: (_) => HomePage(
            controller: HomeController(
              getHomeSummary: dependencies.getHomeSummary,
            )..load(),
          ),
          settings: settings,
        );
      case AppRouteNames.details:
        final summary = settings.arguments as HomeSummary?;
        return MaterialPageRoute<void>(
          builder: (_) => DetailsPage(summary: summary),
          settings: settings,
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) => HomePage(
            controller: HomeController(
              getHomeSummary: dependencies.getHomeSummary,
            )..load(),
          ),
        );
    }
  }
}
