import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timer_app/config/enums.dart';
import 'package:timer_app/screen/timer/timer_mixin.dart';
import 'package:timer_app/screen/timer/timer_screen.dart';

class FakeTimerScreen extends TimerScreen {
  const FakeTimerScreen({super.key});

  @override
  State<TimerScreen> createState() => FakeTimerScreenState();
}

class FakeTimerScreenState extends State<TimerScreen> with TimerMixin {
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

void main() {
  testWidgets('TimerMixin intToTime works correctly', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FakeTimerScreen()));

    final state = tester.state<FakeTimerScreenState>(find.byType(FakeTimerScreen));

    expect(state.intToTime(0), '00:00:00');
    expect(state.intToTime(65), '00:01:05');
    expect(state.intToTime(3661), '01:01:01');
  });

  testWidgets('TimerMixin run → pause → stop works', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FakeTimerScreen()));

    final state = tester.state<FakeTimerScreenState>(find.byType(FakeTimerScreen));

    expect(state.status, TimerState.initial);
    expect(state.tick, 0);

    state.run();
    await tester.pump(const Duration(seconds: 2));
    expect(state.tick >= 2, true);

    state.pause();
    final pausedTick = state.tick;
    await tester.pump(const Duration(seconds: 2));
    expect(state.tick, pausedTick);

    state.stop();
    expect(state.status, TimerState.initial);
    expect(state.tick, 0);
  });
}
