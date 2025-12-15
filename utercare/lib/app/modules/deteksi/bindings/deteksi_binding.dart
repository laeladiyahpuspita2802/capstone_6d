import 'package:get/get.dart';
import 'package:utercare/app/modules/deteksi/controllers/deteksi_controller.dart';


class DeteksiBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DeteksiController>(() => DeteksiController());
  }
}
