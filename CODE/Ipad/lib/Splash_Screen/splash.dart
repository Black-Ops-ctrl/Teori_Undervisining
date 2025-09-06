import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ipad/Controllers/Splash_Controller.dart';
import '../Core/app_theme.dart';

class SplashScreen extends StatelessWidget {
  final SplashController splashController = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: Center(
        child: Image.asset(
          'assets/images/logo.png',
          width: 350,
        ),
      ),
    );
  }
}
