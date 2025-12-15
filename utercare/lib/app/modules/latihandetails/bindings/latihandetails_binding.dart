import 'package:get/get.dart';

import '../controllers/latihandetails_controller.dart';

class LatihandetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LatihanDetailsController>(
      () => LatihanDetailsController(),
    );
  }
}
