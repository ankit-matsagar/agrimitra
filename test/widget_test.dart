import 'package:flutter_test/flutter_test.dart';

import 'package:agrimitra/main.dart';

void main() {
  testWidgets('AgriMitra app loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const AgriMitraApp());

    expect(find.text('AgriMitra'), findsOneWidget);
  });
}