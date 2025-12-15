import 'package:get/get.dart';

class LatihanDetailsController extends GetxController {
  late String title;
  late String youtube_link;
  late String subtitle;

//buat mengambil data title,content
  @override
  void onInit() {
    super.onInit();
    title = Get.arguments['title'] ?? '';
    youtube_link = Get.arguments['youtube_link'] ?? '';
    subtitle = Get.arguments['subtitle'] ?? '';
  }
}
