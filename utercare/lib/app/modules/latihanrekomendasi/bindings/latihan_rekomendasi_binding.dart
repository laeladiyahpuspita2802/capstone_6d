import 'package:get/get.dart';
import '../controllers/latihan_rekomendasi_controller.dart';

class UterscanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LatihanRekomendasiController>(
      () => LatihanRekomendasiController(),
    );
  }
}
