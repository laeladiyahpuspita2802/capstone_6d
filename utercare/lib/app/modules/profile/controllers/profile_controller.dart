import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../data/services/storage_service.dart';
import '../../../data/services/api_service.dart';
import '../../user_activity/controllers/user_activity_controller.dart';

class ProfileController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  final ApiService _apiService = Get.find<ApiService>();
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  final UserActivityController _activityController =
      Get.put(UserActivityController());

  RxString avatarUrl = 'https://randomuser.me/api/portraits/women/44.jpg'.obs;
  RxString username = "".obs;
  RxString email = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() async {
    final token = _storageService.getToken();
    if (token == null || token.isEmpty) return;

    try {
      final response = await _apiService.getProfile(token);
      if (response['status'] == 'success') {
        username.value = response['data']['username'] ?? 'user';
        email.value = response['data']['email'] ?? 'user@example.com';
      }
    } catch (e) {
      _showSnackbar('Error', 'Gagal memuat data profil', Colors.red);
    }
  }

  Future<void> updateProfile(String newUsername, String newEmail) async {
    if (newUsername.isEmpty || newEmail.isEmpty) {
      _showSnackbar('Error', 'Username dan Email tidak boleh kosong', Colors.red);
      return;
    }

    final token = _storageService.getToken();
    if (token == null || token.isEmpty) {
      _showSnackbar('Error', 'Token tidak ditemukan. Silakan login ulang.', Colors.red);
      return;
    }

    try {
      final response = await _apiService.updateProfile(
        token: token,
        username: newUsername,
        email: newEmail,
      );

      if (response['status'] == 'success' || response['statusCode'] == 200) {
        await _storageService.setUsername(newUsername);
        await _storageService.setUserEmail(newEmail);
        loadUserData();

        await _activityController.logActivity('Edit Profile');

        _showSnackbar('Berhasil', 'Profil berhasil diperbarui', Colors.green);
      } else {
        _showSnackbar('Gagal', response['message'] ?? 'Gagal memperbarui profil', Colors.red);
      }
    } catch (e) {
      _showSnackbar('Error', 'Terjadi kesalahan server: ${e.toString()}', Colors.red);
    }
  }

  Future<void> logout() async {
    try {
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
      }
    } catch (e) {
      print('Error saat logout Google: $e');
    }

    await _activityController.logActivity('Logout');

    await _storageService.clearUserData();

    Get.snackbar(
      'Logout',
      'Anda telah keluar',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );

    Get.offAllNamed('/login');
  }

  Future<void> deleteProfile() async {
    final confirm = await Get.dialog<bool>(
          AlertDialog(
            title: const Text('Konfirmasi Penghapusan'),
            content: const Text('Apakah Anda yakin ingin menghapus akun?'),
            actions: [
              TextButton(
                onPressed: () => Get.back(result: false),
                child: const Text('Batal'),
              ),
              TextButton(
                onPressed: () => Get.back(result: true),
                child: const Text('Hapus'),
              ),
            ],
          ),
        ) ??
        false;

    if (!confirm) return;

    final token = _storageService.getToken();
    if (token == null || token.isEmpty) {
      _showSnackbar('Error', 'Token tidak ditemukan. Silakan login ulang.', Colors.red);
      return;
    }

    try {
      final response = await _apiService.deleteProfile(token);

      if (response['status'] == 'success' || response['statusCode'] == 200) {
        await _activityController.logActivity('Hapus Akun');

        await _storageService.clearUserData();

        Get.offAllNamed('/register');
        _showSnackbar('Akun Dihapus', 'Akun berhasil dihapus', Colors.red);
      } else {
        _showSnackbar('Gagal', response['message'] ?? 'Gagal menghapus akun', Colors.red);
      }
    } catch (e) {
      _showSnackbar('Error', 'Terjadi kesalahan server: ${e.toString()}', Colors.red);
    }
  }

  void _showSnackbar(String title, String message, Color color) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: color,
      colorText: Colors.white,
    );
  }
}
