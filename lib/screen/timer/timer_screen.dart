import 'package:flutter/material.dart';
import '../../component/buttons/button.dart';
import '../../config/colors.dart';
import '../../config/enums.dart';
import '../../config/texts.dart';
import '../../screen/timer/component/timer_widget.dart';
import 'timer_mixin.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> with TimerMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepPurple,
      appBar: AppBar(
        title: const Text(
          AppTexts.appName,
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 32,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.deepPurple,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Center(
              child: TimerWidget(time: intToTime(tick)),
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  if (status == TimerState.initial) Button(onPressed: run, title: AppTexts.start),
                  if (status == TimerState.inProgress) Button(onPressed: pause, title: AppTexts.pause),
                  if (status == TimerState.pause) Button(onPressed: stop, title: AppTexts.stop),
                  if (status == TimerState.pause) Button(onPressed: run, title: AppTexts.resume),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}