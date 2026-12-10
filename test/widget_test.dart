import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:packing_checklist/main.dart';

// Smoke test: the app starts without crashing. Run with: flutter test
void main() {
  testWidgets('app starts', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const PackingChecklistApp());
    await tester.pumpAndSettle();
    expect(find.text('Packing Checklist'), findsWidgets);
  });
}
