import 'dart:async';
import 'package:flutter/material.dart';
import '../../config/enums.dart';
import 'timer_screen.dart';

mixin TimerMixin on State<TimerScreen> {
  Timer? timer;
  TimerState status = TimerState.initial;
  int tick = 0;

  void run() {
    setState(() {
      status = TimerState.inProgress;
    });
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        ++tick;
      });
    });
  }

  void pause() {
    setState(() {
      status = TimerState.pause;
    });
    timer?.cancel();
  }

  void stop() {
    setState(() {
      status = TimerState.initial;
      tick = 0;
    });
    timer?.cancel();
  }

  String intToTime(int tick) {
    String second = "${tick % 60}".padLeft(2, "0");
    String minute = "${(tick % 3600) ~/ 60}".padLeft(2, "0");
    String hour = "${tick ~/ 3600}".padLeft(2, "0");
    return "$hour:$minute:$second";
  }
}