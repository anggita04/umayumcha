import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _startDelay();
  }

  void _startDelay() async {
    await Future.delayed(const Duration(seconds: 3));
    // Arahkan ke halaman Onboarding setelah Splash
    Get.offAllNamed(Routes.ONEBOARDING_VIEW);
  }
}
