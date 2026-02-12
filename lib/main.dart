import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:news/home_screen.dart';
import 'package:news/search_screen.dart';
import 'package:news/splash_screen.dart';
import 'package:news/utils/app_routes.dart';
import 'package:news/utils/app_theme.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp( MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: AppRoutes.splashRoute,
     routes:{
      AppRoutes.homescreenRoute:(context)=>HomeScreen(),
      AppRoutes.splashRoute:(context)=>SplashScreen(),
      AppRoutes.searchRoute:(context)=>SearchScreen(),
  },
    theme:AppTheme.lightTheme ,
    darkTheme:AppTheme.darkTheme ,
    themeMode: ThemeMode.dark,
  );
  }
  }
