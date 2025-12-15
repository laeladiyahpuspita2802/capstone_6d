import 'package:get/get.dart';

class ArticleDetailsController extends GetxController {
  late String title;
  late String isi;

//buat mengambil data title,content
  @override
  void onInit() {
    super.onInit();
    title = Get.arguments['title'] ?? '';
    isi = Get.arguments['isi'] ?? '';
  }
}
