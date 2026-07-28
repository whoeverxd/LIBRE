import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppLabel extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;

  const AppLabel({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.label.copyWith(
        color: color ?? AppColors.text,
        fontSize: fontSize ?? 16,
      ),
    );
  }
}