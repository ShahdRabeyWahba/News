import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:news/utils/app_assets.dart';
import 'package:news/utils/app_routes.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/providers/app_config_provider.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    initialization();
  }

  // Removed precache to investigate OOM
  /*
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage(AppAssets.newsLogo), context);
    precacheImage(const AssetImage(AppAssets.newsLogoLight), context);
    precacheImage(const AssetImage(AppAssets.newsBranding), context);
    precacheImage(const AssetImage(AppAssets.newsBrandingLight), context);
  }
  */

  void initialization() async {
    // Increase initial delay to ensure the first frame is fully rendered behind the native splash
    await Future.delayed(const Duration(seconds: 1));
    FlutterNativeSplash.remove();
    // Total duration around 6 seconds
    await Future.delayed(const Duration(seconds: 5));
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.homescreenRoute);
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    bool isDarkMode = provider.appTheme == ThemeMode.dark;
    
    if (provider.appTheme == ThemeMode.system) {
      isDarkMode = MediaQuery.of(context).platformBrightness == Brightness.dark;
    }

    final logoAsset = isDarkMode ? AppAssets.newsLogo : AppAssets.newsLogoLight;
    final brandingAsset = isDarkMode ? AppAssets.newsBranding : AppAssets.newsBrandingLight;
    final bgColor = isDarkMode ? AppColors.darkBackgroundColor : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // 1. Center Logo
          Align(
            alignment: Alignment.center,
            child: Image.asset(
              logoAsset,
              width: 260,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Text(
                'News App',
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          // 2. Branding (Logo Name) at the Bottom
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                brandingAsset,
                width: 200,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const SizedBox(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
