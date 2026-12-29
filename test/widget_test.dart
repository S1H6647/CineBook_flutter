import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cine_book/app.dart';

void main() {
  testWidgets('onboarding leads to guest discovery', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.runAsync(() => GoogleFonts.pendingFonts());
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Continue as guest'));
    await tester.tap(find.text('Continue as guest'));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
  });
}
