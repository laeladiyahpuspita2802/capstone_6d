import 'package:get/get.dart';

import '../controllers/uterscan_controller.dart';

class UterscanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UterscanController>(
      () => UterscanController(),
    );
  }
}
