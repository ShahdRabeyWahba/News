import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:news/utils/app_routes.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    initialization();
  }

  void initialization() async {
    await Future.delayed(const Duration(seconds: 7));
    FlutterNativeSplash.remove();
    Navigator.pushReplacementNamed(context, AppRoutes.homescreenRoute);
  }

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDarkMode ? Color(0xFF171717) : Color(0xFFFFFFFF),
      body: Stack(
        children: [
          Center(
            child: Image.asset(
              isDarkMode ? 'assets/images/news_logo.png' : 'assets/images/news_logo light.png',
              width: 200,
            ),
          ),
          // Branding at the Bottom
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: Image.asset(
                isDarkMode ? 'assets/images/news_brading light.png' : 'assets/images/news_branding.png',
                width: 150,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
