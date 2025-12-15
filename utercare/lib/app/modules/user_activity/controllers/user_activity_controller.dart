import 'package:get/get.dart';
import 'package:utercare/app/data/models/UserActivityItem.dart';
import '../../../data/services/api_service.dart';
import '../../../data/services/storage_service.dart';

class UserActivityController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final StorageService _storageService = Get.find<StorageService>();

  var allActivities = <UserActivityItem>[].obs;
  var filteredActivities = <UserActivityItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchActivities();
  }

  Future<void> fetchActivities() async {
    final token = _storageService.getToken();
    if (token == null) {
      print('Token tidak tersedia');
      return;
    }

    try {
      final result = await _apiService.getUserActivities(token);
      allActivities.assignAll(result);
      filteredActivities.assignAll(result);
    } catch (e) {
      print('Gagal memuat aktivitas: $e');
    }
  }

  Future<void> logActivity(String action) async {
    final token = _storageService.getToken();
    if (token == null) return;

    try {
      await _apiService.addUserActivity(token, action);

      final newItem = UserActivityItem(
        action: action,
        timestamp: DateTime.now(),
      );

      allActivities.insert(0, newItem);
      filteredActivities.insert(0, newItem);
    } catch (e) {
      print('Gagal mencatat aktivitas: $e');
    }
  }

  void filterByKeyword(String keyword) {
    if (keyword.isEmpty) {
      filteredActivities.assignAll(allActivities);
    } else {
      final lower = keyword.toLowerCase();
      final filtered = allActivities.where(
        (item) => item.action.toLowerCase().contains(lower),
      );
      filteredActivities.assignAll(filtered);
    }
  }

  void filterByDate(DateTime date) {
    final filtered = allActivities.where((item) {
      return item.timestamp.year == date.year &&
          item.timestamp.month == date.month &&
          item.timestamp.day == date.day;
    }).toList();

    filteredActivities.assignAll(filtered);
  }

  void clearFilters() {
    filteredActivities.assignAll(allActivities);
  }

  /// 🔥 Hapus semua aktivitas user
  Future<void> clearAllActivities() async {
    final token = _storageService.getToken();
    if (token == null) {
      Get.snackbar('Error', 'Token tidak ditemukan');
      return;
    }

    try {
      await _apiService.clearUserActivities(token);
      allActivities.clear();
      filteredActivities.clear();
      Get.snackbar('Berhasil', 'Semua aktivitas berhasil dihapus');
    } catch (e) {
      print('Gagal menghapus aktivitas: $e');
      Get.snackbar('Gagal', 'Tidak dapat menghapus aktivitas');
    }
  }
}
