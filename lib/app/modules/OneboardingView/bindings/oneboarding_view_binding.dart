import 'package:get/get.dart';

import '../controllers/oneboarding_view_controller.dart';

class OneboardingViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OneboardingViewController>(
      () => OneboardingViewController(),
    );
  }
}
