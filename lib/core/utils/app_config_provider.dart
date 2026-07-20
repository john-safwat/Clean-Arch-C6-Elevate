import 'package:c6_elevate_clean_arch/core/di/di.dart';
import 'package:c6_elevate_clean_arch/core/theme/app_colors.dart';
import 'package:c6_elevate_clean_arch/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class AppConfigProvider extends ChangeNotifier {
  SharedPreferences sharedPreferences;

  AppConfigProvider(this.sharedPreferences);

  Future<void> changeTheme(ThemeOptions themeOption) async {
    AppColors appColors = switch (themeOption) {
      ThemeOptions.dark => DarkThemeColors(),
      ThemeOptions.light => LightThemeColors(),
    };

    if (getIt.isRegistered<AppColors>()) {
      await getIt.unregister<AppColors>();
    }

    if (getIt.isRegistered<AppTheme>()) {
      await getIt.unregister<AppTheme>();
    }

    if (getIt.isRegistered<ThemeOptions>()) {
      await getIt.unregister<ThemeOptions>();
    }

    getIt.registerSingleton<AppColors>(appColors);
    getIt.registerSingleton<AppTheme>(AppTheme(getIt()));
    getIt.registerSingleton<ThemeOptions>(themeOption);
    notifyListeners();
  }

  Future<void> setDefaultTheme() async {
    var currentTheme = ThemeOptions.fromString(
      sharedPreferences.getString("theme") ?? "",
    );
    await changeTheme(currentTheme);
  }
}

enum ThemeOptions {
  dark,
  light;

  static ThemeOptions fromString(String themeOption) {
    switch (themeOption) {
      case "dark":
        return ThemeOptions.dark;
      case "light":
        return ThemeOptions.light;
      default:
        return ThemeOptions.light;
    }
  }
}
