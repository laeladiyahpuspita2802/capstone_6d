import 'package:get/get.dart';
import 'package:utercare/app/data/services/api_service.dart';

class LatihanController extends GetxController {
  // Instance of the ApiService to get articles
  final ApiService _apiService = Get.find();

  // Reactive variable to hold the list of articles
  var latihan = <Map<String, dynamic>>[].obs;

  // Reactive variable to handle loading state
  var isLoading = true.obs;
  var searchQuery = ''.obs;

  // Method to fetch latihan
  Future<void> fetchlatihan() async {
    try {
      isLoading(true);
      var fetchedlatihan = await _apiService.getlatihan();
      latihan.assignAll(fetchedlatihan);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load latihan');
    } finally {
      isLoading(false);
    }
  }

  List<Map<String, dynamic>> get filteredlatihan {
    if (searchQuery.value.isEmpty) {
      return latihan;
    } else {
      return latihan.where((latihan) {
        final title = latihan['title']?.toLowerCase() ?? '';
        final query = searchQuery.value.toLowerCase();
        return title.contains(query);
      }).toList();
    }
  }

  @override
  void onInit() {
    fetchlatihan(); // Fetch articles when the controller is initialized
    super.onInit();
  }
}
