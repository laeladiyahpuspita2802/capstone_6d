import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/services/api_service.dart';
import '../../../routes/app_pages.dart';
import '../../user_activity/controllers/user_activity_controller.dart'; // ✅ ganti

class ResetPasswordController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final UserActivityController _activityController =
      Get.put(UserActivityController()); // ✅ controller aktivitas pengguna

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  late String email;

  @override
  void onInit() {
    super.onInit();
    email = Get.arguments ?? '';
  }

  Future<void> resetPassword() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;

    final pass = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    try {
      final response = await _apiService.resetPassword(email, pass, confirm);
      if (!isClosed) {
        if (response['status'] == 'success') {
          await _activityController
              .logActivity('Reset Password'); // ✅ log ke server

          Get.snackbar('Sukses', 'Password berhasil direset');
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Get.offAllNamed(Routes.LOGIN);
          });
        } else {
          Get.snackbar('Gagal', response['message'] ?? 'Reset password gagal');
        }
      }
    } catch (e) {
      if (!isClosed) {
        Get.snackbar('Error', 'Terjadi kesalahan: $e');
      }
    } finally {
      if (!isClosed) {
        isLoading.value = false;
      }
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
