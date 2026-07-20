import 'package:c6_elevate_clean_arch/core/di/di.dart';
import 'package:c6_elevate_clean_arch/core/theme/app_theme.dart';
import 'package:c6_elevate_clean_arch/core/utils/app_config_provider.dart';
import 'package:c6_elevate_clean_arch/presentation/home_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  await getIt<AppConfigProvider>().setDefaultTheme();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: getIt<AppConfigProvider>(),
      builder: (context, child) {
        return Consumer<AppConfigProvider>(
          builder: (context, appConfigProvider, child) => MaterialApp(
            title: 'Flutter Demo',
            theme: getIt<AppTheme>().themeData,
            home: HomeView(),
          ),
        );
      },
    );
  }
}
