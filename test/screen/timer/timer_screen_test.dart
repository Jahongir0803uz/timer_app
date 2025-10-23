import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timer_app/screen/timer/timer_screen.dart';
import 'package:timer_app/config/texts.dart';

void main() {
  testWidgets('TimerScreen initial UI test', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TimerScreen()));

    // App bar title
    expect(find.text(AppTexts.appName), findsOneWidget);

    // TimerWidget initial time
    expect(find.text('00:00:00'), findsOneWidget);

    // START button visible
    expect(find.text(AppTexts.start), findsOneWidget);

    // PAUSE/STOP/RESUME not visible
    expect(find.text(AppTexts.pause), findsNothing);
    expect(find.text(AppTexts.stop), findsNothing);
    expect(find.text(AppTexts.resume), findsNothing);
  });

  testWidgets('TimerScreen start → pause → stop transitions', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TimerScreen()));

    // Tap START
    await tester.tap(find.text(AppTexts.start));
    await tester.pump();

    expect(find.text(AppTexts.pause), findsOneWidget);
    expect(find.text(AppTexts.start), findsNothing);

    // Tap PAUSE
    await tester.tap(find.text(AppTexts.pause));
    await tester.pump();

    expect(find.text(AppTexts.resume), findsOneWidget);
    expect(find.text(AppTexts.stop), findsOneWidget);

    // Tap STOP
    await tester.tap(find.text(AppTexts.stop));
    await tester.pump();

    expect(find.text(AppTexts.start), findsOneWidget);
    expect(find.text(AppTexts.stop), findsNothing);
  });
}
