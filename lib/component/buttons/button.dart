import 'package:flutter/material.dart';
import '../../config/colors.dart';

class Button extends StatelessWidget {
  final void Function()? onPressed;
  final String title;

  const Button({required this.onPressed, required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.pink,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 32,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}