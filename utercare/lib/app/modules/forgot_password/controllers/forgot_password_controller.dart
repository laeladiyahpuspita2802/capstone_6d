import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/api_service.dart';
import '../../../routes/app_pages.dart';

class ForgotPasswordController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final emailController = TextEditingController();
  final isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  Future<void> sendOtp() async {
    isLoading.value = true;
    final email = emailController.text.trim();

    try {
      final response = await _apiService.sendOtp(email);
      if (response['status'] == 'success') {
        Get.snackbar('Sukses', 'OTP dikirim ke email Anda');
        Get.toNamed(Routes.OTP_VERIFICATION, arguments: email);
      } else {
        Get.snackbar('Gagal', response['message'] ?? 'Terjadi kesalahan');
      }
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
