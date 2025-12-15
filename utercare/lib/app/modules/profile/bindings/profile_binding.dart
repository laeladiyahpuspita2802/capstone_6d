import 'package:get/get.dart';
import 'package:utercare/app/modules/history/controllers/history_controller.dart';

import '../controllers/profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(
      () => ProfileController(),
    );
    Get.lazyPut<HistoryController>(() => HistoryController());
  }
}
