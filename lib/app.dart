import 'package:flutter/material.dart';
import 'config/texts.dart';
import 'screen/timer/timer_screen.dart';

class TimerApp extends StatelessWidget {
  const TimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppTexts.appName,
      home: TimerScreen(),
    );
  }
}