
import 'dart:async';

import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class LogosplashScreen extends StatefulWidget {
  const LogosplashScreen({super.key});

  @override
  State<LogosplashScreen> createState() => _LogosplashScreenState();
}

class _LogosplashScreenState extends State<LogosplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      _handleNavigation();
    });
  }

  void _handleNavigation() {
    if (TokenStorage.hasToken) {
      Navigator.pushReplacementNamed(context, AppRoutes.bottomNavPatientScreen);
      print("has token");
    } else if (TokenStorage.isOnboardingSeen) {
      Navigator.pushReplacementNamed(context, AppRoutes.LoginScreen);
      print("go to login");
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.OnBoardingScreen);
      print("go to onBoarding");

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primary,
      body: Center(
        child: Image.asset(ImageAssets.logoSplash),
      ),
    );
  }
}