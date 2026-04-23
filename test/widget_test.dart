import 'package:flutter_test/flutter_test.dart';

import 'package:akeshya_assignment/app/app.dart';
import 'package:akeshya_assignment/app/di/app_dependencies.dart';

void main() {
  testWidgets('App renders first screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      App(dependencies: AppDependencies.create()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Open second page'), findsOneWidget);
  });
}
