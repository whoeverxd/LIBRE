import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';


class SocialLoginButton extends StatelessWidget {

  final Widget icon;
  final String text;
  final VoidCallback? onPressed;


  const SocialLoginButton({
    super.key,
    required this.icon,
    required this.text,
    this.onPressed,
  });


  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 52,

      child: OutlinedButton.icon(

        onPressed: onPressed,

        icon: SizedBox(
          width: 28,
          height: 28,
          child: Center(child: icon),
        ),

        label: Text(
          text,
          style: AppTextStyles.label.copyWith(
            color: AppColors.text,
          ),
        ),

        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: AppColors.surfaceContainer,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          backgroundColor: AppColors.surface,
        ),
      ),
    );
  }
}