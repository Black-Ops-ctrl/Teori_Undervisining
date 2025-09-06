import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vertical_mobile/Splash_Screen/Splash.dart';
import 'Mobile Screen/Order_Form/Vertical_Form/Order_form_Vertical.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(440, 940),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: '/',
          getPages: [
            GetPage(name: '/', page: () => SplashScreen()),
            GetPage(
              name: '/order_form',
              page: () {
                final productId = Get.arguments as int;
                return OrderScreenVertical(productId: productId);
              },
            ),
          ],
        );
      },
    );
  }
}
