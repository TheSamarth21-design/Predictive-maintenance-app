import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cast_care/main.dart';

void main() {
  testWidgets('App renders test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: CastCareApp()));
    expect(find.byType(CastCareApp), findsOneWidget);
  });
}
