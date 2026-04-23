import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/di/app_dependencies.dart';

void main() {
  final dependencies = AppDependencies.create();
  runApp(App(dependencies: dependencies));
}
