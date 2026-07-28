import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  //tema oscuro de la app
  static ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.surface,
      onPrimary: AppColors.text,
      onSecondary: AppColors.text,
      onBackground: AppColors.text,
      onSurface: AppColors.text,
    ),
    cardColor: AppColors.surfaceContainer,
    dividerColor: AppColors.outline,
  );
}
