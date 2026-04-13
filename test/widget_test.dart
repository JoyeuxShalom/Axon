import 'package:flutter_test/flutter_test.dart';

import 'package:axon_health_app/main.dart';

void main() {
  testWidgets('Welcome screen shows Get Started', (WidgetTester tester) async {
    await tester.pumpWidget(const AxonHealthApp());
    expect(find.text('Get Started'), findsOneWidget);
  });
}
