import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:aid_harmony/main.dart';
import 'package:aid_harmony/services/database_service.dart';
import 'package:aid_harmony/services/l10n_service.dart';

void main() {
  testWidgets('App loads authentication view smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => DatabaseService()),
          ChangeNotifierProvider(create: (_) => L10nService()),
        ],
        child: const AidHarmonyApp(),
      ),
    );

    // Verify that the brand title is rendered on the onboarding screen
    expect(find.text('AidHarmony'), findsWidgets);
  });
}
