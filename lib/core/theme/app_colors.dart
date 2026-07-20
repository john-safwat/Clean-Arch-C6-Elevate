import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

abstract class AppColors {
  Brightness get brightness;
  MaterialColor get primaryColor;
  MaterialColor get secondaryColor;

  Color get errorColor;
  Color get errorContainerColor;

  Color get successColor;
  Color get successContainerColor;

  Color get backgroundColor;
  Color get darkGreyColor;
  Color get mediumGreyColor;
  Color get whiteColor;
}

class LightThemeColors extends AppColors {
  @override
  MaterialColor get primaryColor => const MaterialColor(
        0xFF02369C,
        <int, Color>{
          50: Color(0xFFCCD7EB),
          100: Color(0xFFABBCDE),
          200: Color(0xFF819BCE),
          300: Color(0xFF5679BD),
          400: Color(0xFF2C58AD),
          500: Color(0xFF02369C),
          600: Color(0xFF022D82),
          700: Color(0xFF012468),
          800: Color(0xFF011B4E),
          900: Color(0xFF011234),
          1000: Color(0xFF000B1F),
        },
      );

  @override
  MaterialColor get secondaryColor => const MaterialColor(
        0xFF0F0F0F,
        <int, Color>{
          50: Color(0xFFCFCFCF),
          100: Color(0xFFAFAFAF),
          200: Color(0xFF878787),
          300: Color(0xFF5F5F5F),
          400: Color(0xFF373737),
          500: Color(0xFF0F0F0F),
          600: Color(0xFF0D0D0D),
          700: Color(0xFF0A0A0A),
          800: Color(0xFF080808),
          900: Color(0xFF050505),
          1000: Color(0xFF030303),
        },
      );

  @override
  Color get errorColor => const Color(0xFFCC1010);

  @override
  Color get errorContainerColor => const Color(0xFFF8D2D3);

  @override
  Color get successColor => const Color(0xFF0FCE1A);

  @override
  Color get successContainerColor => const Color(0xFFCAF9CC);

  @override
  Color get backgroundColor => const Color(0xFFEDEFF3);

  @override
  Color get darkGreyColor => const Color(0xFF535353);

  @override
  Color get mediumGreyColor => const Color(0xFFA6A6A6);

  @override
  Color get whiteColor => const Color(0xFFFFFFFF);

  @override
  Brightness get brightness => Brightness.light;
}

class DarkThemeColors extends AppColors {
  @override
  MaterialColor get primaryColor => const MaterialColor(
    0xFF02369C,
    <int, Color>{
      50: Color(0xFFCCD7EB),
      100: Color(0xFFABBCDE),
      200: Color(0xFF819BCE),
      300: Color(0xFF5679BD),
      400: Color(0xFF2C58AD),
      500: Color(0xFF02369C),
      600: Color(0xFF022D82),
      700: Color(0xFF012468),
      800: Color(0xFF011B4E),
      900: Color(0xFF011234),
      1000: Color(0xFF000B1F),
    },
  );

  @override
  MaterialColor get secondaryColor => const MaterialColor(
    0xFF0F0F0F,
    <int, Color>{
      50: Color(0xFFCFCFCF),
      100: Color(0xFFAFAFAF),
      200: Color(0xFF878787),
      300: Color(0xFF5F5F5F),
      400: Color(0xFF373737),
      500: Color(0xFF0F0F0F),
      600: Color(0xFF0D0D0D),
      700: Color(0xFF0A0A0A),
      800: Color(0xFF080808),
      900: Color(0xFF050505),
      1000: Color(0xFF030303),
    },
  );

  @override
  Color get errorColor => const Color(0xFFCC1010);

  @override
  Color get errorContainerColor => const Color(0xFFF8D2D3);

  @override
  Color get successColor => const Color(0xFF0FCE1A);

  @override
  Color get successContainerColor => const Color(0xFFCAF9CC);

  @override
  Color get backgroundColor => const Color(0xFFEDEFF3);

  @override
  Color get darkGreyColor => const Color(0xFF535353);

  @override
  Color get mediumGreyColor => const Color(0xFFA6A6A6);

  @override
  Color get whiteColor => const Color(0xFFFFFFFF);

  @override
  Brightness get brightness => Brightness.light;
}