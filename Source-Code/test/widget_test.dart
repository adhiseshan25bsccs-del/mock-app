import 'package:flutter_test/flutter_test.dart';

import 'package:monsoon_ready/app.dart';

void main() {
  testWidgets('App shell renders navigation', (tester) async {
    await tester.pumpWidget(const MonsoonReadyApp());
    expect(find.text('Monsoon Ready'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });
}
