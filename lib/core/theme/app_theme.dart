import 'package:c6_elevate_clean_arch/core/theme/app_colors.dart';
import 'package:c6_elevate_clean_arch/core/theme/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@injectable
class AppTheme {
  AppColors colors;
  AppTheme(this.colors );

  late ThemeData themeData = ThemeData(
    colorScheme: ColorScheme(
      brightness: colors.brightness,
      primary: colors.primaryColor,
      onPrimary: colors.backgroundColor,
      secondary: colors.secondaryColor,
      onSecondary: colors.backgroundColor,
      error: colors.errorColor,
      onError: colors.backgroundColor,
      surface: colors.backgroundColor,
      onSurface: colors.secondaryColor,
    ),

    textTheme: TextTheme(
      bodySmall: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.normal,
        color: colors.secondaryColor,
      )
    )
  );
}
