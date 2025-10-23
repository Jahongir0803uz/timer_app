import 'package:flutter/material.dart';
import '../../../config/colors.dart';

class TimerWidget extends StatelessWidget {
  final String time;
  const TimerWidget({required this.time, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(50),
      decoration: const BoxDecoration(
        color: AppColors.pink,
        shape: BoxShape.circle,
      ),
      child: Container(
        margin: const EdgeInsets.all(5),
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.deepPurple,
          shape: BoxShape.circle,
        ),
        child: Text(
          time,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 48,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}