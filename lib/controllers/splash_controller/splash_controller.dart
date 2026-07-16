import 'package:get/get.dart';
import 'package:habittracker/controllers/auth_controller/firebase_handler.dart';
import 'package:habittracker/routes/routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() async {
    final user = await getCurrentUser();
    Future.delayed(Duration(seconds: 3), () {
      if (user != null) {
        print("User is authenticated, navigating to main screen...");
        Get.offAllNamed(navbarMainScreenRoute);
      } else {
        print("No authenticated user found, navigating to intro screen...");
        Get.offAllNamed(mainIntroRoute);
      }
    });
  }
}
