import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:utercare/app/data/models/history_model.dart';
import 'package:utercare/app/data/services/api_service.dart';
import 'package:utercare/app/data/services/storage_service.dart';

class HistoryController extends GetxController {
  var historyList = <HistoryItem>[].obs;

  final ApiService _apiService = Get.find<ApiService>();
  final StorageService _storageService = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    fetchHistory();
  }

  Future<void> fetchHistory() async {
    final token = _storageService.getToken();
    if (token == null) return;

    try {
      final items = await _apiService.getHistory(token);
      historyList.assignAll(items);
    } catch (e) {
      print('Gagal memuat history dari server: $e');
    }
  }

  Future<void> clearHistory() async {
    final token = _storageService.getToken();
    if (token == null) return;

    try {
      await _apiService.clearHistoryFromServer(token);
      historyList.clear();

      Get.snackbar('Berhasil', 'Riwayat berhasil dihapus',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white);
    } catch (e) {
      Get.snackbar('Error', 'Gagal menghapus riwayat',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    }
  }

  Future<void> addHistory(String label) async {
    final token = _storageService.getToken();
    if (token == null) return;

    try {
      await _apiService.addHistoryToServer(token, label);

      // Tambah ke list lokal setelah berhasil
      final item = HistoryItem(label: label, timestamp: DateTime.now());
      historyList.insert(0, item); // prepend agar yang terbaru di atas
    } catch (e) {
      print('Gagal menambahkan history: $e');
      Get.snackbar('Error', 'Gagal menyimpan riwayat',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    }
  }
}
