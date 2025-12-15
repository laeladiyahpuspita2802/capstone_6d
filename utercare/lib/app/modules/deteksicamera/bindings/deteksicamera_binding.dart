import 'package:get/get.dart';
import 'package:utercare/app/modules/deteksicamera/controllers/deteksicamera_controller.dart';

class DeteksicameraBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DeteksiCameraController>(
      () => DeteksiCameraController(),
    );
  }
}
