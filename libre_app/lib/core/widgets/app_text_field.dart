import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';


class AppTextField extends StatelessWidget {

  final String hint;
  final IconData? icon;
  final bool password;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;


  const AppTextField({

    super.key,

    required this.hint,

    this.icon,

    this.password = false,

    this.controller,

    this.keyboardType,

    this.onChanged,

  });


  @override
  Widget build(BuildContext context) {

    return TextField(

      controller: controller,

      obscureText: password,

      keyboardType: keyboardType,

      onChanged: onChanged,


      style: AppTextStyles.body.copyWith(

        color: AppColors.text,

        fontSize: 16,

      ),


      decoration: InputDecoration(

        hintText: hint,


        hintStyle: AppTextStyles.body.copyWith(

          color: AppColors.textSecondary,

        ),


        prefixIcon: icon != null

            ? Icon(

          icon,

          color: AppColors.textSecondary,

        )

            : null,


        filled: true,

        fillColor: AppColors.surfaceContainer,


        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(12),

          borderSide: BorderSide.none,

        ),


        enabledBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(12),

          borderSide: BorderSide.none,

        ),


        focusedBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(12),

          borderSide: BorderSide(

            color: AppColors.primary,

            width: 1.5,

          ),

        ),

      ),

    );

  }
}