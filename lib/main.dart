import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/home_screen.dart';
import 'package:news/search_screen.dart';
import 'package:news/splash_screen.dart';
import 'package:news/utils/app_routes.dart';
import 'package:news/utils/app_theme.dart';

import 'package:provider/provider.dart';
import 'package:news/providers/app_config_provider.dart';

void main() async {
  debugPrint('DEBUG: Calling WidgetsFlutterBinding.ensureInitialized()');
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  
  debugPrint('DEBUG: Running runApp()');
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ChangeNotifierProvider(
        create: (context) => AppConfigProvider(),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    debugPrint('DEBUG: MyApp build() called');
    var provider = Provider.of<AppConfigProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      initialRoute: AppRoutes.splashRoute,
      routes: {
        AppRoutes.homescreenRoute: (context) => const HomeScreen(),
        AppRoutes.splashRoute: (context) => const SplashScreen(),
        AppRoutes.searchRoute: (context) => const SearchScreen(),
      },
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: provider.appTheme,
    );
  }
}
