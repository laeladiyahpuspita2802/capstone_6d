import 'package:get/get.dart';

class DeteksiController extends GetxController {
  late String title;
  late String subtitle;
  late String youtubeLink;

  @override
  void onInit() {
    final args = Get.arguments ?? {};
    title = args['title'] ?? 'Judul tidak tersedia';
    subtitle = args['subtitle'] ?? 'Deskripsi tidak tersedia';
    youtubeLink = args['youtube_link'] ?? '';
    super.onInit();
  }
}
