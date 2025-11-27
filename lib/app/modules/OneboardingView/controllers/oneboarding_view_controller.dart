import 'package:get/get.dart';

class OneboardingViewController extends GetxController {
  void goToLogin() {
    Get.toNamed('/login'); // arahkan ke halaman login
  }

  void goToRegister() {
    Get.toNamed('/register'); // arahkan ke halaman daftar
  }
}
