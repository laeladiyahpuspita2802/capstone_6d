import 'package:get/get.dart';

import '../controllers/articledetails_controller.dart';

class ArticledetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ArticleDetailsController>(
      () => ArticleDetailsController(),
    );
  }
}
