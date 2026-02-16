import 'package:get/get.dart';

import '../controllers/edit_log_controller.dart';

class EditLogBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditLogController>(
      () => EditLogController(),
    );
  }
}
