import 'package:get/get.dart';

import '../controllers/adverse_driving_controller.dart';

class AdverseDrivingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdverseDrivingController>(
      () => AdverseDrivingController(),
    );
  }
}
