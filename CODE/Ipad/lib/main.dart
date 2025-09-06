import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ipad/Screens/In_App_Purchase/In_App_Purchase_Service.dart';
import 'package:ipad/Splash_Screen/splash.dart';
import 'Screens/Ipad/ipad.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final purchaseService = InAppPurchaseService();
  await purchaseService.fetchAllProducts();
  // Lock orientation to landscape only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1024, 1366),
      minTextAdapt: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          home: SplashScreen(),
        );
      },
      child: IpadScreen(),
    );
  }
}
