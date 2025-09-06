import 'package:get/get.dart';
import 'package:ipad/Screens/Ipad/ipad.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(Duration(seconds: 3), () {
      Get.off(() => IpadScreen());
    }
    );

  }
}
