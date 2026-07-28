import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';


class AppPrimaryButton extends StatelessWidget {

  final String text;
  final VoidCallback? onPressed;
  final double height;
  final double fontSize;


  const AppPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height = 62,
    this.fontSize = 22,
  });


  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: double.infinity,

      height: height,

      child: ElevatedButton(

        onPressed: onPressed,

        style: ElevatedButton.styleFrom(

          backgroundColor: AppColors.primary,

          foregroundColor: Colors.black,

          elevation: 0,

          shape: RoundedRectangleBorder(

            borderRadius: BorderRadius.circular(12),

          ),

        ),

        child: Text(

          text,

          style: AppTextStyles.body.copyWith(

            fontSize: fontSize,

            fontWeight: FontWeight.w700,

            color: Colors.black,

          ),

        ),

      ),

    );
  }
}