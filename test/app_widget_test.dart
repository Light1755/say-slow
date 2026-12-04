import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:say_slow/app.dart';
import 'package:say_slow/services/app_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('navigation, phrase show, paced reveal, add', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final controller = AppController();
    await tester.pumpWidget(SaySlowApp(controller: controller));
    await controller.load();
    await tester.pumpAndSettle();

    expect(find.text('SaySlow'), findsOneWidget);
    await tester.tap(find.text('Show phrase').first);
    await tester.pumpAndSettle();
    expect(find.text('Show me only this'), findsOneWidget);
    await tester.tap(find.text('Reveal next word'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show me only this'));
    await tester.pumpAndSettle();
    expect(find.text('Exit show me only this'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).first,
      'My custom phrase',
    );
    await tester.tap(find.text('Save phrase'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Saved locally'), findsOneWidget);
  });
}
