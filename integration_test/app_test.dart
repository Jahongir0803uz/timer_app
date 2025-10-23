import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:timer_app/main.dart' as app;
import 'package:timer_app/config/texts.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Full app timer flow', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    // Check app loaded
    expect(find.text(AppTexts.appName), findsOneWidget);
    expect(find.text('00:00:00'), findsOneWidget);

    // Start timer
    await tester.tap(find.text(AppTexts.start));
    await tester.pump();

    expect(find.text(AppTexts.pause), findsOneWidget);

    // Wait 2 seconds in real-time
    await tester.pump(const Duration(seconds: 2));

    // Pause
    await tester.tap(find.text(AppTexts.pause));
    await tester.pump();

    expect(find.text(AppTexts.resume), findsOneWidget);
    expect(find.text(AppTexts.stop), findsOneWidget);
  });
}
