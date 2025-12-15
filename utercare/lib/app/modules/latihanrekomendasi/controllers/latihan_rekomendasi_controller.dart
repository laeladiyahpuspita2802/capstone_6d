import 'package:get/get.dart';
import 'package:utercare/app/data/services/api_service.dart';

class LatihanRekomendasiController extends GetxController {
  var gerakanList = <Map<String, dynamic>>[].obs;
  final ApiService _apiService = Get.find<ApiService>();

  Future<void> fetchGerakan(String tingkat) async {
    try {
      final data = await _apiService.getGerakan(tingkat: tingkat);
      gerakanList.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
